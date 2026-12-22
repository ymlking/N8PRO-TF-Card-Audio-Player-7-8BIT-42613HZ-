; ==============================================================================
; 基础工具与辅助逻辑 (动态洗牌引擎 & 终极静音极速快进/快退)
; ==============================================================================

Go_Next_Track:
    LDA #$86
    STA MMC5_PRG_2
    LDA PlayMode
    CMP #$00
    BEQ Mode_LP             ; LP: 顺序播放
    CMP #$01
    BEQ Mode_LR             ; LR: 列表循环
    CMP #$02
    BEQ Mode_SP             ; SP: 单曲播放
    CMP #$03
    BEQ Mode_SR             ; SR: 单曲循环
    CMP #$04
    BEQ Mode_RD             ; RD: 随机洗牌

Mode_LR:
    INC CurrentTrack
    LDA MaxTrack
    CMP CurrentTrack
    BCS @Do_Switch
    LDA #$01
    STA CurrentTrack
@Do_Switch:
    JMP Load_New_Track 

Mode_SR:
    JMP Load_New_Track      

Mode_LP:
    LDA MaxTrack
    CMP CurrentTrack
    BEQ @End_Of_List        
    INC CurrentTrack
    JMP Load_New_Track
@End_Of_List:
    LDA #$00                ; 强制将状态机设为停止 (0)
    STA PlayState
    LDA #$01
    STA CurrentTrack
    JMP Load_New_Track      ; 重新执行加载，等待指令

Mode_SP:
    JMP Ev_Stop             

Mode_RD:
    LDA MaxTrack
    CMP #$02
    BCC Mode_SR             
    JSR Shuffle_Pick_Next   
    JMP Load_New_Track

; ==============================================================================
; 随机洗牌算法 (LFSR 引擎)
; ==============================================================================
Shuffle_Pick_Next:
    LDA MaxTrack
    CMP #$02
    BCC @Single_Track_Exit
    LDA PlayedCount
    CMP MaxTrack
    BCC @Do_Random_Find
    JSR Shuffle_Init
@Do_Random_Find:
    JSR LFSR_Generate
    LDA RandomSeed
@Mod_Loop:
    CMP MaxTrack
    BCC @Mod_Done
    SBC MaxTrack
    JMP @Mod_Loop
@Mod_Done:
    CLC
    ADC #$01
    TAX
    ; --- [修复] 刚重置牌堆时避开当前曲目，防止连播两遍 ---
    LDA PlayedCount
    BNE @Check_Pool
    CPX CurrentTrack
    BNE @Check_Pool
    INX
    CPX MaxTrack
    BCC @Check_Pool
    BEQ @Check_Pool
    LDX #$01
    ; ----------------------------------------------------
@Check_Pool:
    LDA Played_Flags, X
    BEQ @Found_Fresh_Track
    INX
    CPX MaxTrack
    BCC @No_Wrap
    BEQ @No_Wrap
    LDX #$01
@No_Wrap:
    JMP @Check_Pool
@Found_Fresh_Track:
    LDA #$01
    STA Played_Flags, X
    INC PlayedCount
    STX CurrentTrack
@Single_Track_Exit:
    RTS

LFSR_Generate:
    LDA RandomSeed
    EOR Entropy       ; 与物理熵值混合
    BNE @Do_Shift     
    LDA #$11          ; 兜底防止死锁             
@Do_Shift:
    LSR A                   
    BCC @Skip_XOR
    EOR #$B4                
@Skip_XOR:
    STA RandomSeed
    RTS

Shuffle_Init:
    LDA #$00
    STA PlayedCount
    LDX MaxTrack
@ClearLoop:
    STA Played_Flags, X     
    DEX
    BNE @ClearLoop
    RTS

; ==============================================================================
; 硬件通信基础辅助
; ==============================================================================
ReadJoypad_Full:
    LDA JoypadState
    STA JoypadLast
    LDA #$01
    STA $4016
    LDA #$00
    STA $4016
    LDX #$08
