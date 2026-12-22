NTSC_Play8A_Top:
    LDX #$00
    MAC_TX_PPU BufferA, $2B, 0, DynMin_T_Top, ADDR_MIN_T_TOP
    BIT $00
    NOP
    MAC_TX_PPU BufferA, $D4, 0, DynMin_U_Top, ADDR_MIN_U_TOP
    BIT $00
    NOP
    MAC_TX_PPU BufferA, CMD_F_FRD, 0, DynSec_T_Top, ADDR_SEC_T_TOP
    BIT $00
    NOP
    MAC_TX_PPU BufferA, $35, 0, DynSec_U_Top, ADDR_SEC_U_TOP
    BIT $00
    NOP
    MAC_TX_PPU BufferA, $00, 0, DynMin_T_Bot, ADDR_MIN_T_BOT
    BIT $00
    NOP
    MAC_TX_PPU BufferA, $02, 0, DynMin_U_Bot, ADDR_MIN_U_BOT
    BIT $00
    NOP
    MAC_TX_PPU BufferA, $00, 0, DynSec_T_Bot, ADDR_SEC_T_BOT
    BIT $00
    NOP
    MAC_TX_PPU BufferA, $00, 0, DynSec_U_Bot, ADDR_SEC_U_BOT
    BIT $00
    NOP
    MAC_TX_VAR BufferA, 0, DynMin_T_Top, CurMin, Table_Time_Tens_Top
    BIT $00
    NOP
    MAC_TX_VAR BufferA, 0, DynMin_U_Top, CurMin, Table_Time_Ones_Top
    BIT $00
    NOP
    MAC_TX_VAR BufferA, 0, DynSec_T_Top, CurSec, Table_Time_Tens_Top
    BIT $00
    NOP
    MAC_TX_VAR BufferA, 0, DynSec_U_Top, CurSec, Table_Time_Ones_Top
    BIT $00
    NOP
    MAC_TX_VAR BufferA, 0, DynMin_T_Bot, CurMin, Table_Time_Tens_Bot
    BIT $00
    NOP
    MAC_TX_VAR BufferA, 0, DynMin_U_Bot, CurMin, Table_Time_Ones_Bot
    BIT $00
    NOP
    MAC_TX_VAR BufferA, 0, DynSec_T_Bot, CurSec, Table_Time_Tens_Bot
    BIT $00
    NOP
    MAC_TX_VAR BufferA, 0, DynSec_U_Bot, CurSec, Table_Time_Ones_Bot
    BIT $00
    NOP
    MAC_ADV_PTR_1 BufferA, 0
    BIT $00
    NOP
    MAC_ADV_PTR_2 BufferA, 0
    BIT $00
    NOP
    MAC_DEC_CHUNKS_1 BufferA, 0
    BIT $00
    NOP
    MAC_DEC_CHUNKS_2 BufferA, 0
    BIT $00
    NOP
    MAC_TICK_TIME BufferA, 0
    BIT $00
    NOP
    MAC_JOY_LATCH BufferA, $01, 0
    BIT $00
    NOP
    MAC_JOY_LATCH BufferA, $00, 0
    BIT $00
    NOP
    MAC_JOY_READ BufferA, 0
    BIT $00
    NOP
    MAC_JOY_READ BufferA, 0
    BIT $00
    NOP
    MAC_JOY_READ BufferA, 0
    BIT $00
    NOP
    MAC_JOY_READ BufferA, 0
    BIT $00
    NOP
    MAC_JOY_READ BufferA, 0
    BIT $00
    NOP
    MAC_JOY_READ BufferA, 0
    BIT $00
    NOP
    MAC_JOY_READ BufferA, 0
    BIT $00
    NOP
    MAC_JOY_READ BufferA, 0
    BIT $00
    NOP
    MAC_JOY_EVAL BufferA, 0
    BIT $00
    NOP
    MAC_JOY_SAVE BufferA, 0
    NOP
    JMP @Sample33_8A_Top
    .align 256
@Sample33_8A_Top:
    LDA BufferA, Y
    NOP
    STA MMC5_PCM_DAC
    LDA JoypadTemp
    AND #$20
    BNE @DoSel33_8A_Top
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample34_8A_Top
@DoSel33_8A_Top:
    LDX PlayMode
    LDA NTSC_Table_NextMode, X
    STA PlayMode
    LDA #$FF
    STA PlayedCount
    LDX #$00
    BIT $00
    NOP
    INY
@Sample34_8A_Top:
    LDA BufferA, Y
    NOP
    STA MMC5_PCM_DAC
    LDA JoypadTemp
    AND #$10
    BNE @DoStart34_8A_Top
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample35_8A_Top
@DoStart34_8A_Top:
    LDA #$02
    STA Bitmode
    STA PlayState
    LDA #TILE_NUM_7_TOP
    STA $5DA9+UI_ROW_OFF
    LDA #TILE_NUM_7_BOT
    STA $5DC9+UI_ROW_OFF
    NOP
    INY
@Sample35_8A_Top:
    LDA BufferA, Y
    NOP
    STA MMC5_PCM_DAC
    LDA SubSec_H
    CMP #$A6
    BCS @DoTick35_8A_Top
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample36_8A_Top
@DoTick35_8A_Top:
    LDA SubSec_L
    SBC #$75
    STA SubSec_L
    LDA SubSec_H
    SBC #$A6
    STA SubSec_H
    INC CurSec
    INY
@Sample36_8A_Top:
    LDA BufferA, Y
    NOP
    STA MMC5_PCM_DAC
    LDA CurSec
    CMP #60
    BCS @DoMin36_8A_Top
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample37_8A_Top
@DoMin36_8A_Top:
    LDA #$00
    STA CurSec
    INC CurMin
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample37_8A_Top
@WaitACK_8A_Top:
    LDA BufferA, Y
    NOP
    STA MMC5_PCM_DAC
    INY
    CPY #254
    BEQ @Exit_ACK_8A_Top
    LDA REG_FIFO_STAT
    BPL @Got_ACK_8A_Top
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @WaitACK_8A_Top
@Exit_ACK_8A_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Tail_254_8A_Top
@Got_ACK_8A_Top:
    LDA REG_FIFO_DATA
    INC RxPhase
    BIT $00
    NOP
    NOP
    JMP @Lo_L0_8A_Top
@Done_Loop_8A_Top:
    LDA BufferA, Y
    NOP
    STA MMC5_PCM_DAC
    INY
    CPY #254
    BEQ @Exit_ACK_8A_Top
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Done_Loop_8A_Top
    .align 256
@Sample37_8A_Top:
    LDA BufferA, Y
    NOP
    STA MMC5_PCM_DAC
    LDA CurrentPtr_1
    AND #$0F
    BNE @S37_Skip_8A_Top
    INC LyricTick_L
    BNE @S37_NoC_8A_Top
    INC LyricTick_H
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample38_8A_Top
@S37_Skip_8A_Top:
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample38_8A_Top
@S37_NoC_8A_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample38_8A_Top
@Sample38_8A_Top:
    LDA BufferA, Y
    NOP
    STA MMC5_PCM_DAC
    LDA LyricState
    BNE @S38_Busy_8A_Top
    LDA LyricTick_L
    CMP NextTick_L
    BNE @S38_NL_8A_Top
    LDA LyricTick_H
    CMP NextTick_H
    BNE @S38_NH_8A_Top
    LDA #$09
    STA LyricState
    NOP
    NOP
    INY
@Sample39_8A_Top:
    LDA BufferA, Y
    NOP
    STA MMC5_PCM_DAC
    LDA LyricState
    BEQ @S39_Idle_8A_Top
    CMP #$09
    BEQ @S39_Com_8A_Top
    LSR A
    BCC @S39_Rd_8A_Top
    INC LyricPtr_L
    BNE @S39_NoC_8A_Top
    INC LyricPtr_H
    NOP
    INY
    JMP @Sample40_8A_Top
@S38_Busy_8A_Top:
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample39_8A_Top
@S38_NL_8A_Top:
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample39_8A_Top
@S38_NH_8A_Top:
    BIT $00
    NOP
    INY
    JMP @Sample39_8A_Top
@S39_Idle_8A_Top:
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample40_8A_Top
@S39_Com_8A_Top:
    LDA NextBank_L
    STA MMC5_LYRIC_LO
    LDA NextBank_H
    STA MMC5_LYRIC_HI
    BIT $00
    INY
    JMP @Sample40_8A_Top
@S39_Rd_8A_Top:
    LDA (LyricPtr_L, X)
    STA LyricFetchByte
    NOP
    NOP
    INY
    JMP @Sample40_8A_Top
@S39_NoC_8A_Top:
    NOP
    NOP
    NOP
    INY
    JMP @Sample40_8A_Top
@Sample40_8A_Top:
    LDA BufferA, Y
    NOP
    STA MMC5_PCM_DAC
    LDA LyricState
    BEQ @S40_Idle_8A_Top
    LSR A
    BCS @S40_Odd_8A_Top
    TAX
    LDA LyricFetchByte
    STA NextLyricBuf-1, X
    LDX #$00
    DEC LyricState
    NOP
    INY
    JMP @WaitACK_8A_Top
@S40_Idle_8A_Top:
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @WaitACK_8A_Top
@S40_Odd_8A_Top:
    DEC LyricState
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @WaitACK_8A_Top
    .align 256
@Lo_L0_8A_Top:
    LDA BufferA, Y
    NOP
    STA MMC5_PCM_DAC
    NOP
    LDA REG_FIFO_STAT
    BMI @Lo_EL0_8A_Top
    LDA REG_FIFO_DATA
    STA BufferB, X
    INX
    LDA REG_FIFO_DATA
    STA BufferB, X
    INX
    INY
@Lo_S0_8A_Top:
    LDA BufferA, Y
    NOP
    STA MMC5_PCM_DAC
    INY
    CPY #250
    BCS @Lo_ToFin0_8A_Top
    LDA REG_FIFO_STAT
    BMI @Lo_ES0_8A_Top
    LDA REG_FIFO_DATA
    STA BufferB, X
    INX
    BIT $00
    NOP
    NOP
    NOP
@Lo_L1_8A_Top:
    LDA BufferA, Y
    NOP
    STA MMC5_PCM_DAC
    NOP
    LDA REG_FIFO_STAT
    BMI @Lo_EL1_8A_Top
    LDA REG_FIFO_DATA
    STA BufferB, X
    INX
    LDA REG_FIFO_DATA
    STA BufferB, X
    INX
    INY
@Lo_S1_8A_Top:
    LDA BufferA, Y
    NOP
    STA MMC5_PCM_DAC
    INY
    CPX #$FA
    BCS @Lo_ToFin1_8A_Top
    LDA REG_FIFO_STAT
    BMI @Lo_ES1_8A_Top
    LDA REG_FIFO_DATA
    STA BufferB, X
    INX
    NOP
    NOP
    NOP
    JMP @Lo_L0_8A_Top
@Lo_EL0_8A_Top:
    INY
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_S0_8A_Top
@Lo_ToFin0_8A_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_Fin_8A_Top
@Lo_ES0_8A_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_L1_8A_Top
@Lo_EL1_8A_Top:
    INY
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_S1_8A_Top
@Lo_ToFin1_8A_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_Fin_8A_Top
@Lo_ES1_8A_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_L0_8A_Top
@Lo_Fin_8A_Top:
    LDA BufferA, Y
    NOP
    STA MMC5_PCM_DAC
    INY
    CPY #254
    BEQ @Lo_FEx_8A_Top
    LDA REG_FIFO_STAT
    BMI @Lo_FEm_8A_Top
    LDA REG_FIFO_DATA
    STA BufferB, X
    INX
    BEQ @Lo_PDone_8A_Top
    NOP
    NOP
    JMP @Lo_Fin_8A_Top
@Lo_PDone_8A_Top:
    INC RxPhase
    JMP @Hi_L0_8A_Top
@Lo_FEx_8A_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Tail_254_8A_Top
@Lo_FEm_8A_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_Fin_8A_Top
    .align 256
@Hi_L0_8A_Top:
    LDA BufferA, Y
    NOP
    STA MMC5_PCM_DAC
    NOP
    LDA REG_FIFO_STAT
    BMI @Hi_EL0_8A_Top
    LDA REG_FIFO_DATA
    STA BufferB+$100, X
    INX
    LDA REG_FIFO_DATA
    STA BufferB+$100, X
    INX
    INY
@Hi_S0_8A_Top:
    LDA BufferA, Y
    NOP
    STA MMC5_PCM_DAC
    INY
    CPY #250
    BCS @Hi_ToFin0_8A_Top
    LDA REG_FIFO_STAT
    BMI @Hi_ES0_8A_Top
    LDA REG_FIFO_DATA
    STA BufferB+$100, X
    INX
    BIT $00
    NOP
    NOP
    NOP
@Hi_L1_8A_Top:
    LDA BufferA, Y
    NOP
    STA MMC5_PCM_DAC
    NOP
    LDA REG_FIFO_STAT
    BMI @Hi_EL1_8A_Top
    LDA REG_FIFO_DATA
    STA BufferB+$100, X
    INX
    LDA REG_FIFO_DATA
    STA BufferB+$100, X
    INX
    INY
@Hi_S1_8A_Top:
    LDA BufferA, Y
    NOP
    STA MMC5_PCM_DAC
    INY
    CPX #$FA
    BCS @Hi_ToFin1_8A_Top
    LDA REG_FIFO_STAT
    BMI @Hi_ES1_8A_Top
    LDA REG_FIFO_DATA
    STA BufferB+$100, X
    INX
    NOP
    NOP
    NOP
    JMP @Hi_L0_8A_Top
@Hi_EL0_8A_Top:
    INY
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_S0_8A_Top
@Hi_ToFin0_8A_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_Fin_8A_Top
@Hi_ES0_8A_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_L1_8A_Top
@Hi_EL1_8A_Top:
    INY
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_S1_8A_Top
@Hi_ToFin1_8A_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_Fin_8A_Top
@Hi_ES1_8A_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_L0_8A_Top
@Hi_Fin_8A_Top:
    LDA BufferA, Y
    NOP
    STA MMC5_PCM_DAC
    INY
    CPY #254
    BEQ @Hi_FEx_8A_Top
    LDA REG_FIFO_STAT
    BMI @Hi_FEm_8A_Top
    LDA REG_FIFO_DATA
    STA BufferB+$100, X
    INX
    BEQ @Hi_PDone_8A_Top
    NOP
    NOP
    JMP @Hi_Fin_8A_Top
@Hi_PDone_8A_Top:
    INC RxPhase
    JMP @Done_Loop_8A_Top
@Hi_FEx_8A_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Tail_254_8A_Top
@Hi_FEm_8A_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_Fin_8A_Top
@Tail_254_8A_Top:
    LDA BufferA, Y
    NOP
    STA MMC5_PCM_DAC
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
@Tail_255_8A_Top:
    LDA BufferA, Y
    NOP
    STA MMC5_PCM_DAC
    STX RxIdx
    INY
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP NTSC_Play8A_Bot

