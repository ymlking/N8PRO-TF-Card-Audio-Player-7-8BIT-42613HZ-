; ==============================================================================
; 极致指令解耦版 (多制式自适应架构)
; ==============================================================================

; --- [新增] 制式差异周期填充宏 ---
; 专用于将 39 周期的 PAL 引擎拉长为 42 周期的 NTSC/Dendy 引擎
    MACRO MAC_PAD_3_CYCLES
        BIT $00     ; 零页 BIT 指令，耗时严格等于 3 个周期，不破坏 A/X/Y 寄存器
    ENDM

; --- 阶段 1：只负责写 PPU 和发送 FIFO 命令 ---
    MACRO MAC_TX_PPU buf, val, is_7bit, zp_char, ppu_addr
        LDA buf, Y
        IF is_7bit == 1
            LSR A
            STA APU_PCM_DAC
            LDA #val
            STA REG_FIFO_DATA
            LDA zp_char
            STA ppu_addr
            NOP
            NOP
            NOP
            NOP
            NOP
            NOP
        ELSE
            STA MMC5_PCM_DAC
            LDA #val
            STA REG_FIFO_DATA
            LDA zp_char
            STA ppu_addr
            NOP
            NOP
            NOP
            NOP
            NOP
            NOP
            NOP
        ENDIF
        INY
    ENDM

; --- 仅写 PPU，不向 FIFO 发命令 (供 Bot 块复用 512B 事务，严格 37 周期) ---
    MACRO MAC_PPU_ONLY buf, is_7bit, zp_char, ppu_addr
        LDA buf, Y
        IF is_7bit == 1
            LSR A
            STA APU_PCM_DAC
            LDA zp_char
            STA ppu_addr
            NOP
            NOP
            NOP
            NOP
            NOP
            NOP
            NOP
            NOP
            NOP
        ELSE
            STA MMC5_PCM_DAC
            LDA zp_char
            STA ppu_addr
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
        ENDIF
        INY
    ENDM

; --- 阶段 2：只负责查表，不写 FIFO，防止破坏 ARM 通信 ---
    MACRO MAC_TX_VAR buf, is_7bit, zp_char, load_var, table_addr
        LDA buf, Y
        IF is_7bit == 1
            LSR A
            STA APU_PCM_DAC
            STX TEMP_ADDR_L
            LDX load_var
            LDA table_addr, X
            STA zp_char
            LDX TEMP_ADDR_L
            NOP
            NOP
            NOP
            BIT $00
        ELSE
            STA MMC5_PCM_DAC
            STX TEMP_ADDR_L
            LDX load_var
            LDA table_addr, X
            STA zp_char
            LDX TEMP_ADDR_L
            NOP
            NOP
            NOP
            NOP
            BIT $00
        ENDIF
        INY
    ENDM

; --- 将 24位 指针加法劈成两半 ---
    MACRO MAC_ADV_PTR_1 buf, is_7bit
        LDA buf, Y
        IF is_7bit == 1
            LSR A
            STA APU_PCM_DAC
            CLC
            LDA CurrentPtr_1
            ADC #$01
            STA CurrentPtr_1
            PHP
            NOP
            NOP
            NOP
            NOP
            NOP
            NOP
        ELSE
            STA MMC5_PCM_DAC
            CLC
            LDA CurrentPtr_1
            ADC #$01
            STA CurrentPtr_1
            PHP
            NOP
            NOP
            NOP
            NOP
            NOP
            NOP
            NOP
        ENDIF
        INY
    ENDM

    MACRO MAC_ADV_PTR_2 buf, is_7bit
        LDA buf, Y
        IF is_7bit == 1
            LSR A
            STA APU_PCM_DAC
            PLP
            LDA CurrentPtr_2
            ADC #$00
            STA CurrentPtr_2
            LDA CurrentPtr_3
            ADC #$00
            STA CurrentPtr_3
            NOP
            BIT $00
        ELSE
            STA MMC5_PCM_DAC
            PLP
            LDA CurrentPtr_2
            ADC #$00
            STA CurrentPtr_2
            LDA CurrentPtr_3
            ADC #$00
            STA CurrentPtr_3
            NOP
            NOP
            BIT $00
        ENDIF
        INY
    ENDM

