; ==============================================================================
; N8 Pro 流媒体播放器 (V6.0 16KB终极物理引擎独立切割版)
; ==============================================================================

; 1. 最先包含不产生任何字节的纯变量，用来决定后续的编译走向
.include "build_config.inc"

; 2. NES 2.0 头部 (128KB PRG + 动态最高 7.5MB CHR)
.db "NES", $1A
.db $08                         ; PRG = 8 * 16KB = 128KB
.db ROM_CHR_8K_LO               ; CHR 8KB 数量低 8 位
.db $50                         ; Mapper 5 低 4 位
IF ROM_LYRIC_MODE == 1
    .db $08                     ; NES 2.0 标识 (%00001000)
ELSE
    .db $00                     ; 标准 iNES 1.0 (原生 MMC5 1MB CHR)
ENDIF
.db $00                         ; Mapper 高位 / Submapper
.db (ROM_CHR_8K_HI << 4)        ; CHR 8KB 数量高 4 位
.db $00, $00, $00, $00, $00, $00

.include "constants.inc"
.include "macros.inc"

; ==============================================================================
; [PRG BANK 0-1] (16KB) - 专属舞台 A：NTSC 引擎 ($80)
; ==============================================================================
.base $8000
.include "pcm_engine_ntsc.asm"
.pad $C000

; ==============================================================================
; [PRG BANK 2-3] (16KB) - 专属舞台 B：PAL 引擎 ($82)
; ==============================================================================
.base $8000
.include "pcm_engine_pal.asm"
.pad $C000

; ==============================================================================
; [PRG BANK 4-5] (16KB) - 专属舞台 C：Dendy 引擎 ($84)
; ==============================================================================
.base $8000
.include "pcm_engine_dendy.asm"
.pad $C000

; ==============================================================================
; [PRG BANK 6] (8KB) - 全局元数据 Bank ($86, 挂载在 $C000-$DFFF)
; ==============================================================================
.base $C000
.include "ui_numbers.inc"
.include "track_meta.inc"
.include "lyrics_index.inc"

UI_Nametable_Data:
    .incbin "ui_nametable.bin"
.pad $E000

; ==============================================================================
; [PRG BANK 7-14] (64KB = 8 x 8KB) - 歌词时间轴数据 Bank ($87..$8E)
; ==============================================================================
.include "lyrics_banks.inc"

; ==============================================================================
; [PRG BANK 15] (8KB) - 固定系统代码与播放期时间表 ($8F, 永驻 $E000-$FFFF)
; ==============================================================================
.base $E000
.include "time_tables_fixed.inc"

TrackTemplate:
    IF ROM_IS_255_MODE == 0
        .byte "TRACK00.PCM"
    ELSE
        .byte "TRK000.PCM"
    ENDIF

Load_New_Track:
    LDA #$86
    STA MMC5_PRG_2
    LDA #COLOR_OPEN
    JSR Set_Debug_Color

@Flush:
    LDA REG_FIFO_STAT
    BMI @Flush_Done
    LDA REG_FIFO_DATA
    JMP @Flush
@Flush_Done:

    JSR Update_File_Name
    
    JSR Open_Dynamic_PCM
    BCC Get_Track_Size
    
    JMP Go_Next_Track   

Get_Track_Size:
    LDA #$00
    STA CurrentPtr_0
    STA CurrentPtr_1
    STA CurrentPtr_2
    STA CurrentPtr_3
    
    JSR Recalc_Current_Time     

    LDX CurrentTrack          
    LDA Table_FileSize_0, X
    STA FileSize_0
    LDA Table_FileSize_1, X
    STA FileSize_1        
    STA Track_Chunks_L        
    LDA Table_FileSize_2, X
    STA FileSize_2        
    STA Track_Chunks_H    
    LDA Table_FileSize_3, X
    STA FileSize_3        
    STA Track_Chunks_E          

    JSR Calc_Total_Time

@WaitVBlank_TimeInit:
    BIT $2002
    BPL @WaitVBlank_TimeInit

    JSR Load_Track_Text         
    JSR Update_Status_UI        
    JSR Force_Render_Status_UI  
    JSR Update_Track_UI         

    LDA Track_Chunks_E
    BNE Stream_Router_Init
    LDA Track_Chunks_H
    BNE Stream_Router_Init
    LDA Track_Chunks_L
    CMP #$04
    BCS Stream_Router_Init
    JMP Go_Next_Track