NTSC_Play8A_Bot:
    LDX #$00
    MAC_PPU_ONLY BufferA+$100, 0, DynMin_T_Top, ADDR_MIN_T_TOP
    BIT $00
    NOP
    MAC_PPU_ONLY BufferA+$100, 0, DynMin_U_Top, ADDR_MIN_U_TOP
    BIT $00
    NOP
    MAC_PPU_ONLY BufferA+$100, 0, DynSec_T_Top, ADDR_SEC_T_TOP
    BIT $00
    NOP
    MAC_PPU_ONLY BufferA+$100, 0, DynSec_U_Top, ADDR_SEC_U_TOP
    BIT $00
    NOP
    MAC_PPU_ONLY BufferA+$100, 0, DynMin_T_Bot, ADDR_MIN_T_BOT
    BIT $00
    NOP
    MAC_PPU_ONLY BufferA+$100, 0, DynMin_U_Bot, ADDR_MIN_U_BOT
    BIT $00
    NOP
    MAC_PPU_ONLY BufferA+$100, 0, DynSec_T_Bot, ADDR_SEC_T_BOT
    BIT $00
    NOP
    MAC_PPU_ONLY BufferA+$100, 0, DynSec_U_Bot, ADDR_SEC_U_BOT
    BIT $00
    NOP
    LDA BufferA+$100, Y
    NOP
    STA MMC5_PCM_DAC
    LDX PlayMode
    LDA NTSC_Mode_Top_0, X
    STA $5E29+UI_ROW_OFF
    LDA NTSC_Mode_Bot_0, X
    STA $5E49+UI_ROW_OFF
    LDX #$00
    NOP
    NOP
    INY
    BIT $00
    NOP
    LDA BufferA+$100, Y
    NOP
    STA MMC5_PCM_DAC
    LDX PlayMode
    LDA NTSC_Mode_Top_1, X
    STA $5E2A+UI_ROW_OFF
    LDA NTSC_Mode_Bot_1, X
    STA $5E4A+UI_ROW_OFF
    LDX #$00
    NOP
    NOP
    INY
    BIT $00
    NOP
    LDA BufferA+$100, Y
    NOP
    STA MMC5_PCM_DAC
    LDX PlayMode
    LDA NTSC_Mode_Top_2, X
    STA $5E2B+UI_ROW_OFF
    LDA NTSC_Mode_Bot_2, X
    STA $5E4B+UI_ROW_OFF
    LDX #$00
    NOP
    NOP
    INY
    BIT $00
    NOP
    LDA BufferA+$100, Y
    NOP
    STA MMC5_PCM_DAC
    LDX PlayMode
    LDA NTSC_Mode_Top_3, X
    STA $5E2C+UI_ROW_OFF
    LDA NTSC_Mode_Bot_3, X
    STA $5E4C+UI_ROW_OFF
    LDX #$00
    NOP
    NOP
    INY
    BIT $00
    NOP
    LDA BufferA+$100, Y
    NOP
    STA MMC5_PCM_DAC
    LDX PlayMode
    LDA NTSC_Mode_Top_4, X
    STA $5E2D+UI_ROW_OFF
    LDA NTSC_Mode_Bot_4, X
    STA $5E4D+UI_ROW_OFF
    LDX #$00
    NOP
    NOP
    INY
    BIT $00
    NOP
    LDA BufferA+$100, Y
    NOP
    STA MMC5_PCM_DAC
    LDX PlayMode
    LDA NTSC_Mode_Top_5, X
    STA $5E2E+UI_ROW_OFF
    LDA NTSC_Mode_Bot_5, X
    STA $5E4E+UI_ROW_OFF
    LDX #$00
    NOP
    NOP
    INY
    BIT $00
    NOP
    LDA BufferA+$100, Y
    NOP
    STA MMC5_PCM_DAC
    LDX PlayMode
    LDA NTSC_Mode_Top_6, X
    STA $5E2F+UI_ROW_OFF
    LDA NTSC_Mode_Bot_6, X
    STA $5E4F+UI_ROW_OFF
    LDX #$00
    NOP
    NOP
    INY
    BIT $00
    NOP
    LDA BufferA+$100, Y
    NOP
    STA MMC5_PCM_DAC
    LDX PlayMode
    LDA NTSC_Mode_Top_7, X
    STA $5E30+UI_ROW_OFF
    LDA NTSC_Mode_Bot_7, X
    STA $5E50+UI_ROW_OFF
    LDX #$00
    NOP
    NOP
    INY
    BIT $00
    NOP
    MAC_ADV_PTR_1 BufferA+$100, 0
    BIT $00
    NOP
    MAC_ADV_PTR_2 BufferA+$100, 0
    BIT $00
    NOP
    MAC_DEC_CHUNKS_1 BufferA+$100, 0
    BIT $00
    NOP
    MAC_DEC_CHUNKS_2 BufferA+$100, 0
    BIT $00
    NOP
    MAC_TICK_TIME BufferA+$100, 0
    NOP
    JMP @Sample35_8A_Bot
    .align 256
@Sample35_8A_Bot:
    LDA BufferA+$100, Y
    NOP
    STA MMC5_PCM_DAC
    LDA SubSec_H
    CMP #$A6
    BCS @DoTick35_8A_Bot
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample36_8A_Bot
@DoTick35_8A_Bot:
    LDA SubSec_L
    SBC #$75
    STA SubSec_L
    LDA SubSec_H
    SBC #$A6
    STA SubSec_H
    INC CurSec
    INY
@Sample36_8A_Bot:
    LDA BufferA+$100, Y
    NOP
    STA MMC5_PCM_DAC
    LDA CurSec
    CMP #60
    BCS @DoMin36_8A_Bot
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample37_8A_Bot
@DoMin36_8A_Bot:
    LDA #$00
    STA CurSec
    INC CurMin
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample37_8A_Bot
@Bot_Dispatch_8A_Bot:
    LDA BufferA+$100, Y
    NOP
    STA MMC5_PCM_DAC
    INY
    LDX RxIdx
    LDA RxPhase
    BEQ @Disp_0_8A_Bot
    CMP #$01
    BEQ @Disp_1_8A_Bot
    CMP #$02
    BEQ @Disp_2_8A_Bot
    BIT $00
    NOP
    NOP
    NOP
    NOP
    JMP @Done_Loop_8A_Bot
@Disp_0_8A_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @WaitACK_8A_Bot
@Disp_1_8A_Bot:
    CPX #$FA
    BCS @Disp_1F_8A_Bot
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_L0_8A_Bot
@Disp_1F_8A_Bot:
    BIT $00
    NOP
    NOP
    NOP
    JMP @Lo_Fin_8A_Bot
@Disp_2_8A_Bot:
    CPX #$FA
    BCS @Disp_2F_8A_Bot
    NOP
    NOP
    NOP
    JMP @Hi_L0_8A_Bot
@Disp_2F_8A_Bot:
    BIT $00
    NOP
    JMP @Hi_Fin_8A_Bot
@WaitACK_8A_Bot:
    LDA BufferA+$100, Y
    NOP
    STA MMC5_PCM_DAC
    INY
    CPY #254
    BEQ @Exit_ACK_8A_Bot
    LDA REG_FIFO_STAT
    BPL @Got_ACK_8A_Bot
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @WaitACK_8A_Bot
@Exit_ACK_8A_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Tail_254_8A_Bot
@Got_ACK_8A_Bot:
    LDA REG_FIFO_DATA
    INC RxPhase
    BIT $00
    NOP
    NOP
    JMP @Lo_L0_8A_Bot
@Done_Loop_8A_Bot:
    LDA BufferA+$100, Y
    NOP
    STA MMC5_PCM_DAC
    INY
    CPY #254
    BEQ @Exit_ACK_8A_Bot
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Done_Loop_8A_Bot
    .align 256
@Sample37_8A_Bot:
    LDA BufferA+$100, Y
    NOP
    STA MMC5_PCM_DAC
    LDA CurrentPtr_1
    AND #$0F
    BNE @S37_Skip_8A_Bot
    INC LyricTick_L
    BNE @S37_NoC_8A_Bot
    INC LyricTick_H
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample38_8A_Bot
@S37_Skip_8A_Bot:
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample38_8A_Bot
@S37_NoC_8A_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample38_8A_Bot
@Sample38_8A_Bot:
    LDA BufferA+$100, Y
    NOP
    STA MMC5_PCM_DAC
    LDA LyricState
    BNE @S38_Busy_8A_Bot
    LDA LyricTick_L
    CMP NextTick_L
    BNE @S38_NL_8A_Bot
    LDA LyricTick_H
    CMP NextTick_H
    BNE @S38_NH_8A_Bot
    LDA #$09
    STA LyricState
    NOP
    NOP
    INY
@Sample39_8A_Bot:
    LDA BufferA+$100, Y
    NOP
    STA MMC5_PCM_DAC
    LDA LyricState
    BEQ @S39_Idle_8A_Bot
    CMP #$09
    BEQ @S39_Com_8A_Bot
    LSR A
    BCC @S39_Rd_8A_Bot
    INC LyricPtr_L
    BNE @S39_NoC_8A_Bot
    INC LyricPtr_H
    NOP
    INY
    JMP @Sample40_8A_Bot
@S38_Busy_8A_Bot:
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample39_8A_Bot
@S38_NL_8A_Bot:
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample39_8A_Bot
@S38_NH_8A_Bot:
    BIT $00
    NOP
    INY
    JMP @Sample39_8A_Bot
@S39_Idle_8A_Bot:
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample40_8A_Bot
@S39_Com_8A_Bot:
    LDA NextBank_L
    STA MMC5_LYRIC_LO
    LDA NextBank_H
    STA MMC5_LYRIC_HI
    BIT $00
    INY
    JMP @Sample40_8A_Bot
@S39_Rd_8A_Bot:
    LDA (LyricPtr_L, X)
    STA LyricFetchByte
    NOP
    NOP
    INY
    JMP @Sample40_8A_Bot
@S39_NoC_8A_Bot:
    NOP
    NOP
    NOP
    INY
    JMP @Sample40_8A_Bot
@Sample40_8A_Bot:
    LDA BufferA+$100, Y
    NOP
    STA MMC5_PCM_DAC
    LDA LyricState
    BEQ @S40_Idle_8A_Bot
    LSR A
    BCS @S40_Odd_8A_Bot
    TAX
    LDA LyricFetchByte
    STA NextLyricBuf-1, X
    LDX #$00
    DEC LyricState
    NOP
    INY
    JMP @Bot_Dispatch_8A_Bot
@S40_Idle_8A_Bot:
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Bot_Dispatch_8A_Bot
@S40_Odd_8A_Bot:
    DEC LyricState
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Bot_Dispatch_8A_Bot
    .align 256
@Lo_L0_8A_Bot:
    LDA BufferA+$100, Y
    NOP
    STA MMC5_PCM_DAC
    NOP
    LDA REG_FIFO_STAT
    BMI @Lo_EL0_8A_Bot
    LDA REG_FIFO_DATA
    STA BufferB, X
    INX
    LDA REG_FIFO_DATA
    STA BufferB, X
    INX
    INY
@Lo_S0_8A_Bot:
    LDA BufferA+$100, Y
    NOP
    STA MMC5_PCM_DAC
    INY
    CPY #250
    BCS @Lo_ToFin0_8A_Bot
    LDA REG_FIFO_STAT
    BMI @Lo_ES0_8A_Bot
    LDA REG_FIFO_DATA
    STA BufferB, X
    INX
    BIT $00
    NOP
    NOP
    NOP
@Lo_L1_8A_Bot:
    LDA BufferA+$100, Y
    NOP
    STA MMC5_PCM_DAC
    NOP
    LDA REG_FIFO_STAT
    BMI @Lo_EL1_8A_Bot
    LDA REG_FIFO_DATA
    STA BufferB, X
    INX
    LDA REG_FIFO_DATA
    STA BufferB, X
    INX
    INY
@Lo_S1_8A_Bot:
    LDA BufferA+$100, Y
    NOP
    STA MMC5_PCM_DAC
    INY
    CPX #$FA
    BCS @Lo_ToFin1_8A_Bot
    LDA REG_FIFO_STAT
    BMI @Lo_ES1_8A_Bot
    LDA REG_FIFO_DATA
    STA BufferB, X
    INX
    NOP
    NOP
    NOP
    JMP @Lo_L0_8A_Bot
@Lo_EL0_8A_Bot:
    INY
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_S0_8A_Bot
@Lo_ToFin0_8A_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_Fin_8A_Bot
@Lo_ES0_8A_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_L1_8A_Bot
@Lo_EL1_8A_Bot:
    INY
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_S1_8A_Bot
@Lo_ToFin1_8A_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_Fin_8A_Bot
@Lo_ES1_8A_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_L0_8A_Bot
@Lo_Fin_8A_Bot:
    LDA BufferA+$100, Y
    NOP
    STA MMC5_PCM_DAC
    INY
    CPY #254
    BEQ @Lo_FEx_8A_Bot
    LDA REG_FIFO_STAT
    BMI @Lo_FEm_8A_Bot
    LDA REG_FIFO_DATA
    STA BufferB, X
    INX
    BEQ @Lo_PDone_8A_Bot
    NOP
    NOP
    JMP @Lo_Fin_8A_Bot
@Lo_PDone_8A_Bot:
    INC RxPhase
    JMP @Hi_L0_8A_Bot
@Lo_FEx_8A_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Tail_254_8A_Bot
@Lo_FEm_8A_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_Fin_8A_Bot
    .align 256
@Hi_L0_8A_Bot:
    LDA BufferA+$100, Y
    NOP
    STA MMC5_PCM_DAC
    NOP
    LDA REG_FIFO_STAT
    BMI @Hi_EL0_8A_Bot
    LDA REG_FIFO_DATA
    STA BufferB+$100, X
    INX
    LDA REG_FIFO_DATA
    STA BufferB+$100, X
    INX
    INY
@Hi_S0_8A_Bot:
    LDA BufferA+$100, Y
    NOP
    STA MMC5_PCM_DAC
    INY
    CPY #250
    BCS @Hi_ToFin0_8A_Bot
    LDA REG_FIFO_STAT
    BMI @Hi_ES0_8A_Bot
    LDA REG_FIFO_DATA
    STA BufferB+$100, X
    INX
    BIT $00
    NOP
    NOP
    NOP
@Hi_L1_8A_Bot:
    LDA BufferA+$100, Y
    NOP
    STA MMC5_PCM_DAC
    NOP
    LDA REG_FIFO_STAT
    BMI @Hi_EL1_8A_Bot
    LDA REG_FIFO_DATA
    STA BufferB+$100, X
    INX
    LDA REG_FIFO_DATA
    STA BufferB+$100, X
    INX
    INY
@Hi_S1_8A_Bot:
    LDA BufferA+$100, Y
    NOP
    STA MMC5_PCM_DAC
    INY
    CPX #$FA
    BCS @Hi_ToFin1_8A_Bot
    LDA REG_FIFO_STAT
    BMI @Hi_ES1_8A_Bot
    LDA REG_FIFO_DATA
    STA BufferB+$100, X
    INX
    NOP
    NOP
    NOP
    JMP @Hi_L0_8A_Bot
@Hi_EL0_8A_Bot:
    INY
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_S0_8A_Bot
@Hi_ToFin0_8A_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_Fin_8A_Bot
@Hi_ES0_8A_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_L1_8A_Bot
@Hi_EL1_8A_Bot:
    INY
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_S1_8A_Bot
@Hi_ToFin1_8A_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_Fin_8A_Bot
@Hi_ES1_8A_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_L0_8A_Bot
@Hi_Fin_8A_Bot:
    LDA BufferA+$100, Y
    NOP
    STA MMC5_PCM_DAC
    INY
    CPY #254
    BEQ @Hi_FEx_8A_Bot
    LDA REG_FIFO_STAT
    BMI @Hi_FEm_8A_Bot
    LDA REG_FIFO_DATA
    STA BufferB+$100, X
    INX
    BEQ @Hi_PDone_8A_Bot
    NOP
    NOP
    JMP @Hi_Fin_8A_Bot
@Hi_PDone_8A_Bot:
    INC RxPhase
    JMP @Done_Loop_8A_Bot
@Hi_FEx_8A_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Tail_254_8A_Bot
@Hi_FEm_8A_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_Fin_8A_Bot
@Tail_254_8A_Bot:
    LDA BufferA+$100, Y
    NOP
    STA MMC5_PCM_DAC
    LDA Track_Chunks_L
    ORA Track_Chunks_H
    ORA Track_Chunks_E
    BNE @NoEOF_8A_Bot
    JMP Go_Next_Track
@NoEOF_8A_Bot:
    LDA JoypadTemp
    AND #$CF
    BNE NTSC_Handle_Btns8A_Bot
    BIT $00
    NOP
    NOP
    NOP
    NOP
    INY
@Tail_255_8A_Bot:
    LDA BufferA+$100, Y
    NOP
    STA MMC5_PCM_DAC
    LDA RxPhase
    CMP #$03
    BNE @WaitFIFO_8A_Bot
@FIFO_OK_8A_Bot:
    LDA #$00
    STA RxPhase
    INY
    LDA Bitmode
    CMP #$02
    BEQ @SwitchBit_8A_Bot
    NOP
    NOP
    NOP
    JMP NTSC_Play8B_Top
@SwitchBit_8A_Bot:
    LDA #$80
    STA MMC5_PCM_DAC
    JMP NTSC_Play7B_Top
@WaitFIFO_8A_Bot:
    LDA RxPhase
    BNE @WF_Check1_8A_Bot
@WF_Ack_8A_Bot:
    INC Entropy
    LDA REG_FIFO_STAT
    BMI @WF_Ack_8A_Bot
    LDA REG_FIFO_DATA
    INC RxPhase
    LDX #$00
@WF_Check1_8A_Bot:
    LDA RxPhase
    CMP #$01
    BNE @WF_Check2_8A_Bot
@WF_Lo_8A_Bot:
    INC Entropy
    LDA REG_FIFO_STAT
    BMI @WF_Lo_8A_Bot
    LDA REG_FIFO_DATA
    STA BufferB, X
    INX
    BNE @WF_Lo_8A_Bot
    INC RxPhase
@WF_Check2_8A_Bot:
    LDA RxPhase
    CMP #$02
    BNE @WF_Done_8A_Bot
@WF_Hi_8A_Bot:
    INC Entropy
    LDA REG_FIFO_STAT
    BMI @WF_Hi_8A_Bot
    LDA REG_FIFO_DATA
    STA BufferB+$100, X
    INX
    BNE @WF_Hi_8A_Bot
    INC RxPhase
@WF_Done_8A_Bot:
    JMP @FIFO_OK_8A_Bot
NTSC_Handle_Btns8A_Bot:
    JMP NTSC_Check_Btns_Shared

