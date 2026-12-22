; ==============================================================================
; MMC5 ExRAM 动态 UI 引擎与字模库 (CHR-ROM 极速换页版)
; ==============================================================================

Init_UI:
    LDA #$08             ; %00001000 -> 精灵去 $1000，背景留 $0000
    STA $2000
    LDA #$00
    STA $2001
    LDA #$02
    STA $5102
    LDA #$01
    STA $5103
    LDA #$FF
    LDX #$00
@ClearOAM:
    STA $0200, X
    INX
    BNE @ClearOAM
    LDA #$00
    STA $2003
    LDA #$02
    STA $4014
    
    ; =========================================================
    ; [核心修改] 切换到 4KB CHR-ROM 物理换页模式
    ; =========================================================
    LDA #$01             ; 1 = 4KB 独立换页模式
    STA $5101
    LDA #$00
    STA $5130
    STA $5123            ; [修复 Mesen 黑屏] 必须设为 $5123 才能挂载背景图层！
    STA $5127            ; 顺手把精灵图层也置 0 防错
    ; =========================================================
    
    LDA #$02
    STA $5104            
    LDA #$AA
    STA $5105  
    LDA $2002
    LDA #$3F
    STA $2006
    LDA #$00
    STA $2006
    LDX #$00
@InitPal:
    LDA Default_Palette, X
    STA $2007
    INX
    CPX #$20
    BNE @InitPal
    
    LDA $2002
    LDA #$00
    STA $2006
    STA $2006
    
    LDA #<UI_Nametable_Data
    STA $00
    LDA #>UI_Nametable_Data
    STA $01
    LDA #$00
    STA $02
    LDA #$5C
    STA $03
    LDX #$03      
    LDY #$00
@LoadNametable:
    LDA ($00), Y
    STA ($02), Y
    INY
    BNE @LoadNametable
    INC $01
    INC $03
    DEX
    BNE @LoadNametable
@LoadNametable_Tail:
    LDA ($00), Y
    STA ($02), Y
    INY
    CPY #192
    BNE @LoadNametable_Tail
    
    LDA $2002
    LDA #$00
    STA $2005
    STA $2005

    ; ========================================================
    ; [致命漏洞修复] 必须把 ExRAM 恢复为 $00 (双端口模式)！
    ; ========================================================
    LDA #$00             
    STA $5104            
    ; ========================================================

    IF ROM_LYRIC_MODE == 1
        LDA #$00
        STA MMC5_LYRIC_LO
        LDA #$84        ; bit7=1 开启歌词分区, 高5位=$04 -> 1KB 空白块 1024
        STA MMC5_LYRIC_HI
    ELSE
        LDA #$00
        STA MMC5_LYRIC_LO
        STA MMC5_LYRIC_HI ; 显式关闭歌词分区 (防呆: 即使残留 Album.rbf 也不受影响)
    ENDIF

    LDA #$0A
    STA $2001
    RTS

Load_Track_Text:
    LDA CurrentTrack
    SEC
    SBC #$01
    STA $5123
    RTS