Stream_Router_Init:
    LDA Track_Chunks_E
    BNE @SRI_LenOK
    LDA Track_Chunks_H
    BNE @SRI_LenOK
    LDA Track_Chunks_L
    CMP #$04
    BCS @SRI_LenOK
    JMP Go_Next_Track
@SRI_LenOK:
    LDA #COLOR_READ
    JSR Set_Debug_Color

    LDA #CMD_F_FRD
    JSR TX_Command
    LDA #$00
    STA REG_FIFO_DATA   
    LDA #$02            
    STA REG_FIFO_DATA   
    LDA #$00
    STA REG_FIFO_DATA   
    STA REG_FIFO_DATA   

@WaitAck:
    LDA REG_FIFO_STAT
    BMI @WaitAck
    LDA REG_FIFO_DATA

    LDX #$00
@WaitA:
    LDA REG_FIFO_STAT
    BMI @WaitA
    LDA REG_FIFO_DATA
    STA BufferA, X
    INX
    BNE @WaitA

@WaitB:
    LDA REG_FIFO_STAT
    BMI @WaitB
    LDA REG_FIFO_DATA
    STA BufferA+$100, X      
    INX
    BNE @WaitB

    JSR N8_Safe_Vacuum

    SEC
    LDA Track_Chunks_L
    SBC #$01
    STA Track_Chunks_L
    LDA Track_Chunks_H
    SBC #$00
    STA Track_Chunks_H
    LDA Track_Chunks_E
    SBC #$00
    STA Track_Chunks_E
    
    SEC
    LDA Track_Chunks_L
    SBC #$01
    STA Track_Chunks_L
    LDA Track_Chunks_H
    SBC #$00
    STA Track_Chunks_H
    LDA Track_Chunks_E
    SBC #$00
    STA Track_Chunks_E

    LDA #$00
    STA RxPhase
    STA RxIdx

    LDA PlayState
    CMP #$01
    BEQ Router_8Bit_Entry
    CMP #$02
    BEQ Router_7Bit_Entry
    JMP Paused_Loop     

; ==============================================================================
; 三向路由系统 (8-Bit 通道)
; ==============================================================================
Router_8Bit_Entry:
    LDA CurLyricPrgBank
    STA MMC5_PRG_2
    LDA SystemRegion
    CMP #$00
    BEQ Route_PAL_8A
    CMP #$01
    BEQ Route_NTSC_8A
    JMP Route_Dendy_8A

Route_PAL_8A:
    LDA #COLOR_PLAY8
    JSR Set_Debug_Color
    LDY #$00
    JMP PAL_Play8A_Top

Route_NTSC_8A:
    LDA #COLOR_PLAY8
    JSR Set_Debug_Color
    LDY #$00
    JMP NTSC_Play8A_Top

Route_Dendy_8A:
    LDA #COLOR_PLAY8
    JSR Set_Debug_Color
    LDY #$00
    JMP DENDY_Play8A_Top

; ==============================================================================
; 三向路由系统 (7-Bit 通道)
; ==============================================================================
Router_7Bit_Entry:
    LDA CurLyricPrgBank
    STA MMC5_PRG_2
    LDA SystemRegion
    CMP #$00
    BEQ Route_PAL_7A
    CMP #$01
    BEQ Route_NTSC_7A
    JMP Route_Dendy_7A

Route_PAL_7A:
    LDA #COLOR_PLAY7
    JSR Set_Debug_Color
    LDY #$00
    JMP PAL_Play7A_Top

Route_NTSC_7A:
    LDA #COLOR_PLAY7
    JSR Set_Debug_Color
    LDY #$00
    JMP NTSC_Play7A_Top

Route_Dendy_7A:
    LDA #COLOR_PLAY7
    JSR Set_Debug_Color
    LDY #$00
    JMP DENDY_Play7A_Top

; ==============================================================================
Paused_Loop:
    LDA #$86
    STA MMC5_PRG_2
    LDA #COLOR_PAUSE
    JSR Set_Debug_Color