@JoyLoop:
    LDA $4016
    LSR A
    ROL JoypadState
    DEX
    BNE @JoyLoop
    RTS

N8_Safe_Vacuum:
    LDX #$10            
@Loop:
    LDA REG_FIFO_STAT
    BMI @Done           
    LDA REG_FIFO_DATA   
    DEX
    BNE @Loop
@Done:
    RTS

; ==============================================================================
; 32位核心数学引擎
; ==============================================================================
Add32_10Sec:
    CLC
    LDA CurrentPtr_0
    ADC #$92
    STA TargetPtr_0
    LDA CurrentPtr_1
    ADC #$80
    STA TargetPtr_1
    LDA CurrentPtr_2
    ADC #$06
    STA TargetPtr_2
    LDA CurrentPtr_3
    ADC #$00
    STA TargetPtr_3
    RTS

Sub32_10Sec:
    SEC
    LDA CurrentPtr_0
    SBC #$92
    STA TargetPtr_0
    LDA CurrentPtr_1
    SBC #$80
    STA TargetPtr_1
    LDA CurrentPtr_2
    SBC #$06
    STA TargetPtr_2
    LDA CurrentPtr_3
    SBC #$00
    STA TargetPtr_3
    RTS

Cmp32_Target_FileSize:
    LDA TargetPtr_3
    CMP FileSize_3
    BNE @Done
    LDA TargetPtr_2
    CMP FileSize_2
    BNE @Done
    LDA TargetPtr_1
    CMP FileSize_1
    BNE @Done
    LDA TargetPtr_0
    CMP FileSize_0
@Done:
    RTS

Calc_Total_Time:
    LDA FileSize_0
    STA Div_Num_0
    LDA FileSize_1
    STA Div_Num_1
    LDA FileSize_2
    STA Div_Num_2
    LDA FileSize_3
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
    STA TrackMin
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
    INC TrackMin      
    JMP @SecLoop
@SecDone:
    LDA Div_Num_0
    STA TrackSec      
    RTS
	
Update_Remaining_Chunks:
    SEC
    ; --- [新增] 先算第 0 字节，仅为了产生正确的借位标志 ---
    LDA FileSize_0
    SBC CurrentPtr_0
    ; 注意：算完直接丢弃，不需要 STA，因为我们不需要保存这个碎片，只要它产生的借位信号
    ; ----------------------------------------------------

    ; 接下来正常算剩下的区块，此时的 Carry 标志已经是完全精准的了
    LDA FileSize_1         
    SBC CurrentPtr_1
    STA Track_Chunks_L
    
    LDA FileSize_2
    SBC CurrentPtr_2
    STA Track_Chunks_H
    
    LDA FileSize_3
    SBC CurrentPtr_3
    STA Track_Chunks_E
    RTS

; ==============================================================================
; 欠款比对与扣除数学库 (用于防击穿循环)
; ==============================================================================
Cmp32_Debt_FileSize:
    LDA DebtPtr_3
    CMP FileSize_3
    BNE @Done
    LDA DebtPtr_2
    CMP FileSize_2
    BNE @Done
    LDA DebtPtr_1
    CMP FileSize_1
    BNE @Done
    LDA DebtPtr_0
    CMP FileSize_0
@Done:
    RTS

Sub32_Debt_FileSize:
    SEC
    LDA DebtPtr_0
    SBC FileSize_0
    STA DebtPtr_0
    LDA DebtPtr_1
    SBC FileSize_1
    STA DebtPtr_1
    LDA DebtPtr_2
    SBC FileSize_2
    STA DebtPtr_2
    LDA DebtPtr_3
    SBC FileSize_3
    STA DebtPtr_3
    RTS
	
; ==============================================================================
; 🚀 终极静音极速快进/快退引擎 (纯 UI 假跑，松手真实结算)
; ==============================================================================
Ev_FFwd:
    LDA #$01                ; 右键 (FFwd) 掩码
    STA TempBtnMask
    LDA #$01                ; 方向 1 = 前进
    STA ScrollDir
    JMP Fast_Seek_Entry