Update_Track_UI:
    IF ROM_IS_255_MODE == 0
        ; --- 99 首原版居中模式 (起点 X=9) ---
        LDA #TILE_COLON_TOP
        STA $5D2B+UI_ROW_OFF
        LDA #TILE_COLON_BOT
        STA $5D4B+UI_ROW_OFF
        LDA DynMin_T_Top
        STA $5D29+UI_ROW_OFF
        LDA DynMin_T_Bot
        STA $5D49+UI_ROW_OFF
        LDA DynMin_U_Top
        STA $5D2A+UI_ROW_OFF
        LDA DynMin_U_Bot
        STA $5D4A+UI_ROW_OFF
        LDA DynSec_T_Top
        STA $5D2C+UI_ROW_OFF
        LDA DynSec_T_Bot
        STA $5D4C+UI_ROW_OFF
        LDA DynSec_U_Top
        STA $5D2D+UI_ROW_OFF
        LDA DynSec_U_Bot
        STA $5D4D+UI_ROW_OFF
        LDA #TILE_SLASH_TOP
        STA $5D2E+UI_ROW_OFF
        LDA #TILE_SLASH_BOT
        STA $5D4E+UI_ROW_OFF
        LDX TrackMin
        LDA Table_Tens_Top, X
        STA $5D2F+UI_ROW_OFF
        LDA Table_Tens_Bot, X
        STA $5D4F+UI_ROW_OFF
        LDA Table_Ones_Top, X
        STA $5D30+UI_ROW_OFF
        LDA Table_Ones_Bot, X
        STA $5D50+UI_ROW_OFF
        LDA #TILE_COLON_TOP
        STA $5D31+UI_ROW_OFF
        LDA #TILE_COLON_BOT
        STA $5D51+UI_ROW_OFF
        LDX TrackSec
        LDA Table_Tens_Top, X
        STA $5D32+UI_ROW_OFF
        LDA Table_Tens_Bot, X
        STA $5D52+UI_ROW_OFF
        LDA Table_Ones_Top, X
        STA $5D33+UI_ROW_OFF
        LDA Table_Ones_Bot, X
        STA $5D53+UI_ROW_OFF

        LDA #TILE_SLASH_TOP
        STA $5D6B+UI_ROW_OFF
        LDA #TILE_SLASH_BOT
        STA $5D8B+UI_ROW_OFF
        LDX CurrentTrack
        LDA Table_Tens_Top, X
        STA $5D69+UI_ROW_OFF
        LDA Table_Tens_Bot, X
        STA $5D89+UI_ROW_OFF
        LDA Table_Ones_Top, X
        STA $5D6A+UI_ROW_OFF
        LDA Table_Ones_Bot, X
        STA $5D8A+UI_ROW_OFF
        LDX MaxTrack
        LDA Table_Tens_Top, X
        STA $5D6C+UI_ROW_OFF
        LDA Table_Tens_Bot, X
        STA $5D8C+UI_ROW_OFF
        LDA Table_Ones_Top, X
        STA $5D6D+UI_ROW_OFF
        LDA Table_Ones_Bot, X
        STA $5D8D+UI_ROW_OFF
    ELSE
        ; --- 255 首对齐模式 (起点全盘回调至 X=9) ---
        LDA #TILE_COLON_TOP
        STA $5D2B+UI_ROW_OFF
        LDA #TILE_COLON_BOT
        STA $5D4B+UI_ROW_OFF
        LDA DynMin_T_Top
        STA $5D29+UI_ROW_OFF
        LDA DynMin_T_Bot
        STA $5D49+UI_ROW_OFF
        LDA DynMin_U_Top
        STA $5D2A+UI_ROW_OFF
        LDA DynMin_U_Bot
        STA $5D4A+UI_ROW_OFF
        LDA DynSec_T_Top
        STA $5D2C+UI_ROW_OFF
        LDA DynSec_T_Bot
        STA $5D4C+UI_ROW_OFF
        LDA DynSec_U_Top
        STA $5D2D+UI_ROW_OFF
        LDA DynSec_U_Bot
        STA $5D4D+UI_ROW_OFF
        
        LDA #TILE_SLASH_TOP
        STA $5D2E+UI_ROW_OFF
        LDA #TILE_SLASH_BOT
        STA $5D4E+UI_ROW_OFF
        LDX TrackMin
        LDA Table_Tens_Top, X
        STA $5D2F+UI_ROW_OFF
        LDA Table_Tens_Bot, X
        STA $5D4F+UI_ROW_OFF
        LDA Table_Ones_Top, X
        STA $5D30+UI_ROW_OFF
        LDA Table_Ones_Bot, X
        STA $5D50+UI_ROW_OFF
        LDA #TILE_COLON_TOP
        STA $5D31+UI_ROW_OFF
        LDA #TILE_COLON_BOT
        STA $5D51+UI_ROW_OFF
        LDX TrackSec
        LDA Table_Tens_Top, X
        STA $5D32+UI_ROW_OFF
        LDA Table_Tens_Bot, X
        STA $5D52+UI_ROW_OFF
        LDA Table_Ones_Top, X
        STA $5D33+UI_ROW_OFF
        LDA Table_Ones_Bot, X
        STA $5D53+UI_ROW_OFF

        ; 曲目进度行 (起点同样回调至 $5D69)
        LDA #TILE_SLASH_TOP
        STA $5D6C+UI_ROW_OFF      
        LDA #TILE_SLASH_BOT
        STA $5D8C+UI_ROW_OFF
        LDX CurrentTrack
        LDA Table_Hunds_Top, X
        STA $5D69+UI_ROW_OFF
        LDA Table_Hunds_Bot, X
        STA $5D89+UI_ROW_OFF
        LDA Table_Tens_Top, X
        STA $5D6A+UI_ROW_OFF
        LDA Table_Tens_Bot, X
        STA $5D8A+UI_ROW_OFF
        LDA Table_Ones_Top, X
        STA $5D6B+UI_ROW_OFF
        LDA Table_Ones_Bot, X
        STA $5D8B+UI_ROW_OFF
        LDX MaxTrack
        LDA Table_Hunds_Top, X
        STA $5D6D+UI_ROW_OFF
        LDA Table_Hunds_Bot, X
        STA $5D8D+UI_ROW_OFF
        LDA Table_Tens_Top, X
        STA $5D6E+UI_ROW_OFF
        LDA Table_Tens_Bot, X
        STA $5D8E+UI_ROW_OFF
        LDA Table_Ones_Top, X
        STA $5D6F+UI_ROW_OFF
        LDA Table_Ones_Bot, X
        STA $5D8F+UI_ROW_OFF
    ENDIF
    RTS