NTSC_Play8B_Top:
    LDX #$00
    MAC_TX_PPU BufferB, $2B, 0, DynMin_T_Top, ADDR_MIN_T_TOP
    BIT $00
    NOP
    MAC_TX_PPU BufferB, $D4, 0, DynMin_U_Top, ADDR_MIN_U_TOP
    BIT $00
    NOP
    MAC_TX_PPU BufferB, CMD_F_FRD, 0, DynSec_T_Top, ADDR_SEC_T_TOP
    BIT $00
    NOP
    MAC_TX_PPU BufferB, $35, 0, DynSec_U_Top, ADDR_SEC_U_TOP
    BIT $00
    NOP
    MAC_TX_PPU BufferB, $00, 0, DynMin_T_Bot, ADDR_MIN_T_BOT
    BIT $00
    NOP
    MAC_TX_PPU BufferB, $02, 0, DynMin_U_Bot, ADDR_MIN_U_BOT
    BIT $00
    NOP
    MAC_TX_PPU BufferB, $00, 0, DynSec_T_Bot, ADDR_SEC_T_BOT
    BIT $00
    NOP
    MAC_TX_PPU BufferB, $00, 0, DynSec_U_Bot, ADDR_SEC_U_BOT
    BIT $00
    NOP
    MAC_TX_VAR BufferB, 0, DynMin_T_Top, CurMin, Table_Time_Tens_Top
    BIT $00
    NOP
    MAC_TX_VAR BufferB, 0, DynMin_U_Top, CurMin, Table_Time_Ones_Top
    BIT $00
    NOP
    MAC_TX_VAR BufferB, 0, DynSec_T_Top, CurSec, Table_Time_Tens_Top
    BIT $00
    NOP
    MAC_TX_VAR BufferB, 0, DynSec_U_Top, CurSec, Table_Time_Ones_Top
    BIT $00
    NOP
    MAC_TX_VAR BufferB, 0, DynMin_T_Bot, CurMin, Table_Time_Tens_Bot
    BIT $00
    NOP
    MAC_TX_VAR BufferB, 0, DynMin_U_Bot, CurMin, Table_Time_Ones_Bot
    BIT $00
    NOP
    MAC_TX_VAR BufferB, 0, DynSec_T_Bot, CurSec, Table_Time_Tens_Bot
    BIT $00
    NOP
    MAC_TX_VAR BufferB, 0, DynSec_U_Bot, CurSec, Table_Time_Ones_Bot
    BIT $00
    NOP
    MAC_ADV_PTR_1 BufferB, 0
    BIT $00
    NOP
    MAC_ADV_PTR_2 BufferB, 0
    BIT $00
    NOP
    MAC_DEC_CHUNKS_1 BufferB, 0
    BIT $00
    NOP
    MAC_DEC_CHUNKS_2 BufferB, 0
    BIT $00
    NOP
    MAC_TICK_TIME BufferB, 0
    BIT $00
    NOP
    MAC_JOY_LATCH BufferB, $01, 0
    BIT $00
    NOP
    MAC_JOY_LATCH BufferB, $00, 0
    BIT $00
    NOP
    MAC_JOY_READ BufferB, 0
    BIT $00
    NOP
    MAC_JOY_READ BufferB, 0
    BIT $00
    NOP
    MAC_JOY_READ BufferB, 0
    BIT $00
    NOP
    MAC_JOY_READ BufferB, 0
    BIT $00
    NOP
    MAC_JOY_READ BufferB, 0
    BIT $00
    NOP
    MAC_JOY_READ BufferB, 0
    BIT $00
    NOP
    MAC_JOY_READ BufferB, 0
    BIT $00
    NOP
    MAC_JOY_READ BufferB, 0
    BIT $00
    NOP
    MAC_JOY_EVAL BufferB, 0
    BIT $00
    NOP
    MAC_JOY_SAVE BufferB, 0
    NOP
    JMP @Sample33_8B_Top
    .align 256
@Sample33_8B_Top:
    LDA BufferB, Y
    NOP
    STA MMC5_PCM_DAC
    LDA JoypadTemp
    AND #$20
    BNE @DoSel33_8B_Top
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample34_8B_Top
@DoSel33_8B_Top:
    LDX PlayMode
    LDA NTSC_Table_NextMode, X
    STA PlayMode
    LDA #$FF
    STA PlayedCount
    LDX #$00
    BIT $00
    NOP
    INY
@Sample34_8B_Top:
    LDA BufferB, Y
    NOP
    STA MMC5_PCM_DAC
    LDA JoypadTemp
    AND #$10
    BNE @DoStart34_8B_Top
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample35_8B_Top
@DoStart34_8B_Top:
    LDA #$02
    STA Bitmode
    STA PlayState
    LDA #TILE_NUM_7_TOP
    STA $5DA9+UI_ROW_OFF
    LDA #TILE_NUM_7_BOT
    STA $5DC9+UI_ROW_OFF
    NOP
    INY
@Sample35_8B_Top:
    LDA BufferB, Y
    NOP
    STA MMC5_PCM_DAC
    LDA SubSec_H
    CMP #$A6
    BCS @DoTick35_8B_Top
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample36_8B_Top
@DoTick35_8B_Top:
    LDA SubSec_L
    SBC #$75
    STA SubSec_L
    LDA SubSec_H
    SBC #$A6
    STA SubSec_H
    INC CurSec
    INY
@Sample36_8B_Top:
    LDA BufferB, Y
    NOP
    STA MMC5_PCM_DAC
    LDA CurSec
    CMP #60
    BCS @DoMin36_8B_Top
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample37_8B_Top
@DoMin36_8B_Top:
    LDA #$00
    STA CurSec
    INC CurMin
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample37_8B_Top
@WaitACK_8B_Top:
    LDA BufferB, Y
    NOP
    STA MMC5_PCM_DAC
    INY
    CPY #254
    BEQ @Exit_ACK_8B_Top
    LDA REG_FIFO_STAT
    BPL @Got_ACK_8B_Top
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @WaitACK_8B_Top
@Exit_ACK_8B_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Tail_254_8B_Top
@Got_ACK_8B_Top:
    LDA REG_FIFO_DATA
    INC RxPhase
    BIT $00
    NOP
    NOP
    JMP @Lo_L0_8B_Top
@Done_Loop_8B_Top:
    LDA BufferB, Y
    NOP
    STA MMC5_PCM_DAC
    INY
    CPY #254
    BEQ @Exit_ACK_8B_Top
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Done_Loop_8B_Top
    .align 256
@Sample37_8B_Top:
    LDA BufferB, Y
    NOP
    STA MMC5_PCM_DAC
    LDA CurrentPtr_1
    AND #$0F
    BNE @S37_Skip_8B_Top
    INC LyricTick_L
    BNE @S37_NoC_8B_Top
    INC LyricTick_H
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample38_8B_Top
@S37_Skip_8B_Top:
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample38_8B_Top
@S37_NoC_8B_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample38_8B_Top
@Sample38_8B_Top:
    LDA BufferB, Y
    NOP
    STA MMC5_PCM_DAC
    LDA LyricState
    BNE @S38_Busy_8B_Top
    LDA LyricTick_L
    CMP NextTick_L
    BNE @S38_NL_8B_Top
    LDA LyricTick_H
    CMP NextTick_H
    BNE @S38_NH_8B_Top
    LDA #$09
    STA LyricState
    NOP
    NOP
    INY
@Sample39_8B_Top:
    LDA BufferB, Y
    NOP
    STA MMC5_PCM_DAC
    LDA LyricState
    BEQ @S39_Idle_8B_Top
    CMP #$09
    BEQ @S39_Com_8B_Top
    LSR A
    BCC @S39_Rd_8B_Top
    INC LyricPtr_L
    BNE @S39_NoC_8B_Top
    INC LyricPtr_H
    NOP
    INY
    JMP @Sample40_8B_Top
@S38_Busy_8B_Top:
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample39_8B_Top
@S38_NL_8B_Top:
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample39_8B_Top
@S38_NH_8B_Top:
    BIT $00
    NOP
    INY
    JMP @Sample39_8B_Top
@S39_Idle_8B_Top:
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample40_8B_Top
@S39_Com_8B_Top:
    LDA NextBank_L
    STA MMC5_LYRIC_LO
    LDA NextBank_H
    STA MMC5_LYRIC_HI
    BIT $00
    INY
    JMP @Sample40_8B_Top
@S39_Rd_8B_Top:
    LDA (LyricPtr_L, X)
    STA LyricFetchByte
    NOP
    NOP
    INY
    JMP @Sample40_8B_Top
@S39_NoC_8B_Top:
    NOP
    NOP
    NOP
    INY
    JMP @Sample40_8B_Top
@Sample40_8B_Top:
    LDA BufferB, Y
    NOP
    STA MMC5_PCM_DAC
    LDA LyricState
    BEQ @S40_Idle_8B_Top
    LSR A
    BCS @S40_Odd_8B_Top
    TAX
    LDA LyricFetchByte
    STA NextLyricBuf-1, X
    LDX #$00
    DEC LyricState
    NOP
    INY
    JMP @WaitACK_8B_Top
@S40_Idle_8B_Top:
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @WaitACK_8B_Top
@S40_Odd_8B_Top:
    DEC LyricState
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @WaitACK_8B_Top
    .align 256
@Lo_L0_8B_Top:
    LDA BufferB, Y
    NOP
    STA MMC5_PCM_DAC
    NOP
    LDA REG_FIFO_STAT
    BMI @Lo_EL0_8B_Top
    LDA REG_FIFO_DATA
    STA BufferA, X
    INX
    LDA REG_FIFO_DATA
    STA BufferA, X
    INX
    INY
@Lo_S0_8B_Top:
    LDA BufferB, Y
    NOP
    STA MMC5_PCM_DAC
    INY
    CPY #250
    BCS @Lo_ToFin0_8B_Top
    LDA REG_FIFO_STAT
    BMI @Lo_ES0_8B_Top
    LDA REG_FIFO_DATA
    STA BufferA, X
    INX
    BIT $00
    NOP
    NOP
    NOP
@Lo_L1_8B_Top:
    LDA BufferB, Y
    NOP
    STA MMC5_PCM_DAC
    NOP
    LDA REG_FIFO_STAT
    BMI @Lo_EL1_8B_Top
    LDA REG_FIFO_DATA
    STA BufferA, X
    INX
    LDA REG_FIFO_DATA
    STA BufferA, X
    INX
    INY
@Lo_S1_8B_Top:
    LDA BufferB, Y
    NOP
    STA MMC5_PCM_DAC
    INY
    CPX #$FA
    BCS @Lo_ToFin1_8B_Top
    LDA REG_FIFO_STAT
    BMI @Lo_ES1_8B_Top
    LDA REG_FIFO_DATA
    STA BufferA, X
    INX
    NOP
    NOP
    NOP
    JMP @Lo_L0_8B_Top
@Lo_EL0_8B_Top:
    INY
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_S0_8B_Top
@Lo_ToFin0_8B_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_Fin_8B_Top
@Lo_ES0_8B_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_L1_8B_Top
@Lo_EL1_8B_Top:
    INY
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_S1_8B_Top
@Lo_ToFin1_8B_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_Fin_8B_Top
@Lo_ES1_8B_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_L0_8B_Top
@Lo_Fin_8B_Top:
    LDA BufferB, Y
    NOP
    STA MMC5_PCM_DAC
    INY
    CPY #254
    BEQ @Lo_FEx_8B_Top
    LDA REG_FIFO_STAT
    BMI @Lo_FEm_8B_Top
    LDA REG_FIFO_DATA
    STA BufferA, X
    INX
    BEQ @Lo_PDone_8B_Top
    NOP
    NOP
    JMP @Lo_Fin_8B_Top
@Lo_PDone_8B_Top:
    INC RxPhase
    JMP @Hi_L0_8B_Top
@Lo_FEx_8B_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Tail_254_8B_Top
@Lo_FEm_8B_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_Fin_8B_Top
    .align 256
@Hi_L0_8B_Top:
    LDA BufferB, Y
    NOP
    STA MMC5_PCM_DAC
    NOP
    LDA REG_FIFO_STAT
    BMI @Hi_EL0_8B_Top
    LDA REG_FIFO_DATA
    STA BufferA+$100, X
    INX
    LDA REG_FIFO_DATA
    STA BufferA+$100, X
    INX
    INY
@Hi_S0_8B_Top:
    LDA BufferB, Y
    NOP
    STA MMC5_PCM_DAC
    INY
    CPY #250
    BCS @Hi_ToFin0_8B_Top
    LDA REG_FIFO_STAT
    BMI @Hi_ES0_8B_Top
    LDA REG_FIFO_DATA
    STA BufferA+$100, X
    INX
    BIT $00
    NOP
    NOP
    NOP
@Hi_L1_8B_Top:
    LDA BufferB, Y
    NOP
    STA MMC5_PCM_DAC
    NOP
    LDA REG_FIFO_STAT
    BMI @Hi_EL1_8B_Top
    LDA REG_FIFO_DATA
    STA BufferA+$100, X
    INX
    LDA REG_FIFO_DATA
    STA BufferA+$100, X
    INX
    INY
@Hi_S1_8B_Top:
    LDA BufferB, Y
    NOP
    STA MMC5_PCM_DAC
    INY
    CPX #$FA
    BCS @Hi_ToFin1_8B_Top
    LDA REG_FIFO_STAT
    BMI @Hi_ES1_8B_Top
    LDA REG_FIFO_DATA
    STA BufferA+$100, X
    INX
    NOP
    NOP
    NOP
    JMP @Hi_L0_8B_Top
@Hi_EL0_8B_Top:
    INY
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_S0_8B_Top
@Hi_ToFin0_8B_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_Fin_8B_Top
@Hi_ES0_8B_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_L1_8B_Top
@Hi_EL1_8B_Top:
    INY
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_S1_8B_Top
@Hi_ToFin1_8B_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_Fin_8B_Top
@Hi_ES1_8B_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_L0_8B_Top
@Hi_Fin_8B_Top:
    LDA BufferB, Y
    NOP
    STA MMC5_PCM_DAC
    INY
    CPY #254
    BEQ @Hi_FEx_8B_Top
    LDA REG_FIFO_STAT
    BMI @Hi_FEm_8B_Top
    LDA REG_FIFO_DATA
    STA BufferA+$100, X
    INX
    BEQ @Hi_PDone_8B_Top
    NOP
    NOP
    JMP @Hi_Fin_8B_Top
@Hi_PDone_8B_Top:
    INC RxPhase
    JMP @Done_Loop_8B_Top
@Hi_FEx_8B_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Tail_254_8B_Top
@Hi_FEm_8B_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_Fin_8B_Top
@Tail_254_8B_Top:
    LDA BufferB, Y
    NOP
    STA MMC5_PCM_DAC
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
@Tail_255_8B_Top:
    LDA BufferB, Y
    NOP
    STA MMC5_PCM_DAC
    STX RxIdx
    INY
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP NTSC_Play8B_Bot

NTSC_Play8B_Bot:
    LDX #$00
    MAC_PPU_ONLY BufferB+$100, 0, DynMin_T_Top, ADDR_MIN_T_TOP
    BIT $00
    NOP
    MAC_PPU_ONLY BufferB+$100, 0, DynMin_U_Top, ADDR_MIN_U_TOP
    BIT $00
    NOP
    MAC_PPU_ONLY BufferB+$100, 0, DynSec_T_Top, ADDR_SEC_T_TOP
    BIT $00
    NOP
    MAC_PPU_ONLY BufferB+$100, 0, DynSec_U_Top, ADDR_SEC_U_TOP
    BIT $00
    NOP
    MAC_PPU_ONLY BufferB+$100, 0, DynMin_T_Bot, ADDR_MIN_T_BOT
    BIT $00
    NOP
    MAC_PPU_ONLY BufferB+$100, 0, DynMin_U_Bot, ADDR_MIN_U_BOT
    BIT $00
    NOP
    MAC_PPU_ONLY BufferB+$100, 0, DynSec_T_Bot, ADDR_SEC_T_BOT
    BIT $00
    NOP
    MAC_PPU_ONLY BufferB+$100, 0, DynSec_U_Bot, ADDR_SEC_U_BOT
    BIT $00
    NOP
    LDA BufferB+$100, Y
    NOP
    STA MMC5_PCM_DAC
    LDX PlayMode
    LDA NTSC_Mode_Top_0, X
    STA $5E29+UI_ROW_OFF
    LDA NTSC_Mode_Bot_0, X
    STA $5E49+UI_ROW_OFF
    LDX #$00
    NOP
    NOP
    INY
    BIT $00
    NOP
    LDA BufferB+$100, Y
    NOP
    STA MMC5_PCM_DAC
    LDX PlayMode
    LDA NTSC_Mode_Top_1, X
    STA $5E2A+UI_ROW_OFF
    LDA NTSC_Mode_Bot_1, X
    STA $5E4A+UI_ROW_OFF
    LDX #$00
    NOP
    NOP
    INY
    BIT $00
    NOP
    LDA BufferB+$100, Y
    NOP
    STA MMC5_PCM_DAC
    LDX PlayMode
    LDA NTSC_Mode_Top_2, X
    STA $5E2B+UI_ROW_OFF
    LDA NTSC_Mode_Bot_2, X
    STA $5E4B+UI_ROW_OFF
    LDX #$00
    NOP
    NOP
    INY
    BIT $00
    NOP
    LDA BufferB+$100, Y
    NOP
    STA MMC5_PCM_DAC
    LDX PlayMode
    LDA NTSC_Mode_Top_3, X
    STA $5E2C+UI_ROW_OFF
    LDA NTSC_Mode_Bot_3, X
    STA $5E4C+UI_ROW_OFF
    LDX #$00
    NOP
    NOP
    INY
    BIT $00
    NOP
    LDA BufferB+$100, Y
    NOP
    STA MMC5_PCM_DAC
    LDX PlayMode
    LDA NTSC_Mode_Top_4, X
    STA $5E2D+UI_ROW_OFF
    LDA NTSC_Mode_Bot_4, X
    STA $5E4D+UI_ROW_OFF
    LDX #$00
    NOP
    NOP
    INY
    BIT $00
    NOP
    LDA BufferB+$100, Y
    NOP
    STA MMC5_PCM_DAC
    LDX PlayMode
    LDA NTSC_Mode_Top_5, X
    STA $5E2E+UI_ROW_OFF
    LDA NTSC_Mode_Bot_5, X
    STA $5E4E+UI_ROW_OFF
    LDX #$00
    NOP
    NOP
    INY
    BIT $00
    NOP
    LDA BufferB+$100, Y
    NOP
    STA MMC5_PCM_DAC
    LDX PlayMode
    LDA NTSC_Mode_Top_6, X
    STA $5E2F+UI_ROW_OFF
    LDA NTSC_Mode_Bot_6, X
    STA $5E4F+UI_ROW_OFF
    LDX #$00
    NOP
    NOP
    INY
    BIT $00
    NOP
    LDA BufferB+$100, Y
    NOP
    STA MMC5_PCM_DAC
    LDX PlayMode
    LDA NTSC_Mode_Top_7, X
    STA $5E30+UI_ROW_OFF
    LDA NTSC_Mode_Bot_7, X
    STA $5E50+UI_ROW_OFF
    LDX #$00
    NOP
    NOP
    INY
    BIT $00
    NOP
    MAC_ADV_PTR_1 BufferB+$100, 0
    BIT $00
    NOP
    MAC_ADV_PTR_2 BufferB+$100, 0
    BIT $00
    NOP
    MAC_DEC_CHUNKS_1 BufferB+$100, 0
    BIT $00
    NOP
    MAC_DEC_CHUNKS_2 BufferB+$100, 0
    BIT $00
    NOP
    MAC_TICK_TIME BufferB+$100, 0
    NOP
    JMP @Sample35_8B_Bot
    .align 256