Ev_Rewind:
    LDA #$02                ; 左键 (Rewind) 掩码
    STA TempBtnMask
    LDA #$FF                ; 方向 $FF = 后退
    STA ScrollDir
    JMP Fast_Seek_Entry

Fast_Seek_Entry:
    LDA #$86
    STA MMC5_PRG_2
    ; 记录刚按下时的曲目号，用于判断松手时是否真的发生了跨歌
    LDA CurrentTrack
    STA TempTrackStart

    ; 1. 刚按下时，先静音执行一次单步跳跃 (模拟短按)
    JSR Apply_Seek_Step

    ; 2. 判定死区：等待约 0.5 秒 (30 帧) 区分短按和长按
    LDA #30
    STA ScrollTimer
@Wait05s:
    JSR Wait_VBlank_And_Read
    LDA JoypadState
    AND TempBtnMask
    BEQ @ExecuteLoad        ; 如果 0.5 秒内松手 (短按)，立刻去真实结算！
    DEC ScrollTimer
    BNE @Wait05s

@FastSeekLoop:
    ; 3. 进入高频长按模式 (设定每 4 帧跳跃一次，丝滑飞转！)
    LDA #4
    STA ScrollTimer
@WaitTick:
    JSR Wait_VBlank_And_Read
    LDA JoypadState
    AND TempBtnMask
    BEQ @ExecuteLoad        ; 一旦玩家松手，带着最终的指针去真实结算！
    DEC ScrollTimer
    BNE @WaitTick

    ; 4. 触发一次静音快进，并死循环
    JSR Apply_Seek_Step
    JMP @FastSeekLoop

@ExecuteLoad:
    ; 5. 终极真实结算：判断是否发生了跨歌
    LDA CurrentTrack
    CMP TempTrackStart
    BEQ @SameTrackLoad      ; 如果曲目没变，省去高昂的文件打开开销

@CrossTrackLoad:
    ; 发生了跨歌！此时才向 ARM 发送一次唯一的真实打开请求
    JSR Update_File_Name
    JSR Open_Dynamic_PCM
    BCS @LoadError          ; 防爆音兜底
    
    ; 必须发一个 AVB 指令让底层 ARM 内部缓冲状态，但因为我们查过表了，直接丢弃返回值
    LDA #CMD_F_AVB
    JSR TX_Command
    JSR N8_Safe_Vacuum      

@SameTrackLoad:
    ; 无论跨没跨歌，把最终推算好的 TargetPtr 同步给 ARM 底层文件系统
    JSR Set_File_Pointer
    JSR Update_Remaining_Chunks
    
    ; 恢复播放状态 (防呆：如果在停止状态下快进，松手后自动播放)
    LDA PlayState
    CMP #$00
    BNE @Resync
    LDA #$01
    STA PlayState           
    JSR Update_Status_UI
@Resync:
    JMP Action_Resync       ; 返回主发声循环！

@LoadError:
    LDA #$01
    STA CurrentTrack
    JMP Load_New_Track

; ---------------------------------------------------------
; 辅助：纯内存假跑单步步进逻辑 (绝不碰 ARM 通信)
; ---------------------------------------------------------
Apply_Seek_Step:
    LDA ScrollDir
    CMP #$01
    BEQ @Do_FFwd
    
@Do_Rewind:
    JSR Sub32_10Sec
    BCC @Rewind_Cross       ; 如果不够减，说明跨歌了
    JMP @Apply_UI
@Rewind_Cross:
    JSR Fake_Rewind_Cross
    JMP @Apply_UI

@Do_FFwd:
    JSR Add32_10Sec
    JSR Cmp32_Target_FileSize
    BCS @FFwd_Cross         ; 如果超出文件大小，说明跨歌了
    JMP @Apply_UI
@FFwd_Cross:
    JSR Fake_FFwd_Cross

@Apply_UI:
    ; 把推算的目标指针同步给当前指针
    LDA TargetPtr_0
    STA CurrentPtr_0
    LDA TargetPtr_1
    STA CurrentPtr_1
    LDA TargetPtr_2
    STA CurrentPtr_2
    LDA TargetPtr_3
    STA CurrentPtr_3
    
    ; 立刻进行 32 位除法算出当前分/秒
    JSR Recalc_Current_Time 
    
    ; 锁定一个 VBlank 确保大面积 UI 更新不撕裂