Update_Bit_UI:
    LDA Bitmode
    CMP #$01
    BEQ @Is8Bit
@Is7Bit:
    LDA #TILE_NUM_7_TOP
    STA $5DA9+UI_ROW_OFF
    LDA #TILE_NUM_7_BOT
    STA $5DC9+UI_ROW_OFF
    JMP @Write
@Is8Bit:
    LDA #TILE_NUM_8_TOP
    STA $5DA9+UI_ROW_OFF
    LDA #TILE_NUM_8_BOT
    STA $5DC9+UI_ROW_OFF
@Write:
    LDA #TILE_SPACE_TOP
    STA $5DAA+UI_ROW_OFF
    LDA #TILE_B_TOP
    STA $5DAB+UI_ROW_OFF
    LDA #TILE_I_TOP
    STA $5DAC+UI_ROW_OFF
    LDA #TILE_T_TOP
    STA $5DAD+UI_ROW_OFF
    LDA #TILE_SPACE_BOT
    STA $5DCA+UI_ROW_OFF
    LDA #TILE_B_BOT
    STA $5DCB+UI_ROW_OFF
    LDA #TILE_I_BOT
    STA $5DCC+UI_ROW_OFF
    LDA #TILE_T_BOT
    STA $5DCD+UI_ROW_OFF
    RTS

Update_Status_UI:
    LDA PlayState
    CMP #$00
    BEQ @ShowIdle
    CMP #$03             
    BEQ @ShowPause
@ShowPlay:
    LDA #STAT_播放_0
    STA DynStat_0
    LDA #STAT_播放_1
    STA DynStat_1
    LDA #STAT_播放_2
    STA DynStat_2
    LDA #STAT_播放_3
    STA DynStat_3
    LDA #STAT_播放_4
    STA DynStat_4
    LDA #STAT_播放_5
    STA DynStat_5
    LDA #STAT_播放_6
    STA DynStat_6
    LDA #STAT_播放_7
    STA DynStat_7
    RTS
@ShowPause:
    LDA #STAT_暂停_0
    STA DynStat_0
    LDA #STAT_暂停_1
    STA DynStat_1
    LDA #STAT_暂停_2
    STA DynStat_2
    LDA #STAT_暂停_3
    STA DynStat_3
    LDA #STAT_暂停_4
    STA DynStat_4
    LDA #STAT_暂停_5
    STA DynStat_5
    LDA #STAT_暂停_6
    STA DynStat_6
    LDA #STAT_暂停_7
    STA DynStat_7
    RTS