@Sample35_8B_Bot:
    LDA BufferB+$100, Y
    NOP
    STA MMC5_PCM_DAC
    LDA SubSec_H
    CMP #$A6
    BCS @DoTick35_8B_Bot
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample36_8B_Bot
@DoTick35_8B_Bot:
    LDA SubSec_L
    SBC #$75
    STA SubSec_L
    LDA SubSec_H
    SBC #$A6
    STA SubSec_H
    INC CurSec
    INY
@Sample36_8B_Bot:
    LDA BufferB+$100, Y
    NOP
    STA MMC5_PCM_DAC
    LDA CurSec
    CMP #60
    BCS @DoMin36_8B_Bot
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample37_8B_Bot
@DoMin36_8B_Bot:
    LDA #$00
    STA CurSec
    INC CurMin
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample37_8B_Bot
@Bot_Dispatch_8B_Bot:
    LDA BufferB+$100, Y
    NOP
    STA MMC5_PCM_DAC
    INY
    LDX RxIdx
    LDA RxPhase
    BEQ @Disp_0_8B_Bot
    CMP #$01
    BEQ @Disp_1_8B_Bot
    CMP #$02
    BEQ @Disp_2_8B_Bot
    BIT $00
    NOP
    NOP
    NOP
    NOP
    JMP @Done_Loop_8B_Bot
@Disp_0_8B_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @WaitACK_8B_Bot
@Disp_1_8B_Bot:
    CPX #$FA
    BCS @Disp_1F_8B_Bot
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_L0_8B_Bot
@Disp_1F_8B_Bot:
    BIT $00
    NOP
    NOP
    NOP
    JMP @Lo_Fin_8B_Bot
@Disp_2_8B_Bot:
    CPX #$FA
    BCS @Disp_2F_8B_Bot
    NOP
    NOP
    NOP
    JMP @Hi_L0_8B_Bot
@Disp_2F_8B_Bot:
    BIT $00
    NOP
    JMP @Hi_Fin_8B_Bot
@WaitACK_8B_Bot:
    LDA BufferB+$100, Y
    NOP
    STA MMC5_PCM_DAC
    INY
    CPY #254
    BEQ @Exit_ACK_8B_Bot
    LDA REG_FIFO_STAT
    BPL @Got_ACK_8B_Bot
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @WaitACK_8B_Bot
@Exit_ACK_8B_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Tail_254_8B_Bot
@Got_ACK_8B_Bot:
    LDA REG_FIFO_DATA
    INC RxPhase
    BIT $00
    NOP
    NOP
    JMP @Lo_L0_8B_Bot
@Done_Loop_8B_Bot:
    LDA BufferB+$100, Y
    NOP
    STA MMC5_PCM_DAC
    INY
    CPY #254
    BEQ @Exit_ACK_8B_Bot
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Done_Loop_8B_Bot
    .align 256
@Sample37_8B_Bot:
    LDA BufferB+$100, Y
    NOP
    STA MMC5_PCM_DAC
    LDA CurrentPtr_1
    AND #$0F
    BNE @S37_Skip_8B_Bot
    INC LyricTick_L
    BNE @S37_NoC_8B_Bot
    INC LyricTick_H
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample38_8B_Bot
@S37_Skip_8B_Bot:
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample38_8B_Bot
@S37_NoC_8B_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample38_8B_Bot
@Sample38_8B_Bot:
    LDA BufferB+$100, Y
    NOP
    STA MMC5_PCM_DAC
    LDA LyricState
    BNE @S38_Busy_8B_Bot
    LDA LyricTick_L
    CMP NextTick_L
    BNE @S38_NL_8B_Bot
    LDA LyricTick_H
    CMP NextTick_H
    BNE @S38_NH_8B_Bot
    LDA #$09
    STA LyricState
    NOP
    NOP
    INY
@Sample39_8B_Bot:
    LDA BufferB+$100, Y
    NOP
    STA MMC5_PCM_DAC
    LDA LyricState
    BEQ @S39_Idle_8B_Bot
    CMP #$09
    BEQ @S39_Com_8B_Bot
    LSR A
    BCC @S39_Rd_8B_Bot
    INC LyricPtr_L
    BNE @S39_NoC_8B_Bot
    INC LyricPtr_H
    NOP
    INY
    JMP @Sample40_8B_Bot
@S38_Busy_8B_Bot:
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample39_8B_Bot
@S38_NL_8B_Bot:
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample39_8B_Bot
@S38_NH_8B_Bot:
    BIT $00
    NOP
    INY
    JMP @Sample39_8B_Bot
@S39_Idle_8B_Bot:
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample40_8B_Bot
@S39_Com_8B_Bot:
    LDA NextBank_L
    STA MMC5_LYRIC_LO
    LDA NextBank_H
    STA MMC5_LYRIC_HI
    BIT $00
    INY
    JMP @Sample40_8B_Bot
@S39_Rd_8B_Bot:
    LDA (LyricPtr_L, X)
    STA LyricFetchByte
    NOP
    NOP
    INY
    JMP @Sample40_8B_Bot
@S39_NoC_8B_Bot:
    NOP
    NOP
    NOP
    INY
    JMP @Sample40_8B_Bot
@Sample40_8B_Bot:
    LDA BufferB+$100, Y
    NOP
    STA MMC5_PCM_DAC
    LDA LyricState
    BEQ @S40_Idle_8B_Bot
    LSR A
    BCS @S40_Odd_8B_Bot
    TAX
    LDA LyricFetchByte
    STA NextLyricBuf-1, X
    LDX #$00
    DEC LyricState
    NOP
    INY
    JMP @Bot_Dispatch_8B_Bot
@S40_Idle_8B_Bot:
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Bot_Dispatch_8B_Bot
@S40_Odd_8B_Bot:
    DEC LyricState
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Bot_Dispatch_8B_Bot
    .align 256
@Lo_L0_8B_Bot:
    LDA BufferB+$100, Y
    NOP
    STA MMC5_PCM_DAC
    NOP
    LDA REG_FIFO_STAT
    BMI @Lo_EL0_8B_Bot
    LDA REG_FIFO_DATA
    STA BufferA, X
    INX
    LDA REG_FIFO_DATA
    STA BufferA, X
    INX
    INY
@Lo_S0_8B_Bot:
    LDA BufferB+$100, Y
    NOP
    STA MMC5_PCM_DAC
    INY
    CPY #250
    BCS @Lo_ToFin0_8B_Bot
    LDA REG_FIFO_STAT
    BMI @Lo_ES0_8B_Bot
    LDA REG_FIFO_DATA
    STA BufferA, X
    INX
    BIT $00
    NOP
    NOP
    NOP
@Lo_L1_8B_Bot:
    LDA BufferB+$100, Y
    NOP
    STA MMC5_PCM_DAC
    NOP
    LDA REG_FIFO_STAT
    BMI @Lo_EL1_8B_Bot
    LDA REG_FIFO_DATA
    STA BufferA, X
    INX
    LDA REG_FIFO_DATA
    STA BufferA, X
    INX
    INY
@Lo_S1_8B_Bot:
    LDA BufferB+$100, Y
    NOP
    STA MMC5_PCM_DAC
    INY
    CPX #$FA
    BCS @Lo_ToFin1_8B_Bot
    LDA REG_FIFO_STAT
    BMI @Lo_ES1_8B_Bot
    LDA REG_FIFO_DATA
    STA BufferA, X
    INX
    NOP
    NOP
    NOP
    JMP @Lo_L0_8B_Bot
@Lo_EL0_8B_Bot:
    INY
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_S0_8B_Bot
@Lo_ToFin0_8B_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_Fin_8B_Bot
@Lo_ES0_8B_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_L1_8B_Bot
@Lo_EL1_8B_Bot:
    INY
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_S1_8B_Bot
@Lo_ToFin1_8B_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_Fin_8B_Bot
@Lo_ES1_8B_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_L0_8B_Bot
@Lo_Fin_8B_Bot:
    LDA BufferB+$100, Y
    NOP
    STA MMC5_PCM_DAC
    INY
    CPY #254
    BEQ @Lo_FEx_8B_Bot
    LDA REG_FIFO_STAT
    BMI @Lo_FEm_8B_Bot
    LDA REG_FIFO_DATA
    STA BufferA, X
    INX
    BEQ @Lo_PDone_8B_Bot
    NOP
    NOP
    JMP @Lo_Fin_8B_Bot
@Lo_PDone_8B_Bot:
    INC RxPhase
    JMP @Hi_L0_8B_Bot
@Lo_FEx_8B_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Tail_254_8B_Bot
@Lo_FEm_8B_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_Fin_8B_Bot
    .align 256
@Hi_L0_8B_Bot:
    LDA BufferB+$100, Y
    NOP
    STA MMC5_PCM_DAC
    NOP
    LDA REG_FIFO_STAT
    BMI @Hi_EL0_8B_Bot
    LDA REG_FIFO_DATA
    STA BufferA+$100, X
    INX
    LDA REG_FIFO_DATA
    STA BufferA+$100, X
    INX
    INY
@Hi_S0_8B_Bot:
    LDA BufferB+$100, Y
    NOP
    STA MMC5_PCM_DAC
    INY
    CPY #250
    BCS @Hi_ToFin0_8B_Bot
    LDA REG_FIFO_STAT
    BMI @Hi_ES0_8B_Bot
    LDA REG_FIFO_DATA
    STA BufferA+$100, X
    INX
    BIT $00
    NOP
    NOP
    NOP
@Hi_L1_8B_Bot:
    LDA BufferB+$100, Y
    NOP
    STA MMC5_PCM_DAC
    NOP
    LDA REG_FIFO_STAT
    BMI @Hi_EL1_8B_Bot
    LDA REG_FIFO_DATA
    STA BufferA+$100, X
    INX
    LDA REG_FIFO_DATA
    STA BufferA+$100, X
    INX
    INY
@Hi_S1_8B_Bot:
    LDA BufferB+$100, Y
    NOP
    STA MMC5_PCM_DAC
    INY
    CPX #$FA
    BCS @Hi_ToFin1_8B_Bot
    LDA REG_FIFO_STAT
    BMI @Hi_ES1_8B_Bot
    LDA REG_FIFO_DATA
    STA BufferA+$100, X
    INX
    NOP
    NOP
    NOP
    JMP @Hi_L0_8B_Bot
@Hi_EL0_8B_Bot:
    INY
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_S0_8B_Bot
@Hi_ToFin0_8B_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_Fin_8B_Bot
@Hi_ES0_8B_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_L1_8B_Bot
@Hi_EL1_8B_Bot:
    INY
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_S1_8B_Bot
@Hi_ToFin1_8B_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_Fin_8B_Bot
@Hi_ES1_8B_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_L0_8B_Bot
@Hi_Fin_8B_Bot:
    LDA BufferB+$100, Y
    NOP
    STA MMC5_PCM_DAC
    INY
    CPY #254
    BEQ @Hi_FEx_8B_Bot
    LDA REG_FIFO_STAT
    BMI @Hi_FEm_8B_Bot
    LDA REG_FIFO_DATA
    STA BufferA+$100, X
    INX
    BEQ @Hi_PDone_8B_Bot
    NOP
    NOP
    JMP @Hi_Fin_8B_Bot
@Hi_PDone_8B_Bot:
    INC RxPhase
    JMP @Done_Loop_8B_Bot
@Hi_FEx_8B_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Tail_254_8B_Bot
@Hi_FEm_8B_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_Fin_8B_Bot
@Tail_254_8B_Bot:
    LDA BufferB+$100, Y
    NOP
    STA MMC5_PCM_DAC
    LDA Track_Chunks_L
    ORA Track_Chunks_H
    ORA Track_Chunks_E
    BNE @NoEOF_8B_Bot
    JMP Go_Next_Track
@NoEOF_8B_Bot:
    LDA JoypadTemp
    AND #$CF
    BNE NTSC_Handle_Btns8B_Bot
    BIT $00
    NOP
    NOP
    NOP
    NOP
    INY
@Tail_255_8B_Bot:
    LDA BufferB+$100, Y
    NOP
    STA MMC5_PCM_DAC
    LDA RxPhase
    CMP #$03
    BNE @WaitFIFO_8B_Bot
@FIFO_OK_8B_Bot:
    LDA #$00
    STA RxPhase
    INY
    LDA Bitmode
    CMP #$02
    BEQ @SwitchBit_8B_Bot
    NOP
    NOP
    NOP
    JMP NTSC_Play8A_Top
@SwitchBit_8B_Bot:
    LDA #$80
    STA MMC5_PCM_DAC
    JMP NTSC_Play7A_Top
@WaitFIFO_8B_Bot:
    LDA RxPhase
    BNE @WF_Check1_8B_Bot
@WF_Ack_8B_Bot:
    INC Entropy
    LDA REG_FIFO_STAT
    BMI @WF_Ack_8B_Bot
    LDA REG_FIFO_DATA
    INC RxPhase
    LDX #$00
@WF_Check1_8B_Bot:
    LDA RxPhase
    CMP #$01
    BNE @WF_Check2_8B_Bot
@WF_Lo_8B_Bot:
    INC Entropy
    LDA REG_FIFO_STAT
    BMI @WF_Lo_8B_Bot
    LDA REG_FIFO_DATA
    STA BufferA, X
    INX
    BNE @WF_Lo_8B_Bot
    INC RxPhase
@WF_Check2_8B_Bot:
    LDA RxPhase
    CMP #$02
    BNE @WF_Done_8B_Bot
@WF_Hi_8B_Bot:
    INC Entropy
    LDA REG_FIFO_STAT
    BMI @WF_Hi_8B_Bot
    LDA REG_FIFO_DATA
    STA BufferA+$100, X
    INX
    BNE @WF_Hi_8B_Bot
    INC RxPhase
@WF_Done_8B_Bot:
    JMP @FIFO_OK_8B_Bot
NTSC_Handle_Btns8B_Bot:
    JMP NTSC_Check_Btns_Shared