@Loop:
    INC Entropy         
    JSR ReadJoypad_Full

    ; 计算单次点击边沿 (短按判断使用)
    LDA JoypadState
    EOR JoypadLast
    AND JoypadState
    STA JoypadTemp
    LDA JoypadState
    STA JoypadLast

    ; 检测 VBlank 标志位 (关键：控制时间的闸门)
    BIT $2002
    BPL @Check_Cooldown

    ; ===================================================================
    ; [核心修复] 将长按计时逻辑移入 VBlank 同步区，确保严格按照 60Hz 计数
    ; ===================================================================
    LDA JoypadState
    AND #$40            ; 检查物理 B 键是否处于按压状态
    BEQ @Release_B
@Hold_B:
    LDA HoldB_Lock
    BNE @End_Hold_Logic ; 如果已触发过，不再累加，直到松手
    INC HoldB_Timer
    LDA HoldB_Timer
    CMP #120            ; 严格的 120 帧 = 2 秒钟
    BNE @End_Hold_Logic
    
    ; 计时达到 2 秒，翻转状态并渲染
    LDA SysShowState
    EOR #$01
    STA SysShowState
    LDA #$01
    STA HoldB_Lock      ; 上锁
    JSR Render_Sys_UI
    JMP @End_Hold_Logic

@Release_B:
    LDA #$00
    STA HoldB_Timer     ; 只要手指一松开，立刻清零
    STA HoldB_Lock      ; 解锁

@End_Hold_Logic:
    ; ===================================================================
    ; 执行原本的按键防抖冷却逻辑
    LDA DelayCounter
    BEQ @Check_Cooldown
    DEC DelayCounter

@Check_Cooldown:
    LDA DelayCounter
    BEQ @Check_Btns
    JMP @Loop           ; 冷却期间不响应单次短按

@Check_Btns:
    LDA JoypadTemp
    BEQ @Skip_Btns
    LDA #$0C
    STA DelayCounter
@Skip_Btns:

    ; (以下跳转逻辑保持原样)
    LDA JoypadTemp
    AND #$08            
    BEQ @SkipPrev
    JMP Ev_Prev
@SkipPrev:

    LDA JoypadTemp
    AND #$04            
    BEQ @SkipNext
    JMP Ev_Next
@SkipNext:

    LDA JoypadTemp
    AND #$80            
    BEQ @SkipPlay
    JMP Ev_PlayPause
@SkipPlay:

    LDA JoypadTemp
    AND #$40            
    BEQ @SkipStop
    JMP Ev_Stop
@SkipStop:

    LDA JoypadTemp
    AND #$10            
    BEQ @SkipBit
    JMP Ev_ToggleBit
@SkipBit:

    LDA JoypadTemp
    AND #$20            
    BEQ @SkipMode
    JSR Ev_ToggleMode   
    JMP @Loop           
@SkipMode:

    JMP @Loop

Action_Resync:
@Drain:
    LDA REG_FIFO_STAT
    BMI @DrainDone
    LDA REG_FIFO_DATA
    JMP @Drain
@DrainDone:
    JMP Stream_Router_Init

Ev_Next:
    LDA PlayMode
    CMP #$04                
    BEQ @DoRandomNext       
    LDA #$04                
    STA TempBtnMask
    LDA #$01                
    STA ScrollDir
    JMP Track_Scroll_Entry
@DoRandomNext:
    JSR Shuffle_Pick_Next   
    JMP Load_New_Track

Ev_Prev:
    LDA PlayMode
    CMP #$04                
    BEQ @DoRandomPrev       
    LDA #$08                
    STA TempBtnMask
    LDA #$FF                
    STA ScrollDir
    JMP Track_Scroll_Entry
@DoRandomPrev:
    JSR Shuffle_Pick_Next   
    JMP Load_New_Track

; ==============================================================================
Track_Scroll_Entry:
    LDA #$86
    STA MMC5_PRG_2
    IF ROM_LYRIC_MODE == 1
        LDA #$00
        STA MMC5_LYRIC_LO
        LDA #$84
        STA MMC5_LYRIC_HI
    ENDIF
    JSR Apply_Scroll_Step
    JSR Load_Track_Text     
    JSR Update_Track_UI     

    LDA #30
    STA ScrollTimer
@Wait05s:
    JSR Wait_VBlank_And_Read
    LDA JoypadState
    AND TempBtnMask
    BEQ @ExecuteLoad        
    DEC ScrollTimer
    BNE @Wait05s

@FastScrollLoop:
    LDA #6
    STA ScrollTimer