@ShowIdle:
    LDA #STAT_待机_0
    STA DynStat_0
    LDA #STAT_待机_1
    STA DynStat_1
    LDA #STAT_待机_2
    STA DynStat_2
    LDA #STAT_待机_3
    STA DynStat_3
    LDA #STAT_待机_4
    STA DynStat_4
    LDA #STAT_待机_5
    STA DynStat_5
    LDA #STAT_待机_6
    STA DynStat_6
    LDA #STAT_待机_7
    STA DynStat_7
    RTS

Force_Render_Status_UI:
    LDA DynStat_0
    STA $5DE9+UI_ROW_OFF
    LDA DynStat_1
    STA $5DEA+UI_ROW_OFF
    LDA DynStat_2
    STA $5DEB+UI_ROW_OFF
    LDA DynStat_3
    STA $5DEC+UI_ROW_OFF
    LDA DynStat_4
    STA $5E09+UI_ROW_OFF
    LDA DynStat_5
    STA $5E0A+UI_ROW_OFF
    LDA DynStat_6
    STA $5E0B+UI_ROW_OFF
    LDA DynStat_7
    STA $5E0C+UI_ROW_OFF
    RTS

Update_Mode_UI:
    LDA PlayMode
    CMP #$00
    BNE @Check_1
    JMP @ShowLP
@Check_1:
    CMP #$01
    BNE @Check_2
    JMP @ShowLR
@Check_2:
    CMP #$02
    BNE @Check_3
    JMP @ShowSP
@Check_3:
    CMP #$03
    BNE @ShowRD
    JMP @ShowSR

@ShowRD:                 
    LDA #STAT_随机播放_0
    STA $5E29+UI_ROW_OFF
    LDA #STAT_随机播放_1
    STA $5E2A+UI_ROW_OFF
    LDA #STAT_随机播放_2
    STA $5E2B+UI_ROW_OFF
    LDA #STAT_随机播放_3
    STA $5E2C+UI_ROW_OFF
    LDA #STAT_随机播放_4
    STA $5E2D+UI_ROW_OFF
    LDA #STAT_随机播放_5
    STA $5E2E+UI_ROW_OFF
    LDA #STAT_随机播放_6
    STA $5E2F+UI_ROW_OFF
    LDA #STAT_随机播放_7
    STA $5E30+UI_ROW_OFF
    LDA #STAT_随机播放_8
    STA $5E49+UI_ROW_OFF
    LDA #STAT_随机播放_9
    STA $5E4A+UI_ROW_OFF
    LDA #STAT_随机播放_10
    STA $5E4B+UI_ROW_OFF
    LDA #STAT_随机播放_11
    STA $5E4C+UI_ROW_OFF
    LDA #STAT_随机播放_12
    STA $5E4D+UI_ROW_OFF
    LDA #STAT_随机播放_13
    STA $5E4E+UI_ROW_OFF
    LDA #STAT_随机播放_14
    STA $5E4F+UI_ROW_OFF
    LDA #STAT_随机播放_15
    STA $5E50+UI_ROW_OFF
    JMP @EndMode

@ShowLP:                 
    LDA #STAT_顺序播放_0
    STA $5E29+UI_ROW_OFF
    LDA #STAT_顺序播放_1
    STA $5E2A+UI_ROW_OFF
    LDA #STAT_顺序播放_2
    STA $5E2B+UI_ROW_OFF
    LDA #STAT_顺序播放_3
    STA $5E2C+UI_ROW_OFF
    LDA #STAT_顺序播放_4
    STA $5E2D+UI_ROW_OFF
    LDA #STAT_顺序播放_5
    STA $5E2E+UI_ROW_OFF
    LDA #STAT_顺序播放_6
    STA $5E2F+UI_ROW_OFF
    LDA #STAT_顺序播放_7
    STA $5E30+UI_ROW_OFF
    LDA #STAT_顺序播放_8
    STA $5E49+UI_ROW_OFF
    LDA #STAT_顺序播放_9
    STA $5E4A+UI_ROW_OFF
    LDA #STAT_顺序播放_10
    STA $5E4B+UI_ROW_OFF
    LDA #STAT_顺序播放_11
    STA $5E4C+UI_ROW_OFF
    LDA #STAT_顺序播放_12
    STA $5E4D+UI_ROW_OFF
    LDA #STAT_顺序播放_13
    STA $5E4E+UI_ROW_OFF
    LDA #STAT_顺序播放_14
    STA $5E4F+UI_ROW_OFF
    LDA #STAT_顺序播放_15
    STA $5E50+UI_ROW_OFF
    JMP @EndMode