NTSC_Play7A_Top:
    LDX #$00
    MAC_TX_PPU BufferA, $2B, 1, DynMin_T_Top, ADDR_MIN_T_TOP
    BIT $00
    NOP
    MAC_TX_PPU BufferA, $D4, 1, DynMin_U_Top, ADDR_MIN_U_TOP
    BIT $00
    NOP
    MAC_TX_PPU BufferA, CMD_F_FRD, 1, DynSec_T_Top, ADDR_SEC_T_TOP
    BIT $00
    NOP
    MAC_TX_PPU BufferA, $35, 1, DynSec_U_Top, ADDR_SEC_U_TOP
    BIT $00
    NOP
    MAC_TX_PPU BufferA, $00, 1, DynMin_T_Bot, ADDR_MIN_T_BOT
    BIT $00
    NOP
    MAC_TX_PPU BufferA, $02, 1, DynMin_U_Bot, ADDR_MIN_U_BOT
    BIT $00
    NOP
    MAC_TX_PPU BufferA, $00, 1, DynSec_T_Bot, ADDR_SEC_T_BOT
    BIT $00
    NOP
    MAC_TX_PPU BufferA, $00, 1, DynSec_U_Bot, ADDR_SEC_U_BOT
    BIT $00
    NOP
    MAC_TX_VAR BufferA, 1, DynMin_T_Top, CurMin, Table_Time_Tens_Top
    BIT $00
    NOP
    MAC_TX_VAR BufferA, 1, DynMin_U_Top, CurMin, Table_Time_Ones_Top
    BIT $00
    NOP
    MAC_TX_VAR BufferA, 1, DynSec_T_Top, CurSec, Table_Time_Tens_Top
    BIT $00
    NOP
    MAC_TX_VAR BufferA, 1, DynSec_U_Top, CurSec, Table_Time_Ones_Top
    BIT $00
    NOP
    MAC_TX_VAR BufferA, 1, DynMin_T_Bot, CurMin, Table_Time_Tens_Bot
    BIT $00
    NOP
    MAC_TX_VAR BufferA, 1, DynMin_U_Bot, CurMin, Table_Time_Ones_Bot
    BIT $00
    NOP
    MAC_TX_VAR BufferA, 1, DynSec_T_Bot, CurSec, Table_Time_Tens_Bot
    BIT $00
    NOP
    MAC_TX_VAR BufferA, 1, DynSec_U_Bot, CurSec, Table_Time_Ones_Bot
    BIT $00
    NOP
    MAC_ADV_PTR_1 BufferA, 1
    BIT $00
    NOP
    MAC_ADV_PTR_2 BufferA, 1
    BIT $00
    NOP
    MAC_DEC_CHUNKS_1 BufferA, 1
    BIT $00
    NOP
    MAC_DEC_CHUNKS_2 BufferA, 1
    BIT $00
    NOP
    MAC_TICK_TIME BufferA, 1
    BIT $00
    NOP
    MAC_JOY_LATCH BufferA, $01, 1
    BIT $00
    NOP
    MAC_JOY_LATCH BufferA, $00, 1
    BIT $00
    NOP
    MAC_JOY_READ BufferA, 1
    BIT $00
    NOP
    MAC_JOY_READ BufferA, 1
    BIT $00
    NOP
    MAC_JOY_READ BufferA, 1
    BIT $00
    NOP
    MAC_JOY_READ BufferA, 1
    BIT $00
    NOP
    MAC_JOY_READ BufferA, 1
    BIT $00
    NOP
    MAC_JOY_READ BufferA, 1
    BIT $00
    NOP
    MAC_JOY_READ BufferA, 1
    BIT $00
    NOP
    MAC_JOY_READ BufferA, 1
    BIT $00
    NOP
    MAC_JOY_EVAL BufferA, 1
    BIT $00
    NOP
    MAC_JOY_SAVE BufferA, 1
    NOP
    JMP @Sample33_7A_Top
    .align 256
@Sample33_7A_Top:
    LDA BufferA, Y
    LSR A
    STA APU_PCM_DAC
    LDA JoypadTemp
    AND #$20
    BNE @DoSel33_7A_Top
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample34_7A_Top
@DoSel33_7A_Top:
    LDX PlayMode
    LDA NTSC_Table_NextMode, X
    STA PlayMode
    LDA #$FF
    STA PlayedCount
    LDX #$00
    BIT $00
    NOP
    INY
@Sample34_7A_Top:
    LDA BufferA, Y
    LSR A
    STA APU_PCM_DAC
    LDA JoypadTemp
    AND #$10
    BNE @DoStart34_7A_Top
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample35_7A_Top
@DoStart34_7A_Top:
    LDA #$01
    STA Bitmode
    STA PlayState
    LDA #TILE_NUM_8_TOP
    STA $5DA9+UI_ROW_OFF
    LDA #TILE_NUM_8_BOT
    STA $5DC9+UI_ROW_OFF
    NOP
    INY
@Sample35_7A_Top:
    LDA BufferA, Y
    LSR A
    STA APU_PCM_DAC
    LDA SubSec_H
    CMP #$A6
    BCS @DoTick35_7A_Top
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample36_7A_Top
@DoTick35_7A_Top:
    LDA SubSec_L
    SBC #$75
    STA SubSec_L
    LDA SubSec_H
    SBC #$A6
    STA SubSec_H
    INC CurSec
    INY
@Sample36_7A_Top:
    LDA BufferA, Y
    LSR A
    STA APU_PCM_DAC
    LDA CurSec
    CMP #60
    BCS @DoMin36_7A_Top
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample37_7A_Top
@DoMin36_7A_Top:
    LDA #$00
    STA CurSec
    INC CurMin
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample37_7A_Top
@WaitACK_7A_Top:
    LDA BufferA, Y
    LSR A
    STA APU_PCM_DAC
    INY
    CPY #254
    BEQ @Exit_ACK_7A_Top
    LDA REG_FIFO_STAT
    BPL @Got_ACK_7A_Top
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @WaitACK_7A_Top
@Exit_ACK_7A_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Tail_254_7A_Top
@Got_ACK_7A_Top:
    LDA REG_FIFO_DATA
    INC RxPhase
    BIT $00
    NOP
    NOP
    JMP @Lo_L0_7A_Top
@Done_Loop_7A_Top:
    LDA BufferA, Y
    LSR A
    STA APU_PCM_DAC
    INY
    CPY #254
    BEQ @Exit_ACK_7A_Top
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Done_Loop_7A_Top
    .align 256
@Sample37_7A_Top:
    LDA BufferA, Y
    LSR A
    STA APU_PCM_DAC
    LDA CurrentPtr_1
    AND #$0F
    BNE @S37_Skip_7A_Top
    INC LyricTick_L
    BNE @S37_NoC_7A_Top
    INC LyricTick_H
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample38_7A_Top
@S37_Skip_7A_Top:
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample38_7A_Top
@S37_NoC_7A_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample38_7A_Top
@Sample38_7A_Top:
    LDA BufferA, Y
    LSR A
    STA APU_PCM_DAC
    LDA LyricState
    BNE @S38_Busy_7A_Top
    LDA LyricTick_L
    CMP NextTick_L
    BNE @S38_NL_7A_Top
    LDA LyricTick_H
    CMP NextTick_H
    BNE @S38_NH_7A_Top
    LDA #$09
    STA LyricState
    NOP
    NOP
    INY
@Sample39_7A_Top:
    LDA BufferA, Y
    LSR A
    STA APU_PCM_DAC
    LDA LyricState
    BEQ @S39_Idle_7A_Top
    CMP #$09
    BEQ @S39_Com_7A_Top
    LSR A
    BCC @S39_Rd_7A_Top
    INC LyricPtr_L
    BNE @S39_NoC_7A_Top
    INC LyricPtr_H
    NOP
    INY
    JMP @Sample40_7A_Top
@S38_Busy_7A_Top:
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample39_7A_Top
@S38_NL_7A_Top:
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample39_7A_Top
@S38_NH_7A_Top:
    BIT $00
    NOP
    INY
    JMP @Sample39_7A_Top
@S39_Idle_7A_Top:
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample40_7A_Top
@S39_Com_7A_Top:
    LDA NextBank_L
    STA MMC5_LYRIC_LO
    LDA NextBank_H
    STA MMC5_LYRIC_HI
    BIT $00
    INY
    JMP @Sample40_7A_Top
@S39_Rd_7A_Top:
    LDA (LyricPtr_L, X)
    STA LyricFetchByte
    NOP
    NOP
    INY
    JMP @Sample40_7A_Top
@S39_NoC_7A_Top:
    NOP
    NOP
    NOP
    INY
    JMP @Sample40_7A_Top
@Sample40_7A_Top:
    LDA BufferA, Y
    LSR A
    STA APU_PCM_DAC
    LDA LyricState
    BEQ @S40_Idle_7A_Top
    LSR A
    BCS @S40_Odd_7A_Top
    TAX
    LDA LyricFetchByte
    STA NextLyricBuf-1, X
    LDX #$00
    DEC LyricState
    NOP
    INY
    JMP @WaitACK_7A_Top
@S40_Idle_7A_Top:
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @WaitACK_7A_Top
@S40_Odd_7A_Top:
    DEC LyricState
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @WaitACK_7A_Top
    .align 256
@Lo_L0_7A_Top:
    LDA BufferA, Y
    LSR A
    STA APU_PCM_DAC
    NOP
    LDA REG_FIFO_STAT
    BMI @Lo_EL0_7A_Top
    LDA REG_FIFO_DATA
    STA BufferB, X
    INX
    LDA REG_FIFO_DATA
    STA BufferB, X
    INX
    INY
@Lo_S0_7A_Top:
    LDA BufferA, Y
    LSR A
    STA APU_PCM_DAC
    INY
    CPY #250
    BCS @Lo_ToFin0_7A_Top
    LDA REG_FIFO_STAT
    BMI @Lo_ES0_7A_Top
    LDA REG_FIFO_DATA
    STA BufferB, X
    INX
    BIT $00
    NOP
    NOP
    NOP
@Lo_L1_7A_Top:
    LDA BufferA, Y
    LSR A
    STA APU_PCM_DAC
    NOP
    LDA REG_FIFO_STAT
    BMI @Lo_EL1_7A_Top
    LDA REG_FIFO_DATA
    STA BufferB, X
    INX
    LDA REG_FIFO_DATA
    STA BufferB, X
    INX
    INY
@Lo_S1_7A_Top:
    LDA BufferA, Y
    LSR A
    STA APU_PCM_DAC
    INY
    CPX #$FA
    BCS @Lo_ToFin1_7A_Top
    LDA REG_FIFO_STAT
    BMI @Lo_ES1_7A_Top
    LDA REG_FIFO_DATA
    STA BufferB, X
    INX
    NOP
    NOP
    NOP
    JMP @Lo_L0_7A_Top
@Lo_EL0_7A_Top:
    INY
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_S0_7A_Top
@Lo_ToFin0_7A_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_Fin_7A_Top
@Lo_ES0_7A_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_L1_7A_Top
@Lo_EL1_7A_Top:
    INY
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_S1_7A_Top
@Lo_ToFin1_7A_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_Fin_7A_Top
@Lo_ES1_7A_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_L0_7A_Top
@Lo_Fin_7A_Top:
    LDA BufferA, Y
    LSR A
    STA APU_PCM_DAC
    INY
    CPY #254
    BEQ @Lo_FEx_7A_Top
    LDA REG_FIFO_STAT
    BMI @Lo_FEm_7A_Top
    LDA REG_FIFO_DATA
    STA BufferB, X
    INX
    BEQ @Lo_PDone_7A_Top
    NOP
    NOP
    JMP @Lo_Fin_7A_Top
@Lo_PDone_7A_Top:
    INC RxPhase
    JMP @Hi_L0_7A_Top
@Lo_FEx_7A_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Tail_254_7A_Top
@Lo_FEm_7A_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_Fin_7A_Top
    .align 256
@Hi_L0_7A_Top:
    LDA BufferA, Y
    LSR A
    STA APU_PCM_DAC
    NOP
    LDA REG_FIFO_STAT
    BMI @Hi_EL0_7A_Top
    LDA REG_FIFO_DATA
    STA BufferB+$100, X
    INX
    LDA REG_FIFO_DATA
    STA BufferB+$100, X
    INX
    INY
@Hi_S0_7A_Top:
    LDA BufferA, Y
    LSR A
    STA APU_PCM_DAC
    INY
    CPY #250
    BCS @Hi_ToFin0_7A_Top
    LDA REG_FIFO_STAT
    BMI @Hi_ES0_7A_Top
    LDA REG_FIFO_DATA
    STA BufferB+$100, X
    INX
    BIT $00
    NOP
    NOP
    NOP
@Hi_L1_7A_Top:
    LDA BufferA, Y
    LSR A
    STA APU_PCM_DAC
    NOP
    LDA REG_FIFO_STAT
    BMI @Hi_EL1_7A_Top
    LDA REG_FIFO_DATA
    STA BufferB+$100, X
    INX
    LDA REG_FIFO_DATA
    STA BufferB+$100, X
    INX
    INY
@Hi_S1_7A_Top:
    LDA BufferA, Y
    LSR A
    STA APU_PCM_DAC
    INY
    CPX #$FA
    BCS @Hi_ToFin1_7A_Top
    LDA REG_FIFO_STAT
    BMI @Hi_ES1_7A_Top
    LDA REG_FIFO_DATA
    STA BufferB+$100, X
    INX
    NOP
    NOP
    NOP
    JMP @Hi_L0_7A_Top
@Hi_EL0_7A_Top:
    INY
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_S0_7A_Top
@Hi_ToFin0_7A_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_Fin_7A_Top
@Hi_ES0_7A_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_L1_7A_Top
@Hi_EL1_7A_Top:
    INY
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_S1_7A_Top
@Hi_ToFin1_7A_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_Fin_7A_Top
@Hi_ES1_7A_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_L0_7A_Top
@Hi_Fin_7A_Top:
    LDA BufferA, Y
    LSR A
    STA APU_PCM_DAC
    INY
    CPY #254
    BEQ @Hi_FEx_7A_Top
    LDA REG_FIFO_STAT
    BMI @Hi_FEm_7A_Top
    LDA REG_FIFO_DATA
    STA BufferB+$100, X
    INX
    BEQ @Hi_PDone_7A_Top
    NOP
    NOP
    JMP @Hi_Fin_7A_Top
@Hi_PDone_7A_Top:
    INC RxPhase
    JMP @Done_Loop_7A_Top
@Hi_FEx_7A_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Tail_254_7A_Top
@Hi_FEm_7A_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_Fin_7A_Top
@Tail_254_7A_Top:
    LDA BufferA, Y
    LSR A
    STA APU_PCM_DAC
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
@Tail_255_7A_Top:
    LDA BufferA, Y
    LSR A
    STA APU_PCM_DAC
    STX RxIdx
    INY
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP NTSC_Play7A_Bot

NTSC_Play7A_Bot:
    LDX #$00
    MAC_PPU_ONLY BufferA+$100, 1, DynMin_T_Top, ADDR_MIN_T_TOP
    BIT $00
    NOP
    MAC_PPU_ONLY BufferA+$100, 1, DynMin_U_Top, ADDR_MIN_U_TOP
    BIT $00
    NOP
    MAC_PPU_ONLY BufferA+$100, 1, DynSec_T_Top, ADDR_SEC_T_TOP
    BIT $00
    NOP
    MAC_PPU_ONLY BufferA+$100, 1, DynSec_U_Top, ADDR_SEC_U_TOP
    BIT $00
    NOP
    MAC_PPU_ONLY BufferA+$100, 1, DynMin_T_Bot, ADDR_MIN_T_BOT
    BIT $00
    NOP
    MAC_PPU_ONLY BufferA+$100, 1, DynMin_U_Bot, ADDR_MIN_U_BOT
    BIT $00
    NOP
    MAC_PPU_ONLY BufferA+$100, 1, DynSec_T_Bot, ADDR_SEC_T_BOT
    BIT $00
    NOP
    MAC_PPU_ONLY BufferA+$100, 1, DynSec_U_Bot, ADDR_SEC_U_BOT
    BIT $00
    NOP
    LDA BufferA+$100, Y
    LSR A
    STA APU_PCM_DAC
    LDX PlayMode
    LDA NTSC_Mode_Top_0, X
    STA $5E29+UI_ROW_OFF
    LDA NTSC_Mode_Bot_0, X
    STA $5E49+UI_ROW_OFF
    LDX #$00
    NOP
    NOP
    INY
    BIT $00
    NOP
    LDA BufferA+$100, Y
    LSR A
    STA APU_PCM_DAC
    LDX PlayMode
    LDA NTSC_Mode_Top_1, X
    STA $5E2A+UI_ROW_OFF
    LDA NTSC_Mode_Bot_1, X
    STA $5E4A+UI_ROW_OFF
    LDX #$00
    NOP
    NOP
    INY
    BIT $00
    NOP
    LDA BufferA+$100, Y
    LSR A
    STA APU_PCM_DAC
    LDX PlayMode
    LDA NTSC_Mode_Top_2, X
    STA $5E2B+UI_ROW_OFF
    LDA NTSC_Mode_Bot_2, X
    STA $5E4B+UI_ROW_OFF
    LDX #$00
    NOP
    NOP
    INY
    BIT $00
    NOP
    LDA BufferA+$100, Y
    LSR A
    STA APU_PCM_DAC
    LDX PlayMode
    LDA NTSC_Mode_Top_3, X
    STA $5E2C+UI_ROW_OFF
    LDA NTSC_Mode_Bot_3, X
    STA $5E4C+UI_ROW_OFF
    LDX #$00
    NOP
    NOP
    INY
    BIT $00
    NOP
    LDA BufferA+$100, Y
    LSR A
    STA APU_PCM_DAC
    LDX PlayMode
    LDA NTSC_Mode_Top_4, X
    STA $5E2D+UI_ROW_OFF
    LDA NTSC_Mode_Bot_4, X
    STA $5E4D+UI_ROW_OFF
    LDX #$00
    NOP
    NOP
    INY
    BIT $00
    NOP
    LDA BufferA+$100, Y
    LSR A
    STA APU_PCM_DAC
    LDX PlayMode
    LDA NTSC_Mode_Top_5, X
    STA $5E2E+UI_ROW_OFF
    LDA NTSC_Mode_Bot_5, X
    STA $5E4E+UI_ROW_OFF
    LDX #$00
    NOP
    NOP
    INY
    BIT $00
    NOP
    LDA BufferA+$100, Y
    LSR A
    STA APU_PCM_DAC
    LDX PlayMode
    LDA NTSC_Mode_Top_6, X
    STA $5E2F+UI_ROW_OFF
    LDA NTSC_Mode_Bot_6, X
    STA $5E4F+UI_ROW_OFF
    LDX #$00
    NOP
    NOP
    INY
    BIT $00
    NOP
    LDA BufferA+$100, Y
    LSR A
    STA APU_PCM_DAC
    LDX PlayMode
    LDA NTSC_Mode_Top_7, X
    STA $5E30+UI_ROW_OFF
    LDA NTSC_Mode_Bot_7, X
    STA $5E50+UI_ROW_OFF
    LDX #$00
    NOP
    NOP
    INY
    BIT $00
    NOP
    MAC_ADV_PTR_1 BufferA+$100, 1
    BIT $00
    NOP
    MAC_ADV_PTR_2 BufferA+$100, 1
    BIT $00
    NOP
    MAC_DEC_CHUNKS_1 BufferA+$100, 1
    BIT $00
    NOP
    MAC_DEC_CHUNKS_2 BufferA+$100, 1
    BIT $00
    NOP
    MAC_TICK_TIME BufferA+$100, 1
    NOP
    JMP @Sample35_7A_Bot
    .align 256