@WaitTick:
    JSR Wait_VBlank_And_Read
    LDA JoypadState
    AND TempBtnMask
    BEQ @ExecuteLoad        
    DEC ScrollTimer
    BNE @WaitTick

    JSR Apply_Scroll_Step
    JSR Load_Track_Text     
    JSR Update_Track_UI     
    JMP @FastScrollLoop     

@ExecuteLoad:
    JMP Load_New_Track      

Apply_Scroll_Step:
    LDA ScrollDir
    CMP #$01
    BEQ @GoNext
@GoPrev:
    DEC CurrentTrack
    BNE @Done
    LDA MaxTrack            
    STA CurrentTrack
    RTS
@GoNext:
    INC CurrentTrack
    LDA MaxTrack
    CMP CurrentTrack
    BCS @Done               
    LDA #$01
    STA CurrentTrack
@Done:
    RTS

Wait_VBlank_And_Read:
    INC Entropy             
@VBWait:
    BIT $2002               
    BPL @VBWait
    JSR ReadJoypad_Full     
    RTS

Ev_PlayPause:
    LDA #$86
    STA MMC5_PRG_2
    LDA PlayState
    CMP #$01
    BEQ @ToPause
    CMP #$02
    BEQ @ToPause
@ToPlay:
    LDA Bitmode
    BNE @ApplyPlay
    LDA #$01
    STA Bitmode
@ApplyPlay:
    STA PlayState
    JSR Update_Status_UI        
    JMP @DoRenderResync
@ToPause:
    STA Bitmode
    LDA #$03               
    STA PlayState
    JSR Update_Status_UI        

@DoRenderResync:
@WaitVBlank_Status:
    LDA $2002
    BPL @WaitVBlank_Status
    JSR Force_Render_Status_UI
    JMP Action_Resync

Ev_Stop:
    LDA #$86
    STA MMC5_PRG_2
    LDA #$00
    STA PlayState
    JSR Update_Status_UI        

    LDA #$00
    STA TargetPtr_0
    STA TargetPtr_1
    STA TargetPtr_2
    STA TargetPtr_3
    JSR Set_File_Pointer        
    JSR Update_Remaining_Chunks 
    JSR Recalc_Current_Time     

@WaitVBlank_Stop:
    LDA $2002
    BPL @WaitVBlank_Stop
    JSR Force_Render_Status_UI
    JMP Action_Resync           

Ev_ToggleBit:
    LDA Bitmode
    CMP #$01
    BEQ @Set7
@Set8:
    LDA #$01
    JMP @SaveBit
@Set7:
    LDA #$02
@SaveBit:
    STA Bitmode
    
@WaitVBlank_Bit:
    LDA $2002
    BPL @WaitVBlank_Bit
    JSR Update_Bit_UI           
    
    LDA PlayState
    CMP #$00
    BEQ @ReturnToPause 
    CMP #$03               
    BEQ @ReturnToPause
    
    LDA Bitmode
    STA PlayState      
    JMP Action_Resync
@ReturnToPause:
    JMP Paused_Loop
	
Ev_ToggleMode:
    INC PlayMode
    LDA PlayMode
    CMP #$05
    BCC @SaveMode
    LDA #$00            
@SaveMode:
    STA PlayMode
    JSR Update_Mode_UI          

    LDA PlayMode
    CMP #$04                
    BNE @SkipEntropy        
    LDA RandomSeed          
    EOR Entropy             
    BNE @StoreSeed          
    LDA #$11                
@StoreSeed:
    STA RandomSeed          
    JSR Shuffle_Init        
@SkipEntropy:
    RTS

.include "sdc.asm"
.include "utils.asm"
.include "ui_utils.asm"

; ==============================================================================
; [引导区] 开机制式测速与终极物理换页映射中心
; ==============================================================================
RESET:
    SEI
    CLD
    LDX #$40
    STX $4017
    LDX #$FF
    TXS
    INX
    STX $4010
    STX $2000
    STX $2001

    LDA #$80
    STA MMC5_PCM_DAC    
    LDA #$40
    STA APU_PCM_DAC     

@VblankWait1:
    BIT $2002
    BPL @VblankWait1
@VblankWait2:
    BIT $2002
    BPL @VblankWait2

    ; [测速检测]
@VblankWait3:
    BIT $2002
    BPL @VblankWait3
    
    LDY #$00
    LDX #$00
@MeasureSpeed:
    INX                 
    BNE @SkipY          
    INY                 