@ShowLR:                 
    LDA #STAT_循环播放_0
    STA $5E29+UI_ROW_OFF
    LDA #STAT_循环播放_1
    STA $5E2A+UI_ROW_OFF
    LDA #STAT_循环播放_2
    STA $5E2B+UI_ROW_OFF
    LDA #STAT_循环播放_3
    STA $5E2C+UI_ROW_OFF
    LDA #STAT_循环播放_4
    STA $5E2D+UI_ROW_OFF
    LDA #STAT_循环播放_5
    STA $5E2E+UI_ROW_OFF
    LDA #STAT_循环播放_6
    STA $5E2F+UI_ROW_OFF
    LDA #STAT_循环播放_7
    STA $5E30+UI_ROW_OFF
    LDA #STAT_循环播放_8
    STA $5E49+UI_ROW_OFF
    LDA #STAT_循环播放_9
    STA $5E4A+UI_ROW_OFF
    LDA #STAT_循环播放_10
    STA $5E4B+UI_ROW_OFF
    LDA #STAT_循环播放_11
    STA $5E4C+UI_ROW_OFF
    LDA #STAT_循环播放_12
    STA $5E4D+UI_ROW_OFF
    LDA #STAT_循环播放_13
    STA $5E4E+UI_ROW_OFF
    LDA #STAT_循环播放_14
    STA $5E4F+UI_ROW_OFF
    LDA #STAT_循环播放_15
    STA $5E50+UI_ROW_OFF
    JMP @EndMode

@ShowSP:                 
    LDA #STAT_单曲播放_0
    STA $5E29+UI_ROW_OFF
    LDA #STAT_单曲播放_1
    STA $5E2A+UI_ROW_OFF
    LDA #STAT_单曲播放_2
    STA $5E2B+UI_ROW_OFF
    LDA #STAT_单曲播放_3
    STA $5E2C+UI_ROW_OFF
    LDA #STAT_单曲播放_4
    STA $5E2D+UI_ROW_OFF
    LDA #STAT_单曲播放_5
    STA $5E2E+UI_ROW_OFF
    LDA #STAT_单曲播放_6
    STA $5E2F+UI_ROW_OFF
    LDA #STAT_单曲播放_7
    STA $5E30+UI_ROW_OFF
    LDA #STAT_单曲播放_8
    STA $5E49+UI_ROW_OFF
    LDA #STAT_单曲播放_9
    STA $5E4A+UI_ROW_OFF
    LDA #STAT_单曲播放_10
    STA $5E4B+UI_ROW_OFF
    LDA #STAT_单曲播放_11
    STA $5E4C+UI_ROW_OFF
    LDA #STAT_单曲播放_12
    STA $5E4D+UI_ROW_OFF
    LDA #STAT_单曲播放_13
    STA $5E4E+UI_ROW_OFF
    LDA #STAT_单曲播放_14
    STA $5E4F+UI_ROW_OFF
    LDA #STAT_单曲播放_15
    STA $5E50+UI_ROW_OFF
    JMP @EndMode