@Sample35_7A_Bot:
    LDA BufferA+$100, Y
    LSR A
    STA APU_PCM_DAC
    LDA SubSec_H
    CMP #$A6
    BCS @DoTick35_7A_Bot
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample36_7A_Bot
@DoTick35_7A_Bot:
    LDA SubSec_L
    SBC #$75
    STA SubSec_L
    LDA SubSec_H
    SBC #$A6
    STA SubSec_H
    INC CurSec
    INY
@Sample36_7A_Bot:
    LDA BufferA+$100, Y
    LSR A
    STA APU_PCM_DAC
    LDA CurSec
    CMP #60
    BCS @DoMin36_7A_Bot
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample37_7A_Bot
@DoMin36_7A_Bot:
    LDA #$00
    STA CurSec
    INC CurMin
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample37_7A_Bot
@Bot_Dispatch_7A_Bot:
    LDA BufferA+$100, Y
    LSR A
    STA APU_PCM_DAC
    INY
    LDX RxIdx
    LDA RxPhase
    BEQ @Disp_0_7A_Bot
    CMP #$01
    BEQ @Disp_1_7A_Bot
    CMP #$02
    BEQ @Disp_2_7A_Bot
    BIT $00
    NOP
    NOP
    NOP
    NOP
    JMP @Done_Loop_7A_Bot
@Disp_0_7A_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @WaitACK_7A_Bot
@Disp_1_7A_Bot:
    CPX #$FA
    BCS @Disp_1F_7A_Bot
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_L0_7A_Bot
@Disp_1F_7A_Bot:
    BIT $00
    NOP
    NOP
    NOP
    JMP @Lo_Fin_7A_Bot
@Disp_2_7A_Bot:
    CPX #$FA
    BCS @Disp_2F_7A_Bot
    NOP
    NOP
    NOP
    JMP @Hi_L0_7A_Bot
@Disp_2F_7A_Bot:
    BIT $00
    NOP
    JMP @Hi_Fin_7A_Bot
@WaitACK_7A_Bot:
    LDA BufferA+$100, Y
    LSR A
    STA APU_PCM_DAC
    INY
    CPY #254
    BEQ @Exit_ACK_7A_Bot
    LDA REG_FIFO_STAT
    BPL @Got_ACK_7A_Bot
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @WaitACK_7A_Bot
@Exit_ACK_7A_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Tail_254_7A_Bot
@Got_ACK_7A_Bot:
    LDA REG_FIFO_DATA
    INC RxPhase
    BIT $00
    NOP
    NOP
    JMP @Lo_L0_7A_Bot
@Done_Loop_7A_Bot:
    LDA BufferA+$100, Y
    LSR A
    STA APU_PCM_DAC
    INY
    CPY #254
    BEQ @Exit_ACK_7A_Bot
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Done_Loop_7A_Bot
    .align 256
@Sample37_7A_Bot:
    LDA BufferA+$100, Y
    LSR A
    STA APU_PCM_DAC
    LDA CurrentPtr_1
    AND #$0F
    BNE @S37_Skip_7A_Bot
    INC LyricTick_L
    BNE @S37_NoC_7A_Bot
    INC LyricTick_H
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample38_7A_Bot
@S37_Skip_7A_Bot:
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample38_7A_Bot
@S37_NoC_7A_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample38_7A_Bot
@Sample38_7A_Bot:
    LDA BufferA+$100, Y
    LSR A
    STA APU_PCM_DAC
    LDA LyricState
    BNE @S38_Busy_7A_Bot
    LDA LyricTick_L
    CMP NextTick_L
    BNE @S38_NL_7A_Bot
    LDA LyricTick_H
    CMP NextTick_H
    BNE @S38_NH_7A_Bot
    LDA #$09
    STA LyricState
    NOP
    NOP
    INY
@Sample39_7A_Bot:
    LDA BufferA+$100, Y
    LSR A
    STA APU_PCM_DAC
    LDA LyricState
    BEQ @S39_Idle_7A_Bot
    CMP #$09
    BEQ @S39_Com_7A_Bot
    LSR A
    BCC @S39_Rd_7A_Bot
    INC LyricPtr_L
    BNE @S39_NoC_7A_Bot
    INC LyricPtr_H
    NOP
    INY
    JMP @Sample40_7A_Bot
@S38_Busy_7A_Bot:
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample39_7A_Bot
@S38_NL_7A_Bot:
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample39_7A_Bot
@S38_NH_7A_Bot:
    BIT $00
    NOP
    INY
    JMP @Sample39_7A_Bot
@S39_Idle_7A_Bot:
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample40_7A_Bot
@S39_Com_7A_Bot:
    LDA NextBank_L
    STA MMC5_LYRIC_LO
    LDA NextBank_H
    STA MMC5_LYRIC_HI
    BIT $00
    INY
    JMP @Sample40_7A_Bot
@S39_Rd_7A_Bot:
    LDA (LyricPtr_L, X)
    STA LyricFetchByte
    NOP
    NOP
    INY
    JMP @Sample40_7A_Bot
@S39_NoC_7A_Bot:
    NOP
    NOP
    NOP
    INY
    JMP @Sample40_7A_Bot
@Sample40_7A_Bot:
    LDA BufferA+$100, Y
    LSR A
    STA APU_PCM_DAC
    LDA LyricState
    BEQ @S40_Idle_7A_Bot
    LSR A
    BCS @S40_Odd_7A_Bot
    TAX
    LDA LyricFetchByte
    STA NextLyricBuf-1, X
    LDX #$00
    DEC LyricState
    NOP
    INY
    JMP @Bot_Dispatch_7A_Bot
@S40_Idle_7A_Bot:
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Bot_Dispatch_7A_Bot
@S40_Odd_7A_Bot:
    DEC LyricState
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Bot_Dispatch_7A_Bot
    .align 256
@Lo_L0_7A_Bot:
    LDA BufferA+$100, Y
    LSR A
    STA APU_PCM_DAC
    NOP
    LDA REG_FIFO_STAT
    BMI @Lo_EL0_7A_Bot
    LDA REG_FIFO_DATA
    STA BufferB, X
    INX
    LDA REG_FIFO_DATA
    STA BufferB, X
    INX
    INY
@Lo_S0_7A_Bot:
    LDA BufferA+$100, Y
    LSR A
    STA APU_PCM_DAC
    INY
    CPY #250
    BCS @Lo_ToFin0_7A_Bot
    LDA REG_FIFO_STAT
    BMI @Lo_ES0_7A_Bot
    LDA REG_FIFO_DATA
    STA BufferB, X
    INX
    BIT $00
    NOP
    NOP
    NOP
@Lo_L1_7A_Bot:
    LDA BufferA+$100, Y
    LSR A
    STA APU_PCM_DAC
    NOP
    LDA REG_FIFO_STAT
    BMI @Lo_EL1_7A_Bot
    LDA REG_FIFO_DATA
    STA BufferB, X
    INX
    LDA REG_FIFO_DATA
    STA BufferB, X
    INX
    INY
@Lo_S1_7A_Bot:
    LDA BufferA+$100, Y
    LSR A
    STA APU_PCM_DAC
    INY
    CPX #$FA
    BCS @Lo_ToFin1_7A_Bot
    LDA REG_FIFO_STAT
    BMI @Lo_ES1_7A_Bot
    LDA REG_FIFO_DATA
    STA BufferB, X
    INX
    NOP
    NOP
    NOP
    JMP @Lo_L0_7A_Bot
@Lo_EL0_7A_Bot:
    INY
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_S0_7A_Bot
@Lo_ToFin0_7A_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_Fin_7A_Bot
@Lo_ES0_7A_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_L1_7A_Bot
@Lo_EL1_7A_Bot:
    INY
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_S1_7A_Bot
@Lo_ToFin1_7A_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_Fin_7A_Bot
@Lo_ES1_7A_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_L0_7A_Bot
@Lo_Fin_7A_Bot:
    LDA BufferA+$100, Y
    LSR A
    STA APU_PCM_DAC
    INY
    CPY #254
    BEQ @Lo_FEx_7A_Bot
    LDA REG_FIFO_STAT
    BMI @Lo_FEm_7A_Bot
    LDA REG_FIFO_DATA
    STA BufferB, X
    INX
    BEQ @Lo_PDone_7A_Bot
    NOP
    NOP
    JMP @Lo_Fin_7A_Bot
@Lo_PDone_7A_Bot:
    INC RxPhase
    JMP @Hi_L0_7A_Bot
@Lo_FEx_7A_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Tail_254_7A_Bot
@Lo_FEm_7A_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_Fin_7A_Bot
    .align 256
@Hi_L0_7A_Bot:
    LDA BufferA+$100, Y
    LSR A
    STA APU_PCM_DAC
    NOP
    LDA REG_FIFO_STAT
    BMI @Hi_EL0_7A_Bot
    LDA REG_FIFO_DATA
    STA BufferB+$100, X
    INX
    LDA REG_FIFO_DATA
    STA BufferB+$100, X
    INX
    INY
@Hi_S0_7A_Bot:
    LDA BufferA+$100, Y
    LSR A
    STA APU_PCM_DAC
    INY
    CPY #250
    BCS @Hi_ToFin0_7A_Bot
    LDA REG_FIFO_STAT
    BMI @Hi_ES0_7A_Bot
    LDA REG_FIFO_DATA
    STA BufferB+$100, X
    INX
    BIT $00
    NOP
    NOP
    NOP
@Hi_L1_7A_Bot:
    LDA BufferA+$100, Y
    LSR A
    STA APU_PCM_DAC
    NOP
    LDA REG_FIFO_STAT
    BMI @Hi_EL1_7A_Bot
    LDA REG_FIFO_DATA
    STA BufferB+$100, X
    INX
    LDA REG_FIFO_DATA
    STA BufferB+$100, X
    INX
    INY
@Hi_S1_7A_Bot:
    LDA BufferA+$100, Y
    LSR A
    STA APU_PCM_DAC
    INY
    CPX #$FA
    BCS @Hi_ToFin1_7A_Bot
    LDA REG_FIFO_STAT
    BMI @Hi_ES1_7A_Bot
    LDA REG_FIFO_DATA
    STA BufferB+$100, X
    INX
    NOP
    NOP
    NOP
    JMP @Hi_L0_7A_Bot
@Hi_EL0_7A_Bot:
    INY
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_S0_7A_Bot
@Hi_ToFin0_7A_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_Fin_7A_Bot
@Hi_ES0_7A_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_L1_7A_Bot
@Hi_EL1_7A_Bot:
    INY
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_S1_7A_Bot
@Hi_ToFin1_7A_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_Fin_7A_Bot
@Hi_ES1_7A_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_L0_7A_Bot
@Hi_Fin_7A_Bot:
    LDA BufferA+$100, Y
    LSR A
    STA APU_PCM_DAC
    INY
    CPY #254
    BEQ @Hi_FEx_7A_Bot
    LDA REG_FIFO_STAT
    BMI @Hi_FEm_7A_Bot
    LDA REG_FIFO_DATA
    STA BufferB+$100, X
    INX
    BEQ @Hi_PDone_7A_Bot
    NOP
    NOP
    JMP @Hi_Fin_7A_Bot
@Hi_PDone_7A_Bot:
    INC RxPhase
    JMP @Done_Loop_7A_Bot
@Hi_FEx_7A_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Tail_254_7A_Bot
@Hi_FEm_7A_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_Fin_7A_Bot
@Tail_254_7A_Bot:
    LDA BufferA+$100, Y
    LSR A
    STA APU_PCM_DAC
    LDA Track_Chunks_L
    ORA Track_Chunks_H
    ORA Track_Chunks_E
    BNE @NoEOF_7A_Bot
    JMP Go_Next_Track
@NoEOF_7A_Bot:
    LDA JoypadTemp
    AND #$CF
    BNE NTSC_Handle_Btns7A_Bot
    BIT $00
    NOP
    NOP
    NOP
    NOP
    INY
@Tail_255_7A_Bot:
    LDA BufferA+$100, Y
    LSR A
    STA APU_PCM_DAC
    LDA RxPhase
    CMP #$03
    BNE @WaitFIFO_7A_Bot
@FIFO_OK_7A_Bot:
    LDA #$00
    STA RxPhase
    INY
    LDA Bitmode
    CMP #$01
    BEQ @SwitchBit_7A_Bot
    NOP
    NOP
    NOP
    JMP NTSC_Play7B_Top
@SwitchBit_7A_Bot:
    LDA #$40
    STA APU_PCM_DAC
    JMP NTSC_Play8B_Top
@WaitFIFO_7A_Bot:
    LDA RxPhase
    BNE @WF_Check1_7A_Bot
@WF_Ack_7A_Bot:
    INC Entropy
    LDA REG_FIFO_STAT
    BMI @WF_Ack_7A_Bot
    LDA REG_FIFO_DATA
    INC RxPhase
    LDX #$00
@WF_Check1_7A_Bot:
    LDA RxPhase
    CMP #$01
    BNE @WF_Check2_7A_Bot
@WF_Lo_7A_Bot:
    INC Entropy
    LDA REG_FIFO_STAT
    BMI @WF_Lo_7A_Bot
    LDA REG_FIFO_DATA
    STA BufferB, X
    INX
    BNE @WF_Lo_7A_Bot
    INC RxPhase
@WF_Check2_7A_Bot:
    LDA RxPhase
    CMP #$02
    BNE @WF_Done_7A_Bot
@WF_Hi_7A_Bot:
    INC Entropy
    LDA REG_FIFO_STAT
    BMI @WF_Hi_7A_Bot
    LDA REG_FIFO_DATA
    STA BufferB+$100, X
    INX
    BNE @WF_Hi_7A_Bot
    INC RxPhase
@WF_Done_7A_Bot:
    JMP @FIFO_OK_7A_Bot
NTSC_Handle_Btns7A_Bot:
    JMP NTSC_Check_Btns_Shared

NTSC_Play7B_Top:
    LDX #$00
    MAC_TX_PPU BufferB, $2B, 1, DynMin_T_Top, ADDR_MIN_T_TOP
    BIT $00
    NOP
    MAC_TX_PPU BufferB, $D4, 1, DynMin_U_Top, ADDR_MIN_U_TOP
    BIT $00
    NOP
    MAC_TX_PPU BufferB, CMD_F_FRD, 1, DynSec_T_Top, ADDR_SEC_T_TOP
    BIT $00
    NOP
    MAC_TX_PPU BufferB, $35, 1, DynSec_U_Top, ADDR_SEC_U_TOP
    BIT $00
    NOP
    MAC_TX_PPU BufferB, $00, 1, DynMin_T_Bot, ADDR_MIN_T_BOT
    BIT $00
    NOP
    MAC_TX_PPU BufferB, $02, 1, DynMin_U_Bot, ADDR_MIN_U_BOT
    BIT $00
    NOP
    MAC_TX_PPU BufferB, $00, 1, DynSec_T_Bot, ADDR_SEC_T_BOT
    BIT $00
    NOP
    MAC_TX_PPU BufferB, $00, 1, DynSec_U_Bot, ADDR_SEC_U_BOT
    BIT $00
    NOP
    MAC_TX_VAR BufferB, 1, DynMin_T_Top, CurMin, Table_Time_Tens_Top
    BIT $00
    NOP
    MAC_TX_VAR BufferB, 1, DynMin_U_Top, CurMin, Table_Time_Ones_Top
    BIT $00
    NOP
    MAC_TX_VAR BufferB, 1, DynSec_T_Top, CurSec, Table_Time_Tens_Top
    BIT $00
    NOP
    MAC_TX_VAR BufferB, 1, DynSec_U_Top, CurSec, Table_Time_Ones_Top
    BIT $00
    NOP
    MAC_TX_VAR BufferB, 1, DynMin_T_Bot, CurMin, Table_Time_Tens_Bot
    BIT $00
    NOP
    MAC_TX_VAR BufferB, 1, DynMin_U_Bot, CurMin, Table_Time_Ones_Bot
    BIT $00
    NOP
    MAC_TX_VAR BufferB, 1, DynSec_T_Bot, CurSec, Table_Time_Tens_Bot
    BIT $00
    NOP
    MAC_TX_VAR BufferB, 1, DynSec_U_Bot, CurSec, Table_Time_Ones_Bot
    BIT $00
    NOP
    MAC_ADV_PTR_1 BufferB, 1
    BIT $00
    NOP
    MAC_ADV_PTR_2 BufferB, 1
    BIT $00
    NOP
    MAC_DEC_CHUNKS_1 BufferB, 1
    BIT $00
    NOP
    MAC_DEC_CHUNKS_2 BufferB, 1
    BIT $00
    NOP
    MAC_TICK_TIME BufferB, 1
    BIT $00
    NOP
    MAC_JOY_LATCH BufferB, $01, 1
    BIT $00
    NOP
    MAC_JOY_LATCH BufferB, $00, 1
    BIT $00
    NOP
    MAC_JOY_READ BufferB, 1
    BIT $00
    NOP
    MAC_JOY_READ BufferB, 1
    BIT $00
    NOP
    MAC_JOY_READ BufferB, 1
    BIT $00
    NOP
    MAC_JOY_READ BufferB, 1
    BIT $00
    NOP
    MAC_JOY_READ BufferB, 1
    BIT $00
    NOP
    MAC_JOY_READ BufferB, 1
    BIT $00
    NOP
    MAC_JOY_READ BufferB, 1
    BIT $00
    NOP
    MAC_JOY_READ BufferB, 1
    BIT $00
    NOP
    MAC_JOY_EVAL BufferB, 1
    BIT $00
    NOP
    MAC_JOY_SAVE BufferB, 1
    NOP
    JMP @Sample33_7B_Top
    .align 256