@WaitVBlank_UI:
    BIT $2002
    BPL @WaitVBlank_UI
    JSR Force_Render_Status_UI
    RTS

; ---------------------------------------------------------
; 假跑快进：利用静态表极速跨越 (完美支持超短音频循环)
; ---------------------------------------------------------
Fake_FFwd_Cross:
    ; 1. 算初始欠款 (超出当前歌曲的部分)
    SEC
    LDA TargetPtr_0
    SBC FileSize_0
    STA DebtPtr_0
    LDA TargetPtr_1
    SBC FileSize_1
    STA DebtPtr_1
    LDA TargetPtr_2
    SBC FileSize_2
    STA DebtPtr_2
    LDA TargetPtr_3
    SBC FileSize_3
    STA DebtPtr_3

@CheckDebtLoop:
    ; 2. 模式分发 (决定下一首是谁)
    LDA PlayMode
    CMP #$00            
    BEQ @Mode_LP
    CMP #$01            
    BEQ @Mode_LR
    CMP #$02            
    BEQ @Mode_SP
    CMP #$03            
    BEQ @Mode_SR
    CMP #$04            
    BEQ @Mode_RD

@Mode_SP:
    JMP @Brake_To_Stop  

@Mode_LP:
    LDA CurrentTrack
    CMP MaxTrack
    BCC @Mode_LR        
    LDA #$01
    STA CurrentTrack    
    JMP @Brake_To_Stop  

@Mode_LR:
    INC CurrentTrack
    LDA MaxTrack
    CMP CurrentTrack
    BCS @FetchSize
    LDA #$01
    STA CurrentTrack
    JMP @FetchSize

@Mode_SR:
    JMP @FetchSize      

@Mode_RD:
    JSR Shuffle_Pick_Next 
    JMP @FetchSize

@Brake_To_Stop:
    ; 刹车！(手撕调用栈)
    PLA
    PLA
    PLA
    PLA
    
	; 强制将播放状态设为“停止/待机”，防止跳转后自动播放
    LDA #$00
    STA PlayState
    
    ; 放弃局部的 Ev_Stop，直接跳转到全局加载流程
    ; 这样会强制刷新 UI 曲目数字、重新加载歌名，并挂载第一首歌的文件
    JMP Load_New_Track

@FetchSize:
    ; 3. 极速查表获取新歌大小
    LDX CurrentTrack
    LDA Table_FileSize_0, X
    STA FileSize_0
    LDA Table_FileSize_1, X
    STA FileSize_1
    LDA Table_FileSize_2, X
    STA FileSize_2
    LDA Table_FileSize_3, X
    STA FileSize_3

    ; 🚀【核心修复】：比对欠款和新歌大小，防击穿！
    JSR Cmp32_Debt_FileSize
    BCC @DebtCleared        ; 如果 欠款 < 新歌大小，安全落地！

    ; 如果 欠款 >= 新歌大小，说明 10 秒跨越了不止一首歌
    JSR Sub32_Debt_FileSize ; 欠款减去新歌大小
    JMP @CheckDebtLoop      ; 继续循环跨下一首，直到欠款扣干净！

@DebtCleared:
    ; 4. 安全落地，更新 UI
    JSR Calc_Total_Time
    JSR Load_Track_Text
    JSR Update_Track_UI

    ; 新目标指针 = 终于扣剩下的合法溢出量
    LDA DebtPtr_0
    STA TargetPtr_0
    LDA DebtPtr_1
    STA TargetPtr_1
    LDA DebtPtr_2
    STA TargetPtr_2
    LDA DebtPtr_3
    STA TargetPtr_3
    RTS