@ShowSR:                 
    LDA #STAT_单曲循环_0
    STA $5E29+UI_ROW_OFF
    LDA #STAT_单曲循环_1
    STA $5E2A+UI_ROW_OFF
    LDA #STAT_单曲循环_2
    STA $5E2B+UI_ROW_OFF
    LDA #STAT_单曲循环_3
    STA $5E2C+UI_ROW_OFF
    LDA #STAT_单曲循环_4
    STA $5E2D+UI_ROW_OFF
    LDA #STAT_单曲循环_5
    STA $5E2E+UI_ROW_OFF
    LDA #STAT_单曲循环_6
    STA $5E2F+UI_ROW_OFF
    LDA #STAT_单曲循环_7
    STA $5E30+UI_ROW_OFF
    LDA #STAT_单曲循环_8
    STA $5E49+UI_ROW_OFF
    LDA #STAT_单曲循环_9
    STA $5E4A+UI_ROW_OFF
    LDA #STAT_单曲循环_10
    STA $5E4B+UI_ROW_OFF
    LDA #STAT_单曲循环_11
    STA $5E4C+UI_ROW_OFF
    LDA #STAT_单曲循环_12
    STA $5E4D+UI_ROW_OFF
    LDA #STAT_单曲循环_13
    STA $5E4E+UI_ROW_OFF
    LDA #STAT_单曲循环_14
    STA $5E4F+UI_ROW_OFF
    LDA #STAT_单曲循环_15
    STA $5E50+UI_ROW_OFF
@EndMode:
    RTS

Default_Palette:
    .byte $11, $30, $30, $30
    .byte $11, $30, $30, $30
    .byte $11, $30, $30, $30
    .byte $11, $30, $30, $30
    .byte $11, $30, $30, $30
    .byte $11, $30, $30, $30
    .byte $11, $30, $30, $30
    .byte $11, $30, $30, $30

; ==============================================================================
; 强制重算当前时间并立即刷新显存
; ==============================================================================
Recalc_Current_Time:
    LDA CurrentPtr_0
    STA Div_Num_0
    LDA CurrentPtr_1
    STA Div_Num_1
    LDA CurrentPtr_2
    STA Div_Num_2
    LDA CurrentPtr_3
    STA Div_Num_3
    
    LDA #$00
    STA Div_Rem_0
    STA Div_Rem_1
    STA Div_Rem_2
    
    LDX #32
@DivLoop:
    ASL Div_Num_0
    ROL Div_Num_1
    ROL Div_Num_2
    ROL Div_Num_3
    ROL Div_Rem_0
    ROL Div_Rem_1
    ROL Div_Rem_2     
    SEC
    LDA Div_Rem_0
    SBC #$75         
    TAY               
    LDA Div_Rem_1
    SBC #$A6          
    PHA               
    LDA Div_Rem_2
    SBC #$00          
    BCC @RestoreStack 
    STA Div_Rem_2     
    PLA               
    STA Div_Rem_1     
    STY Div_Rem_0     
    INC Div_Num_0     
    JMP @NextBit
@RestoreStack:
    PLA               
@NextBit:
    DEX
    BNE @DivLoop
    
    LDA #$00
    STA CurMin
@SecLoop:
    SEC
    LDA Div_Num_0
    SBC #60           
    TAY
    LDA Div_Num_1
    SBC #0            
    BCC @SecDone      
    STY Div_Num_0
    STA Div_Num_1
    INC CurMin      
    JMP @SecLoop
@SecDone:
    LDA Div_Num_0
    STA CurSec      
    
    LDX CurMin
    LDA Table_Tens_Top, X
    STA DynMin_T_Top
    LDA Table_Tens_Bot, X
    STA DynMin_T_Bot
    LDA Table_Ones_Top, X
    STA DynMin_U_Top
    LDA Table_Ones_Bot, X
    STA DynMin_U_Bot
    
    LDX CurSec
    LDA Table_Tens_Top, X
    STA DynSec_T_Top
    LDA Table_Tens_Bot, X
    STA DynSec_T_Bot
    LDA Table_Ones_Top, X
    STA DynSec_U_Top
    LDA Table_Ones_Bot, X
    STA DynSec_U_Bot
    
    ; ========================================================
    ; [关键修复] 利用 MMC5 双端口特性，直接写显存，不关屏不撕裂！
    ; ========================================================
    LDA DynMin_T_Top
    STA ADDR_MIN_T_TOP
    LDA DynMin_T_Bot
    STA ADDR_MIN_T_BOT
    LDA DynMin_U_Top
    STA ADDR_MIN_U_TOP
    LDA DynMin_U_Bot
    STA ADDR_MIN_U_BOT
    
    LDA DynSec_T_Top
    STA ADDR_SEC_T_TOP
    LDA DynSec_T_Bot
    STA ADDR_SEC_T_BOT
    LDA DynSec_U_Top
    STA ADDR_SEC_U_TOP
    LDA DynSec_U_Bot
    STA ADDR_SEC_U_BOT
    
    ; 重置亚秒防止跳秒
    LDA #$00
    STA SubSec_L
    STA SubSec_H
    JSR Sync_Lyric_To_Ptr
    RTS
	