@Sample33_7B_Top:
    LDA BufferB, Y
    LSR A
    STA APU_PCM_DAC
    LDA JoypadTemp
    AND #$20
    BNE @DoSel33_7B_Top
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample34_7B_Top
@DoSel33_7B_Top:
    LDX PlayMode
    LDA NTSC_Table_NextMode, X
    STA PlayMode
    LDA #$FF
    STA PlayedCount
    LDX #$00
    BIT $00
    NOP
    INY
@Sample34_7B_Top:
    LDA BufferB, Y
    LSR A
    STA APU_PCM_DAC
    LDA JoypadTemp
    AND #$10
    BNE @DoStart34_7B_Top
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample35_7B_Top
@DoStart34_7B_Top:
    LDA #$01
    STA Bitmode
    STA PlayState
    LDA #TILE_NUM_8_TOP
    STA $5DA9+UI_ROW_OFF
    LDA #TILE_NUM_8_BOT
    STA $5DC9+UI_ROW_OFF
    NOP
    INY
@Sample35_7B_Top:
    LDA BufferB, Y
    LSR A
    STA APU_PCM_DAC
    LDA SubSec_H
    CMP #$A6
    BCS @DoTick35_7B_Top
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample36_7B_Top
@DoTick35_7B_Top:
    LDA SubSec_L
    SBC #$75
    STA SubSec_L
    LDA SubSec_H
    SBC #$A6
    STA SubSec_H
    INC CurSec
    INY
@Sample36_7B_Top:
    LDA BufferB, Y
    LSR A
    STA APU_PCM_DAC
    LDA CurSec
    CMP #60
    BCS @DoMin36_7B_Top
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample37_7B_Top
@DoMin36_7B_Top:
    LDA #$00
    STA CurSec
    INC CurMin
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample37_7B_Top
@WaitACK_7B_Top:
    LDA BufferB, Y
    LSR A
    STA APU_PCM_DAC
    INY
    CPY #254
    BEQ @Exit_ACK_7B_Top
    LDA REG_FIFO_STAT
    BPL @Got_ACK_7B_Top
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @WaitACK_7B_Top
@Exit_ACK_7B_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Tail_254_7B_Top
@Got_ACK_7B_Top:
    LDA REG_FIFO_DATA
    INC RxPhase
    BIT $00
    NOP
    NOP
    JMP @Lo_L0_7B_Top
@Done_Loop_7B_Top:
    LDA BufferB, Y
    LSR A
    STA APU_PCM_DAC
    INY
    CPY #254
    BEQ @Exit_ACK_7B_Top
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Done_Loop_7B_Top
    .align 256
@Sample37_7B_Top:
    LDA BufferB, Y
    LSR A
    STA APU_PCM_DAC
    LDA CurrentPtr_1
    AND #$0F
    BNE @S37_Skip_7B_Top
    INC LyricTick_L
    BNE @S37_NoC_7B_Top
    INC LyricTick_H
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample38_7B_Top
@S37_Skip_7B_Top:
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample38_7B_Top
@S37_NoC_7B_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample38_7B_Top
@Sample38_7B_Top:
    LDA BufferB, Y
    LSR A
    STA APU_PCM_DAC
    LDA LyricState
    BNE @S38_Busy_7B_Top
    LDA LyricTick_L
    CMP NextTick_L
    BNE @S38_NL_7B_Top
    LDA LyricTick_H
    CMP NextTick_H
    BNE @S38_NH_7B_Top
    LDA #$09
    STA LyricState
    NOP
    NOP
    INY
@Sample39_7B_Top:
    LDA BufferB, Y
    LSR A
    STA APU_PCM_DAC
    LDA LyricState
    BEQ @S39_Idle_7B_Top
    CMP #$09
    BEQ @S39_Com_7B_Top
    LSR A
    BCC @S39_Rd_7B_Top
    INC LyricPtr_L
    BNE @S39_NoC_7B_Top
    INC LyricPtr_H
    NOP
    INY
    JMP @Sample40_7B_Top
@S38_Busy_7B_Top:
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample39_7B_Top
@S38_NL_7B_Top:
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample39_7B_Top
@S38_NH_7B_Top:
    BIT $00
    NOP
    INY
    JMP @Sample39_7B_Top
@S39_Idle_7B_Top:
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample40_7B_Top
@S39_Com_7B_Top:
    LDA NextBank_L
    STA MMC5_LYRIC_LO
    LDA NextBank_H
    STA MMC5_LYRIC_HI
    BIT $00
    INY
    JMP @Sample40_7B_Top
@S39_Rd_7B_Top:
    LDA (LyricPtr_L, X)
    STA LyricFetchByte
    NOP
    NOP
    INY
    JMP @Sample40_7B_Top
@S39_NoC_7B_Top:
    NOP
    NOP
    NOP
    INY
    JMP @Sample40_7B_Top
@Sample40_7B_Top:
    LDA BufferB, Y
    LSR A
    STA APU_PCM_DAC
    LDA LyricState
    BEQ @S40_Idle_7B_Top
    LSR A
    BCS @S40_Odd_7B_Top
    TAX
    LDA LyricFetchByte
    STA NextLyricBuf-1, X
    LDX #$00
    DEC LyricState
    NOP
    INY
    JMP @WaitACK_7B_Top
@S40_Idle_7B_Top:
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @WaitACK_7B_Top
@S40_Odd_7B_Top:
    DEC LyricState
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @WaitACK_7B_Top
    .align 256
@Lo_L0_7B_Top:
    LDA BufferB, Y
    LSR A
    STA APU_PCM_DAC
    NOP
    LDA REG_FIFO_STAT
    BMI @Lo_EL0_7B_Top
    LDA REG_FIFO_DATA
    STA BufferA, X
    INX
    LDA REG_FIFO_DATA
    STA BufferA, X
    INX
    INY
@Lo_S0_7B_Top:
    LDA BufferB, Y
    LSR A
    STA APU_PCM_DAC
    INY
    CPY #250
    BCS @Lo_ToFin0_7B_Top
    LDA REG_FIFO_STAT
    BMI @Lo_ES0_7B_Top
    LDA REG_FIFO_DATA
    STA BufferA, X
    INX
    BIT $00
    NOP
    NOP
    NOP
@Lo_L1_7B_Top:
    LDA BufferB, Y
    LSR A
    STA APU_PCM_DAC
    NOP
    LDA REG_FIFO_STAT
    BMI @Lo_EL1_7B_Top
    LDA REG_FIFO_DATA
    STA BufferA, X
    INX
    LDA REG_FIFO_DATA
    STA BufferA, X
    INX
    INY
@Lo_S1_7B_Top:
    LDA BufferB, Y
    LSR A
    STA APU_PCM_DAC
    INY
    CPX #$FA
    BCS @Lo_ToFin1_7B_Top
    LDA REG_FIFO_STAT
    BMI @Lo_ES1_7B_Top
    LDA REG_FIFO_DATA
    STA BufferA, X
    INX
    NOP
    NOP
    NOP
    JMP @Lo_L0_7B_Top
@Lo_EL0_7B_Top:
    INY
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_S0_7B_Top
@Lo_ToFin0_7B_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_Fin_7B_Top
@Lo_ES0_7B_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_L1_7B_Top
@Lo_EL1_7B_Top:
    INY
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_S1_7B_Top
@Lo_ToFin1_7B_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_Fin_7B_Top
@Lo_ES1_7B_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_L0_7B_Top
@Lo_Fin_7B_Top:
    LDA BufferB, Y
    LSR A
    STA APU_PCM_DAC
    INY
    CPY #254
    BEQ @Lo_FEx_7B_Top
    LDA REG_FIFO_STAT
    BMI @Lo_FEm_7B_Top
    LDA REG_FIFO_DATA
    STA BufferA, X
    INX
    BEQ @Lo_PDone_7B_Top
    NOP
    NOP
    JMP @Lo_Fin_7B_Top
@Lo_PDone_7B_Top:
    INC RxPhase
    JMP @Hi_L0_7B_Top
@Lo_FEx_7B_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Tail_254_7B_Top
@Lo_FEm_7B_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_Fin_7B_Top
    .align 256
@Hi_L0_7B_Top:
    LDA BufferB, Y
    LSR A
    STA APU_PCM_DAC
    NOP
    LDA REG_FIFO_STAT
    BMI @Hi_EL0_7B_Top
    LDA REG_FIFO_DATA
    STA BufferA+$100, X
    INX
    LDA REG_FIFO_DATA
    STA BufferA+$100, X
    INX
    INY
@Hi_S0_7B_Top:
    LDA BufferB, Y
    LSR A
    STA APU_PCM_DAC
    INY
    CPY #250
    BCS @Hi_ToFin0_7B_Top
    LDA REG_FIFO_STAT
    BMI @Hi_ES0_7B_Top
    LDA REG_FIFO_DATA
    STA BufferA+$100, X
    INX
    BIT $00
    NOP
    NOP
    NOP
@Hi_L1_7B_Top:
    LDA BufferB, Y
    LSR A
    STA APU_PCM_DAC
    NOP
    LDA REG_FIFO_STAT
    BMI @Hi_EL1_7B_Top
    LDA REG_FIFO_DATA
    STA BufferA+$100, X
    INX
    LDA REG_FIFO_DATA
    STA BufferA+$100, X
    INX
    INY
@Hi_S1_7B_Top:
    LDA BufferB, Y
    LSR A
    STA APU_PCM_DAC
    INY
    CPX #$FA
    BCS @Hi_ToFin1_7B_Top
    LDA REG_FIFO_STAT
    BMI @Hi_ES1_7B_Top
    LDA REG_FIFO_DATA
    STA BufferA+$100, X
    INX
    NOP
    NOP
    NOP
    JMP @Hi_L0_7B_Top
@Hi_EL0_7B_Top:
    INY
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_S0_7B_Top
@Hi_ToFin0_7B_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_Fin_7B_Top
@Hi_ES0_7B_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_L1_7B_Top
@Hi_EL1_7B_Top:
    INY
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_S1_7B_Top
@Hi_ToFin1_7B_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_Fin_7B_Top
@Hi_ES1_7B_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_L0_7B_Top
@Hi_Fin_7B_Top:
    LDA BufferB, Y
    LSR A
    STA APU_PCM_DAC
    INY
    CPY #254
    BEQ @Hi_FEx_7B_Top
    LDA REG_FIFO_STAT
    BMI @Hi_FEm_7B_Top
    LDA REG_FIFO_DATA
    STA BufferA+$100, X
    INX
    BEQ @Hi_PDone_7B_Top
    NOP
    NOP
    JMP @Hi_Fin_7B_Top
@Hi_PDone_7B_Top:
    INC RxPhase
    JMP @Done_Loop_7B_Top
@Hi_FEx_7B_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Tail_254_7B_Top
@Hi_FEm_7B_Top:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_Fin_7B_Top
@Tail_254_7B_Top:
    LDA BufferB, Y
    LSR A
    STA APU_PCM_DAC
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
@Tail_255_7B_Top:
    LDA BufferB, Y
    LSR A
    STA APU_PCM_DAC
    STX RxIdx
    INY
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP NTSC_Play7B_Bot

NTSC_Play7B_Bot:
    LDX #$00
    MAC_PPU_ONLY BufferB+$100, 1, DynMin_T_Top, ADDR_MIN_T_TOP
    BIT $00
    NOP
    MAC_PPU_ONLY BufferB+$100, 1, DynMin_U_Top, ADDR_MIN_U_TOP
    BIT $00
    NOP
    MAC_PPU_ONLY BufferB+$100, 1, DynSec_T_Top, ADDR_SEC_T_TOP
    BIT $00
    NOP
    MAC_PPU_ONLY BufferB+$100, 1, DynSec_U_Top, ADDR_SEC_U_TOP
    BIT $00
    NOP
    MAC_PPU_ONLY BufferB+$100, 1, DynMin_T_Bot, ADDR_MIN_T_BOT
    BIT $00
    NOP
    MAC_PPU_ONLY BufferB+$100, 1, DynMin_U_Bot, ADDR_MIN_U_BOT
    BIT $00
    NOP
    MAC_PPU_ONLY BufferB+$100, 1, DynSec_T_Bot, ADDR_SEC_T_BOT
    BIT $00
    NOP
    MAC_PPU_ONLY BufferB+$100, 1, DynSec_U_Bot, ADDR_SEC_U_BOT
    BIT $00
    NOP
    LDA BufferB+$100, Y
    LSR A
    STA APU_PCM_DAC
    LDX PlayMode
    LDA NTSC_Mode_Top_0, X
    STA $5E29+UI_ROW_OFF
    LDA NTSC_Mode_Bot_0, X
    STA $5E49+UI_ROW_OFF
    LDX #$00
    NOP
    NOP
    INY
    BIT $00
    NOP
    LDA BufferB+$100, Y
    LSR A
    STA APU_PCM_DAC
    LDX PlayMode
    LDA NTSC_Mode_Top_1, X
    STA $5E2A+UI_ROW_OFF
    LDA NTSC_Mode_Bot_1, X
    STA $5E4A+UI_ROW_OFF
    LDX #$00
    NOP
    NOP
    INY
    BIT $00
    NOP
    LDA BufferB+$100, Y
    LSR A
    STA APU_PCM_DAC
    LDX PlayMode
    LDA NTSC_Mode_Top_2, X
    STA $5E2B+UI_ROW_OFF
    LDA NTSC_Mode_Bot_2, X
    STA $5E4B+UI_ROW_OFF
    LDX #$00
    NOP
    NOP
    INY
    BIT $00
    NOP
    LDA BufferB+$100, Y
    LSR A
    STA APU_PCM_DAC
    LDX PlayMode
    LDA NTSC_Mode_Top_3, X
    STA $5E2C+UI_ROW_OFF
    LDA NTSC_Mode_Bot_3, X
    STA $5E4C+UI_ROW_OFF
    LDX #$00
    NOP
    NOP
    INY
    BIT $00
    NOP
    LDA BufferB+$100, Y
    LSR A
    STA APU_PCM_DAC
    LDX PlayMode
    LDA NTSC_Mode_Top_4, X
    STA $5E2D+UI_ROW_OFF
    LDA NTSC_Mode_Bot_4, X
    STA $5E4D+UI_ROW_OFF
    LDX #$00
    NOP
    NOP
    INY
    BIT $00
    NOP
    LDA BufferB+$100, Y
    LSR A
    STA APU_PCM_DAC
    LDX PlayMode
    LDA NTSC_Mode_Top_5, X
    STA $5E2E+UI_ROW_OFF
    LDA NTSC_Mode_Bot_5, X
    STA $5E4E+UI_ROW_OFF
    LDX #$00
    NOP
    NOP
    INY
    BIT $00
    NOP
    LDA BufferB+$100, Y
    LSR A
    STA APU_PCM_DAC
    LDX PlayMode
    LDA NTSC_Mode_Top_6, X
    STA $5E2F+UI_ROW_OFF
    LDA NTSC_Mode_Bot_6, X
    STA $5E4F+UI_ROW_OFF
    LDX #$00
    NOP
    NOP
    INY
    BIT $00
    NOP
    LDA BufferB+$100, Y
    LSR A
    STA APU_PCM_DAC
    LDX PlayMode
    LDA NTSC_Mode_Top_7, X
    STA $5E30+UI_ROW_OFF
    LDA NTSC_Mode_Bot_7, X
    STA $5E50+UI_ROW_OFF
    LDX #$00
    NOP
    NOP
    INY
    BIT $00
    NOP
    MAC_ADV_PTR_1 BufferB+$100, 1
    BIT $00
    NOP
    MAC_ADV_PTR_2 BufferB+$100, 1
    BIT $00
    NOP
    MAC_DEC_CHUNKS_1 BufferB+$100, 1
    BIT $00
    NOP
    MAC_DEC_CHUNKS_2 BufferB+$100, 1
    BIT $00
    NOP
    MAC_TICK_TIME BufferB+$100, 1
    NOP
    JMP @Sample35_7B_Bot
    .align 256
@Sample35_7B_Bot:
    LDA BufferB+$100, Y
    LSR A
    STA APU_PCM_DAC
    LDA SubSec_H
    CMP #$A6
    BCS @DoTick35_7B_Bot
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample36_7B_Bot
@DoTick35_7B_Bot:
    LDA SubSec_L
    SBC #$75
    STA SubSec_L
    LDA SubSec_H
    SBC #$A6
    STA SubSec_H
    INC CurSec
    INY