; --- 将 24位 区块减法劈成两半 ---
    MACRO MAC_DEC_CHUNKS_1 buf, is_7bit
        LDA buf, Y
        IF is_7bit == 1
            LSR A
            STA APU_PCM_DAC
            SEC
            LDA Track_Chunks_L
            SBC #$01
            STA Track_Chunks_L
            PHP
            NOP
            NOP
            NOP
            NOP
            NOP
            NOP
        ELSE
            STA MMC5_PCM_DAC
            SEC
            LDA Track_Chunks_L
            SBC #$01
            STA Track_Chunks_L
            PHP
            NOP
            NOP
            NOP
            NOP
            NOP
            NOP
            NOP
        ENDIF
        INY
    ENDM

    MACRO MAC_DEC_CHUNKS_2 buf, is_7bit
        LDA buf, Y
        IF is_7bit == 1
            LSR A
            STA APU_PCM_DAC
            PLP
            LDA Track_Chunks_H
            SBC #$00
            STA Track_Chunks_H
            LDA Track_Chunks_E
            SBC #$00
            STA Track_Chunks_E
            NOP
            BIT $00
        ELSE
            STA MMC5_PCM_DAC
            PLP
            LDA Track_Chunks_H
            SBC #$00
            STA Track_Chunks_H
            LDA Track_Chunks_E
            SBC #$00
            STA Track_Chunks_E
            NOP
            NOP
            BIT $00
        ENDIF
        INY
    ENDM

; --- 其余手柄与时钟逻辑，全部压入 37 周期界限 ---
    MACRO MAC_TICK_TIME buf, is_7bit
        LDA buf, Y
        IF is_7bit == 1
            LSR A
            STA APU_PCM_DAC
            INC SubSec_H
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
        ELSE
            STA MMC5_PCM_DAC
            INC SubSec_H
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
        ENDIF
        INY
    ENDM

    MACRO MAC_JOY_LATCH buf, val, is_7bit
        LDA buf, Y
        IF is_7bit == 1
            LSR A
            STA APU_PCM_DAC
            LDA #val
            STA $4016
            NOP
            NOP
            NOP
            NOP
            NOP
            NOP
            NOP
            NOP
            BIT $00
        ELSE
            STA MMC5_PCM_DAC
            LDA #val
            STA $4016
            NOP
            NOP
            NOP
            NOP
            NOP
            NOP
            NOP
            NOP
            NOP
            BIT $00
        ENDIF
        INY
    ENDM

    MACRO MAC_JOY_READ buf, is_7bit
        LDA buf, Y
        IF is_7bit == 1
            LSR A
            STA APU_PCM_DAC
            LDA $4016
            LSR A
            ROL JoypadState
            NOP
            NOP
            NOP
            NOP
            NOP
            NOP
            NOP
        ELSE
            STA MMC5_PCM_DAC
            LDA $4016
            LSR A
            ROL JoypadState
            NOP
            NOP
            NOP
            NOP
            NOP
            NOP
            NOP
            NOP
        ENDIF
        INY
    ENDM

    MACRO MAC_JOY_EVAL buf, is_7bit
        LDA buf, Y
        IF is_7bit == 1
            LSR A
            STA APU_PCM_DAC
            LDA JoypadState
            EOR JoypadLast
            AND JoypadState
            STA JoypadTemp
            NOP
            NOP
            NOP
            NOP
            NOP
            BIT $00
        ELSE
            STA MMC5_PCM_DAC
            LDA JoypadState
            EOR JoypadLast
            AND JoypadState
            STA JoypadTemp
            NOP
            NOP
            NOP
            NOP
            NOP
            NOP
            BIT $00
        ENDIF
        INY
    ENDM

    MACRO MAC_JOY_SAVE buf, is_7bit
        LDA buf, Y
        IF is_7bit == 1
            LSR A
            STA APU_PCM_DAC
            LDA JoypadState
            STA JoypadLast
            NOP
            NOP
            NOP
            NOP
            NOP
            NOP
            NOP
            NOP
            BIT $00
        ELSE
            STA MMC5_PCM_DAC
            LDA JoypadState
            STA JoypadLast
            NOP
            NOP
            NOP
            NOP
            NOP
            NOP
            NOP
            NOP
            NOP
            BIT $00
        ENDIF
        INY
    ENDM

    MACRO MAC_CHECK_BTN buf, mask, target_label, is_7bit
        LDA buf, Y
        IF is_7bit == 1
            LSR A
            STA APU_PCM_DAC
            LDA JoypadTemp
            AND #mask
            BEQ +
            JMP target_label
        + :
            NOP
            NOP
            NOP
            NOP
            NOP
            NOP
            NOP
            NOP
            NOP
        ELSE
            STA MMC5_PCM_DAC
            LDA JoypadTemp
            AND #mask
            BEQ +
            JMP target_label
        + :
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
        ENDIF
        INY
    ENDM