; ==============================================================================
; [新增] 动态渲染系统信息 (SYS: PAL / NTSC / DENDY)
; 位置: Y=27 (Top), Y=28 (Bot), X=19 
; 对应地址: $5F73 (Top), $5F93 (Bot)
; ==============================================================================
Render_Sys_UI:
@WaitV:
    BIT $2002
    BPL @WaitV              ; 等待 VBlank 确保大面积文字刷新不撕裂
    
    LDA SysShowState
    BNE @Show_Text
    
@Hide_Text:
    ; 隐藏时，用 10 个空格覆盖这片区域 (最长 DENDY 加前缀是 10 个字符)
    LDX #$00
    LDA #TILE_SPACE_TOP
@Hide_Top:
    STA $5F73, X
    INX
    CPX #10
    BNE @Hide_Top
    
    LDX #$00
    LDA #TILE_SPACE_BOT
@Hide_Bot:
    STA $5F93, X
    INX
    CPX #10
    BNE @Hide_Bot
    RTS

@Show_Text:
    ; 无论什么制式，前 5 个字符都是固定前缀 "SYS: "
    LDA #TILE_S_TOP
    STA $5F73
    STA $5F75
    LDA #TILE_Y_TOP
    STA $5F74
    LDA #TILE_COLON_TOP
    STA $5F76
    LDA #TILE_SPACE_TOP
    STA $5F77
    
    LDA #TILE_S_BOT
    STA $5F93
    STA $5F95
    LDA #TILE_Y_BOT
    STA $5F94
    LDA #TILE_COLON_BOT
    STA $5F96
    LDA #TILE_SPACE_BOT
    STA $5F97

    ; 检测当前运行的开机环境
    LDA SystemRegion
    CMP #$00
    BEQ @Draw_PAL
    CMP #$01
    BEQ @Draw_NTSC
    JMP @Draw_DENDY

@Draw_PAL:
    LDA #TILE_P_TOP
    STA $5F78
    LDA #TILE_A_TOP
    STA $5F79
    LDA #TILE_L_TOP
    STA $5F7A
    LDA #TILE_SPACE_TOP  ; 清理尾部可能的残存废字
    STA $5F7B
    STA $5F7C
    
    LDA #TILE_P_BOT
    STA $5F98
    LDA #TILE_A_BOT
    STA $5F99
    LDA #TILE_L_BOT
    STA $5F9A
    LDA #TILE_SPACE_BOT
    STA $5F9B
    STA $5F9C
    RTS

@Draw_NTSC:
    LDA #TILE_N_TOP
    STA $5F78
    LDA #TILE_T_TOP
    STA $5F79
    LDA #TILE_S_TOP
    STA $5F7A
    LDA #TILE_C_TOP
    STA $5F7B
    LDA #TILE_SPACE_TOP
    STA $5F7C
    
    LDA #TILE_N_BOT
    STA $5F98
    LDA #TILE_T_BOT
    STA $5F99
    LDA #TILE_S_BOT
    STA $5F9A
    LDA #TILE_C_BOT
    STA $5F9B
    LDA #TILE_SPACE_BOT
    STA $5F9C
    RTS

@Draw_DENDY:
    LDA #TILE_D_TOP
    STA $5F78
    STA $5F7B
    LDA #TILE_E_TOP
    STA $5F79
    LDA #TILE_N_TOP
    STA $5F7A
    LDA #TILE_Y_TOP
    STA $5F7C
    
    LDA #TILE_D_BOT
    STA $5F98
    STA $5F9B
    LDA #TILE_E_BOT
    STA $5F99
    LDA #TILE_N_BOT
    STA $5F9A
    LDA #TILE_Y_BOT
    STA $5F9C
    RTS