@Sample36_7B_Bot:
    LDA BufferB+$100, Y
    LSR A
    STA APU_PCM_DAC
    LDA CurSec
    CMP #60
    BCS @DoMin36_7B_Bot
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample37_7B_Bot
@DoMin36_7B_Bot:
    LDA #$00
    STA CurSec
    INC CurMin
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample37_7B_Bot
@Bot_Dispatch_7B_Bot:
    LDA BufferB+$100, Y
    LSR A
    STA APU_PCM_DAC
    INY
    LDX RxIdx
    LDA RxPhase
    BEQ @Disp_0_7B_Bot
    CMP #$01
    BEQ @Disp_1_7B_Bot
    CMP #$02
    BEQ @Disp_2_7B_Bot
    BIT $00
    NOP
    NOP
    NOP
    NOP
    JMP @Done_Loop_7B_Bot
@Disp_0_7B_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @WaitACK_7B_Bot
@Disp_1_7B_Bot:
    CPX #$FA
    BCS @Disp_1F_7B_Bot
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_L0_7B_Bot
@Disp_1F_7B_Bot:
    BIT $00
    NOP
    NOP
    NOP
    JMP @Lo_Fin_7B_Bot
@Disp_2_7B_Bot:
    CPX #$FA
    BCS @Disp_2F_7B_Bot
    NOP
    NOP
    NOP
    JMP @Hi_L0_7B_Bot
@Disp_2F_7B_Bot:
    BIT $00
    NOP
    JMP @Hi_Fin_7B_Bot
@WaitACK_7B_Bot:
    LDA BufferB+$100, Y
    LSR A
    STA APU_PCM_DAC
    INY
    CPY #254
    BEQ @Exit_ACK_7B_Bot
    LDA REG_FIFO_STAT
    BPL @Got_ACK_7B_Bot
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @WaitACK_7B_Bot
@Exit_ACK_7B_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Tail_254_7B_Bot
@Got_ACK_7B_Bot:
    LDA REG_FIFO_DATA
    INC RxPhase
    BIT $00
    NOP
    NOP
    JMP @Lo_L0_7B_Bot
@Done_Loop_7B_Bot:
    LDA BufferB+$100, Y
    LSR A
    STA APU_PCM_DAC
    INY
    CPY #254
    BEQ @Exit_ACK_7B_Bot
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Done_Loop_7B_Bot
    .align 256
@Sample37_7B_Bot:
    LDA BufferB+$100, Y
    LSR A
    STA APU_PCM_DAC
    LDA CurrentPtr_1
    AND #$0F
    BNE @S37_Skip_7B_Bot
    INC LyricTick_L
    BNE @S37_NoC_7B_Bot
    INC LyricTick_H
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample38_7B_Bot
@S37_Skip_7B_Bot:
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample38_7B_Bot
@S37_NoC_7B_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample38_7B_Bot
@Sample38_7B_Bot:
    LDA BufferB+$100, Y
    LSR A
    STA APU_PCM_DAC
    LDA LyricState
    BNE @S38_Busy_7B_Bot
    LDA LyricTick_L
    CMP NextTick_L
    BNE @S38_NL_7B_Bot
    LDA LyricTick_H
    CMP NextTick_H
    BNE @S38_NH_7B_Bot
    LDA #$09
    STA LyricState
    NOP
    NOP
    INY
@Sample39_7B_Bot:
    LDA BufferB+$100, Y
    LSR A
    STA APU_PCM_DAC
    LDA LyricState
    BEQ @S39_Idle_7B_Bot
    CMP #$09
    BEQ @S39_Com_7B_Bot
    LSR A
    BCC @S39_Rd_7B_Bot
    INC LyricPtr_L
    BNE @S39_NoC_7B_Bot
    INC LyricPtr_H
    NOP
    INY
    JMP @Sample40_7B_Bot
@S38_Busy_7B_Bot:
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample39_7B_Bot
@S38_NL_7B_Bot:
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample39_7B_Bot
@S38_NH_7B_Bot:
    BIT $00
    NOP
    INY
    JMP @Sample39_7B_Bot
@S39_Idle_7B_Bot:
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Sample40_7B_Bot
@S39_Com_7B_Bot:
    LDA NextBank_L
    STA MMC5_LYRIC_LO
    LDA NextBank_H
    STA MMC5_LYRIC_HI
    BIT $00
    INY
    JMP @Sample40_7B_Bot
@S39_Rd_7B_Bot:
    LDA (LyricPtr_L, X)
    STA LyricFetchByte
    NOP
    NOP
    INY
    JMP @Sample40_7B_Bot
@S39_NoC_7B_Bot:
    NOP
    NOP
    NOP
    INY
    JMP @Sample40_7B_Bot
@Sample40_7B_Bot:
    LDA BufferB+$100, Y
    LSR A
    STA APU_PCM_DAC
    LDA LyricState
    BEQ @S40_Idle_7B_Bot
    LSR A
    BCS @S40_Odd_7B_Bot
    TAX
    LDA LyricFetchByte
    STA NextLyricBuf-1, X
    LDX #$00
    DEC LyricState
    NOP
    INY
    JMP @Bot_Dispatch_7B_Bot
@S40_Idle_7B_Bot:
    BIT $00
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Bot_Dispatch_7B_Bot
@S40_Odd_7B_Bot:
    DEC LyricState
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    INY
    JMP @Bot_Dispatch_7B_Bot
    .align 256
@Lo_L0_7B_Bot:
    LDA BufferB+$100, Y
    LSR A
    STA APU_PCM_DAC
    NOP
    LDA REG_FIFO_STAT
    BMI @Lo_EL0_7B_Bot
    LDA REG_FIFO_DATA
    STA BufferA, X
    INX
    LDA REG_FIFO_DATA
    STA BufferA, X
    INX
    INY
@Lo_S0_7B_Bot:
    LDA BufferB+$100, Y
    LSR A
    STA APU_PCM_DAC
    INY
    CPY #250
    BCS @Lo_ToFin0_7B_Bot
    LDA REG_FIFO_STAT
    BMI @Lo_ES0_7B_Bot
    LDA REG_FIFO_DATA
    STA BufferA, X
    INX
    BIT $00
    NOP
    NOP
    NOP
@Lo_L1_7B_Bot:
    LDA BufferB+$100, Y
    LSR A
    STA APU_PCM_DAC
    NOP
    LDA REG_FIFO_STAT
    BMI @Lo_EL1_7B_Bot
    LDA REG_FIFO_DATA
    STA BufferA, X
    INX
    LDA REG_FIFO_DATA
    STA BufferA, X
    INX
    INY
@Lo_S1_7B_Bot:
    LDA BufferB+$100, Y
    LSR A
    STA APU_PCM_DAC
    INY
    CPX #$FA
    BCS @Lo_ToFin1_7B_Bot
    LDA REG_FIFO_STAT
    BMI @Lo_ES1_7B_Bot
    LDA REG_FIFO_DATA
    STA BufferA, X
    INX
    NOP
    NOP
    NOP
    JMP @Lo_L0_7B_Bot
@Lo_EL0_7B_Bot:
    INY
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_S0_7B_Bot
@Lo_ToFin0_7B_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_Fin_7B_Bot
@Lo_ES0_7B_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_L1_7B_Bot
@Lo_EL1_7B_Bot:
    INY
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_S1_7B_Bot
@Lo_ToFin1_7B_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_Fin_7B_Bot
@Lo_ES1_7B_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_L0_7B_Bot
@Lo_Fin_7B_Bot:
    LDA BufferB+$100, Y
    LSR A
    STA APU_PCM_DAC
    INY
    CPY #254
    BEQ @Lo_FEx_7B_Bot
    LDA REG_FIFO_STAT
    BMI @Lo_FEm_7B_Bot
    LDA REG_FIFO_DATA
    STA BufferA, X
    INX
    BEQ @Lo_PDone_7B_Bot
    NOP
    NOP
    JMP @Lo_Fin_7B_Bot
@Lo_PDone_7B_Bot:
    INC RxPhase
    JMP @Hi_L0_7B_Bot
@Lo_FEx_7B_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Tail_254_7B_Bot
@Lo_FEm_7B_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Lo_Fin_7B_Bot
    .align 256
@Hi_L0_7B_Bot:
    LDA BufferB+$100, Y
    LSR A
    STA APU_PCM_DAC
    NOP
    LDA REG_FIFO_STAT
    BMI @Hi_EL0_7B_Bot
    LDA REG_FIFO_DATA
    STA BufferA+$100, X
    INX
    LDA REG_FIFO_DATA
    STA BufferA+$100, X
    INX
    INY
@Hi_S0_7B_Bot:
    LDA BufferB+$100, Y
    LSR A
    STA APU_PCM_DAC
    INY
    CPY #250
    BCS @Hi_ToFin0_7B_Bot
    LDA REG_FIFO_STAT
    BMI @Hi_ES0_7B_Bot
    LDA REG_FIFO_DATA
    STA BufferA+$100, X
    INX
    BIT $00
    NOP
    NOP
    NOP
@Hi_L1_7B_Bot:
    LDA BufferB+$100, Y
    LSR A
    STA APU_PCM_DAC
    NOP
    LDA REG_FIFO_STAT
    BMI @Hi_EL1_7B_Bot
    LDA REG_FIFO_DATA
    STA BufferA+$100, X
    INX
    LDA REG_FIFO_DATA
    STA BufferA+$100, X
    INX
    INY
@Hi_S1_7B_Bot:
    LDA BufferB+$100, Y
    LSR A
    STA APU_PCM_DAC
    INY
    CPX #$FA
    BCS @Hi_ToFin1_7B_Bot
    LDA REG_FIFO_STAT
    BMI @Hi_ES1_7B_Bot
    LDA REG_FIFO_DATA
    STA BufferA+$100, X
    INX
    NOP
    NOP
    NOP
    JMP @Hi_L0_7B_Bot
@Hi_EL0_7B_Bot:
    INY
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_S0_7B_Bot
@Hi_ToFin0_7B_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_Fin_7B_Bot
@Hi_ES0_7B_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_L1_7B_Bot
@Hi_EL1_7B_Bot:
    INY
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_S1_7B_Bot
@Hi_ToFin1_7B_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_Fin_7B_Bot
@Hi_ES1_7B_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_L0_7B_Bot
@Hi_Fin_7B_Bot:
    LDA BufferB+$100, Y
    LSR A
    STA APU_PCM_DAC
    INY
    CPY #254
    BEQ @Hi_FEx_7B_Bot
    LDA REG_FIFO_STAT
    BMI @Hi_FEm_7B_Bot
    LDA REG_FIFO_DATA
    STA BufferA+$100, X
    INX
    BEQ @Hi_PDone_7B_Bot
    NOP
    NOP
    JMP @Hi_Fin_7B_Bot
@Hi_PDone_7B_Bot:
    INC RxPhase
    JMP @Done_Loop_7B_Bot
@Hi_FEx_7B_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Tail_254_7B_Bot
@Hi_FEm_7B_Bot:
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    NOP
    JMP @Hi_Fin_7B_Bot
@Tail_254_7B_Bot:
    LDA BufferB+$100, Y
    LSR A
    STA APU_PCM_DAC
    LDA Track_Chunks_L
    ORA Track_Chunks_H
    ORA Track_Chunks_E
    BNE @NoEOF_7B_Bot
    JMP Go_Next_Track
@NoEOF_7B_Bot:
    LDA JoypadTemp
    AND #$CF
    BNE NTSC_Handle_Btns7B_Bot
    BIT $00
    NOP
    NOP
    NOP
    NOP
    INY
@Tail_255_7B_Bot:
    LDA BufferB+$100, Y
    LSR A
    STA APU_PCM_DAC
    LDA RxPhase
    CMP #$03
    BNE @WaitFIFO_7B_Bot
@FIFO_OK_7B_Bot:
    LDA #$00
    STA RxPhase
    INY
    LDA Bitmode
    CMP #$01
    BEQ @SwitchBit_7B_Bot
    NOP
    NOP
    NOP
    JMP NTSC_Play7A_Top
@SwitchBit_7B_Bot:
    LDA #$40
    STA APU_PCM_DAC
    JMP NTSC_Play8A_Top
@WaitFIFO_7B_Bot:
    LDA RxPhase
    BNE @WF_Check1_7B_Bot
@WF_Ack_7B_Bot:
    INC Entropy
    LDA REG_FIFO_STAT
    BMI @WF_Ack_7B_Bot
    LDA REG_FIFO_DATA
    INC RxPhase
    LDX #$00
@WF_Check1_7B_Bot:
    LDA RxPhase
    CMP #$01
    BNE @WF_Check2_7B_Bot
@WF_Lo_7B_Bot:
    INC Entropy
    LDA REG_FIFO_STAT
    BMI @WF_Lo_7B_Bot
    LDA REG_FIFO_DATA
    STA BufferA, X
    INX
    BNE @WF_Lo_7B_Bot
    INC RxPhase
@WF_Check2_7B_Bot:
    LDA RxPhase
    CMP #$02
    BNE @WF_Done_7B_Bot
@WF_Hi_7B_Bot:
    INC Entropy
    LDA REG_FIFO_STAT
    BMI @WF_Hi_7B_Bot
    LDA REG_FIFO_DATA
    STA BufferA+$100, X
    INX
    BNE @WF_Hi_7B_Bot
    INC RxPhase
@WF_Done_7B_Bot:
    JMP @FIFO_OK_7B_Bot
NTSC_Handle_Btns7B_Bot:
    JMP NTSC_Check_Btns_Shared

    .align 256
NTSC_Table_NextMode:
    .byte $01, $02, $03, $04, $00
NTSC_Mode_Top_0:
    .byte STAT_顺序播放_0, STAT_循环播放_0, STAT_单曲播放_0, STAT_单曲循环_0, STAT_随机播放_0
NTSC_Mode_Bot_0:
    .byte STAT_顺序播放_8, STAT_循环播放_8, STAT_单曲播放_8, STAT_单曲循环_8, STAT_随机播放_8
NTSC_Mode_Top_1:
    .byte STAT_顺序播放_1, STAT_循环播放_1, STAT_单曲播放_1, STAT_单曲循环_1, STAT_随机播放_1
NTSC_Mode_Bot_1:
    .byte STAT_顺序播放_9, STAT_循环播放_9, STAT_单曲播放_9, STAT_单曲循环_9, STAT_随机播放_9
NTSC_Mode_Top_2:
    .byte STAT_顺序播放_2, STAT_循环播放_2, STAT_单曲播放_2, STAT_单曲循环_2, STAT_随机播放_2
NTSC_Mode_Bot_2:
    .byte STAT_顺序播放_10, STAT_循环播放_10, STAT_单曲播放_10, STAT_单曲循环_10, STAT_随机播放_10
NTSC_Mode_Top_3:
    .byte STAT_顺序播放_3, STAT_循环播放_3, STAT_单曲播放_3, STAT_单曲循环_3, STAT_随机播放_3
NTSC_Mode_Bot_3:
    .byte STAT_顺序播放_11, STAT_循环播放_11, STAT_单曲播放_11, STAT_单曲循环_11, STAT_随机播放_11
NTSC_Mode_Top_4:
    .byte STAT_顺序播放_4, STAT_循环播放_4, STAT_单曲播放_4, STAT_单曲循环_4, STAT_随机播放_4
NTSC_Mode_Bot_4:
    .byte STAT_顺序播放_12, STAT_循环播放_12, STAT_单曲播放_12, STAT_单曲循环_12, STAT_随机播放_12
NTSC_Mode_Top_5:
    .byte STAT_顺序播放_5, STAT_循环播放_5, STAT_单曲播放_5, STAT_单曲循环_5, STAT_随机播放_5
NTSC_Mode_Bot_5:
    .byte STAT_顺序播放_13, STAT_循环播放_13, STAT_单曲播放_13, STAT_单曲循环_13, STAT_随机播放_13
NTSC_Mode_Top_6:
    .byte STAT_顺序播放_6, STAT_循环播放_6, STAT_单曲播放_6, STAT_单曲循环_6, STAT_随机播放_6
NTSC_Mode_Bot_6:
    .byte STAT_顺序播放_14, STAT_循环播放_14, STAT_单曲播放_14, STAT_单曲循环_14, STAT_随机播放_14
NTSC_Mode_Top_7:
    .byte STAT_顺序播放_7, STAT_循环播放_7, STAT_单曲播放_7, STAT_单曲循环_7, STAT_随机播放_7
NTSC_Mode_Bot_7:
    .byte STAT_顺序播放_15, STAT_循环播放_15, STAT_单曲播放_15, STAT_单曲循环_15, STAT_随机播放_15

NTSC_Check_Btns_Shared:
    LDA JoypadTemp
    AND #$01
    BNE @DoFFwd
    LDA JoypadTemp
    AND #$02
    BNE @DoRewind
    LDA JoypadTemp
    AND #$04
    BNE @DoNext
    LDA JoypadTemp
    AND #$08
    BNE @DoPrev
    LDA JoypadTemp
    AND #$80
    BNE @DoPlayPause
    JMP Ev_Stop
@DoFFwd:      JMP Ev_FFwd
@DoRewind:    JMP Ev_Rewind
@DoNext:      JMP Ev_Next
@DoPrev:      JMP Ev_Prev
@DoPlayPause: JMP Ev_PlayPause