@SkipY:
    BIT $2002           
    BPL @MeasureSpeed   
    
    CPY #$0B
    BCS @SetDendy
    CPY #$0A
    BCS @SetPAL
    
@SetNTSC:
    LDA #$01
    STA SystemRegion
    LDY #$80            ; [正确] NTSC 位于 Bank 0 和 1
    LDA #$14            
    JMP @ApplyColor
@SetPAL:
    LDA #$00
    STA SystemRegion
    LDY #$82            ; [核心修复1] PAL 位于 Bank 2 和 3，必须写 $82 (之前错写成 $81)
    LDA #$1A            
    JMP @ApplyColor
@SetDendy:
    LDA #$02
    STA SystemRegion
    LDY #$84            ; [核心修改] DENDY 把这块地毯指定为 Bank 4/5 ($84)
    ;LDY #$80			 ; [正确] NTSC 位于 Bank 0 和 1
	;LDY #$82            ; [核心修复1] PAL 位于 Bank 2 和 3，必须写 $82 (之前错写成 $81)
	LDA #$27         
    
@ApplyColor:
    PHA                 
    LDA #$3F
    STA $2006
    LDA #$00
    STA $2006
    PLA
    STA $2007
    LDA #$00
    STA $2006
    STA $2006
    
    LDX #10
@DelayColor:
@WaitV:
    BIT $2002
    BPL @WaitV
    DEX
    BNE @DelayColor

    ; =========================================================
    ; [终极地毯抽换法] 16KB 独立平层映射
    ; =========================================================
    LDA #$02
    STA MMC5_PRG_MODE   ; 开启 PRG Mode 2: $8000(16KB) + $C000(8KB) + $E000(8KB)
    STY MMC5_PRG_1      ; $5115: NTSC($80) / PAL($82) / Dendy($84)
    LDA #$86
    STA MMC5_PRG_2      ; $5116: 默认挂载全局 Meta Bank 6 ($86)
    LDA #$8F
    STA MMC5_PRG_3      ; $5117: 固定最后 8KB Bank 15 ($8F)

    LDA #$00
    STA MMC5_PCM_CTRL

@VblankWait_A:
    BIT $2002
    BPL @VblankWait_A
@VblankWait_B:
    BIT $2002
    BPL @VblankWait_B

    JSR Init_UI
	
    LDA #$01
    STA CurrentTrack
    STA Bitmode  

	JSR Update_Bit_UI           
       
    LDA #$00
    STA PlayState
    JSR Update_Status_UI
    JSR Force_Render_Status_UI
	
	LDA #$00
    STA PlayMode 
    JSR Update_Mode_UI          
    
    LDA #COLOR_INIT
    JSR Set_Debug_Color

    ; ==============================================================================
    ; [核心修复]：复位/开机状态强制同步
    ; 防止音频播放中途复位导致 N8 Pro ARM 端卡在发送状态，用残存数据污染文件路径
    ; ==============================================================================
@Boot_Drain:
    LDA REG_FIFO_STAT
    BMI @Boot_Drain_Done    ; 检测最高位，若为负 (Bit 7 = 1) 则说明 FIFO 已空
    LDA REG_FIFO_DATA       ; 读出残留的音频垃圾数据并丢弃
    JMP @Boot_Drain
@Boot_Drain_Done:

    ; 发送 Status 命令，强制打断 ARM 当前可能挂起的任何连续读取事务，重置状态机
    JSR Wait_Status         
    ; ==============================================================================

    ; 此时 FIFO 绝对干净，ARM 状态也已就绪，可以安全获取目录了
    JSR Get_Current_Dir
	
    LDA #ROM_TOTAL_TRACKS
    STA MaxTrack

    LDA #$00
    STA PlayMode 
	LDA #$11                
	STA RandomSeed          
    JSR Shuffle_Init        

    LDA #$01
    STA CurrentTrack        
 
    ; --- [新增] 初始化隐藏系统信息 ---
    LDA #$00
    STA SysShowState
    STA HoldB_Timer
    STA HoldB_Lock

    JMP Load_New_Track

; ==============================================================================
; 中断向量表 (永远必须放在全代码最后)
; ==============================================================================
    .pad $FFFA, $EA
    .word RESET     
    .word RESET     
    .word RESET

; ==============================================================================
    .incbin "chrrom.chr"