; ==============================================================================
; [新增] 按 CurrentPtr >> 12 (96.12ms) 精准定位当前歌词与下一句预取
; ==============================================================================
Sync_Lyric_To_Ptr:
    IF ROM_LYRIC_MODE == 0
        LDA #$87
        STA CurLyricPrgBank
        LDA #$FF
        STA NextTick_L
        STA NextTick_H
        LDA #$00
        STA LyricState
        RTS
    ENDIF
    ; 1. 计算 LyricTick = CurrentPtr >> 12 (纯移位，零除法)
    LDA CurrentPtr_1
    STA LyricTmp_0
    LDA CurrentPtr_2
    STA LyricTmp_1
    LDA CurrentPtr_3
    STA LyricTmp_2
    LDX #$04
@Shift12:
    LSR LyricTmp_2
    ROR LyricTmp_1
    ROR LyricTmp_0
    DEX
    BNE @Shift12
    LDA LyricTmp_0
    STA LyricTick_L
    LDA LyricTmp_1
    STA LyricTick_H

    ; 2. 从 Meta Bank ($86) 读取本曲目歌词表入口
    LDA #$86
    STA MMC5_PRG_2
    LDX CurrentTrack
    LDA Table_Lyric_Bank, X
    STA CurLyricPrgBank
    LDA Table_Lyric_PtrL, X
    STA LyricPtr_L
    LDA Table_Lyric_PtrH, X
    STA LyricPtr_H

    ; 3. 切入该曲目歌词 Bank，初始化默认空白歌词 ($0400)
    LDA CurLyricPrgBank
    STA MMC5_PRG_2
    LDA #$00
    STA LyricCurBnk_L
    LDA #$84
    STA LyricCurBnk_H

@ScanLoop:
    LDY #$00
    LDA (LyricPtr_L), Y     ; Entry Tick_L
    STA NextTick_L
    INY
    LDA (LyricPtr_L), Y     ; Entry Tick_H
    STA NextTick_H
    INY
    LDA (LyricPtr_L), Y     ; Entry Bank_L
    STA NextBank_L
    INY
    LDA (LyricPtr_L), Y     ; Entry Bank_H
    STA NextBank_H

    CLC
    LDA LyricPtr_L
    ADC #$04
    STA LyricPtr_L
    BCC @NoPtrCarry
    INC LyricPtr_H
@NoPtrCarry:

    ; 比较 EntryTick 与 LyricTick: 若 EntryTick > LyricTick 则命中下一句
    ; (遇到 $FFFF 结束哨兵时也必然 > LyricTick，安全退出)
    LDA LyricTick_H
    CMP NextTick_H
    BCC @FoundNext
    BNE @TakeEntry
    LDA LyricTick_L
    CMP NextTick_L
    BCC @FoundNext

@TakeEntry:
    LDA NextBank_L
    STA LyricCurBnk_L
    LDA NextBank_H
    STA LyricCurBnk_H
    JMP @ScanLoop

@FoundNext:
    ; 若当前仍在第一句之前 (LyricCurBnk 仍为空白 $0400) 且本曲有有效歌词 (NextTick != $FFFF)
    ; 则直接在停止/待机/开头阶段提前显示第一句歌词
    LDA LyricCurBnk_H
    CMP #$84
    BNE @CommitCurLyric
    LDA LyricCurBnk_L
    BNE @CommitCurLyric
@CheckShowFirst:
    LDA NextTick_H
    AND NextTick_L
    CMP #$FF
    BEQ @CommitCurLyric
    LDA NextBank_L
    STA LyricCurBnk_L
    LDA NextBank_H
    STA LyricCurBnk_H

@CommitCurLyric:
    LDA LyricCurBnk_L
    STA MMC5_LYRIC_LO
    LDA LyricCurBnk_H
    STA MMC5_LYRIC_HI
    LDA #$00
    STA LyricState

    ; 恢复 Meta Bank ($86)
    LDA #$86
    STA MMC5_PRG_2
    RTS