; ---------------------------------------------------------
; 假跑快退：利用静态表极速跨越 (完美支持单曲循环倒扣与防击穿)
; ---------------------------------------------------------
Fake_Rewind_Cross:
    ; 1. 算初始欠款：倒退时，超出的部分 = 10秒步长 - 当前指针
    SEC
    LDA #$92
    SBC CurrentPtr_0
    STA DebtPtr_0
    LDA #$80
    SBC CurrentPtr_1
    STA DebtPtr_1
    LDA #$06
    SBC CurrentPtr_2
    STA DebtPtr_2
    LDA #$00
    SBC CurrentPtr_3
    STA DebtPtr_3

@CheckDebtLoop_RW:
    ; 2. 模式分发
    LDA PlayMode
    CMP #$00            ; [LP 顺序播放]
    BEQ @Mode_LP
    CMP #$01            ; [LR 列表循环]
    BEQ @Mode_LR
    CMP #$02            ; [SP 单曲播放]
    BEQ @Mode_SP
    CMP #$03            ; [SR 单曲循环]
    BEQ @Mode_SR
    CMP #$04            ; [RD 随机播放]
    BEQ @Mode_RD

@Mode_SP:
    JMP @Hit_The_Wall   ; 单曲播放：直接撞墙归零

@Mode_LP:
    LDA CurrentTrack
    CMP #$01
    BEQ @Hit_The_Wall   ; 顺序播放：第一首退到头也撞墙
    JMP @Mode_LR_Fallback

@Mode_LR:
@Mode_LR_Fallback:
    DEC CurrentTrack
    BNE @FetchSize
    LDA MaxTrack
    STA CurrentTrack
    JMP @FetchSize

@Mode_SR:
    JMP @FetchSize      ; 单曲循环：曲目号不减，留在本曲循环倒扣！

@Mode_RD:
    JSR Shuffle_Pick_Next ; 随机：摇一首新歌接着扣
    JMP @FetchSize

@Hit_The_Wall:
    ; 撞墙反馈：强制卡死在 00:00
    LDA #$00
    STA TargetPtr_0
    STA TargetPtr_1
    STA TargetPtr_2
    STA TargetPtr_3
    RTS

@FetchSize:
    ; 3. 极速查表获取 新歌/本曲 的物理大小
    LDX CurrentTrack
    LDA Table_FileSize_0, X
    STA FileSize_0
    LDA Table_FileSize_1, X
    STA FileSize_1
    LDA Table_FileSize_2, X
    STA FileSize_2
    LDA Table_FileSize_3, X
    STA FileSize_3

    ; 🚀【核心修复】：比对欠款与大小，防止 3 秒超短音频倒扣击穿！
    JSR Cmp32_Debt_FileSize
    BCC @DebtCleared_RW     ; 如果 欠款 < 歌曲大小，说明安全落地！

    ; 如果 欠款 >= 歌曲大小，说明这一步快退跨越了不止一整首歌
    JSR Sub32_Debt_FileSize ; 欠款减去歌曲大小
    JMP @CheckDebtLoop_RW   ; 继续循环倒扣！

@DebtCleared_RW:
    ; 4. 安全落地，计算最终倒退位置 (目标指针 = 文件总长 - 扣剩下的欠款)
    SEC
    LDA FileSize_0
    SBC DebtPtr_0
    STA TargetPtr_0
    LDA FileSize_1
    SBC DebtPtr_1
    STA TargetPtr_1
    LDA FileSize_2
    SBC DebtPtr_2
    STA TargetPtr_2
    LDA FileSize_3
    SBC DebtPtr_3
    STA TargetPtr_3

    ; 5. 更新 UI
    JSR Calc_Total_Time
    JSR Load_Track_Text
    JSR Update_Track_UI
    RTS
	
; ==============================================================================
; 调试辅助
; ==============================================================================
Set_Debug_Color:
    RTS 
    
    PHA                 
    LDA #$00
    STA $2001
    LDA $2002           
    LDA #$3F
    STA $2006
    LDA #$00
    STA $2006           
    PLA                 
    STA $2007           
    LDA $2002
    LDA #$00
    STA $2006
    STA $2006
    STA $2005
    STA $2005
    LDA #$0A
    STA $2001
    RTS