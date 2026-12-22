#!/usr/bin/env python3
# -*- coding: utf-8 -*-
import os

def nop(n):
    return "\n".join(["    NOP"] * n)

def pad_cycles(n):
    """生成严格耗时 n 周期的填充指令 (n >= 0, n != 1)"""
    if n <= 0:
        return ""
    lines = []
    if n % 2 == 1:
        lines.append("    BIT $00")
        n -= 3
    if n > 0:
        lines.extend(["    NOP"] * (n // 2))
    return "\n".join(lines)

def gen_mode_tables(region):
    modes = ["顺序播放", "循环播放", "单曲播放", "单曲循环", "随机播放"]
    lines = [
        "    .align 256",
        f"{region}_Table_NextMode:",
        "    .byte $01, $02, $03, $04, $00",
    ]
    for i in range(8):
        vals_top = ", ".join([f"STAT_{m}_{i}" for m in modes])
        vals_bot = ", ".join([f"STAT_{m}_{i+8}" for m in modes])
        lines.append(f"{region}_Mode_Top_{i}:\n    .byte {vals_top}")
        lines.append(f"{region}_Mode_Bot_{i}:\n    .byte {vals_bot}")
    return "\n".join(lines) + "\n"

def gen_page_rx(region, tag, p, buf, pre, dac, obuf_target, next_phase_lbl):
    """生成单页 256B 安全接收引擎 (采用早期 2-采样平滑节奏 L0/S0/L1/S1，零跨页覆写)
      - NTSC : 42 / 42 (0 周期抖动)
      - PAL  : 40 / 38 (±1 周期抖动，均值 39.00)
      - DENDY: 42 / 41 (±0.5 周期抖动，均值 41.50)
    """
    if region == "PAL":
        l_pad   = ""                # 40
        el_pad  = pad_cycles(18)    # 22+18 = 40
        s0_pad  = pad_cycles(5)     # 33+5  = 38
        es0_pad = pad_cycles(12)    # 26+12 = 38
        tf0_pad = pad_cycles(18)    # 20+18 = 38
        s1_pad  = pad_cycles(2)     # 36+2  = 38
        es1_pad = pad_cycles(12)    # 26+12 = 38
        tf1_pad = pad_cycles(18)    # 20+18 = 38
        fin_pad = ""                # 38
        fex_pad = pad_cycles(19)    # 20+19 = 39
        fem_pad = pad_cycles(12)    # 26+12 = 38
    elif region == "DENDY":
        l_pad   = "    NOP"         # 42
        el_pad  = pad_cycles(18)    # 24+18 = 42
        s0_pad  = pad_cycles(8)     # 33+8  = 41
        es0_pad = pad_cycles(15)    # 26+15 = 41
        tf0_pad = pad_cycles(21)    # 20+21 = 41
        s1_pad  = pad_cycles(5)     # 36+5  = 41
        es1_pad = pad_cycles(15)    # 26+15 = 41
        tf1_pad = pad_cycles(21)    # 20+21 = 41
        fin_pad = pad_cycles(3)     # 38+3  = 41
        fex_pad = pad_cycles(21)    # 20+21 = 41
        fem_pad = pad_cycles(15)    # 26+15 = 41
    else:  # NTSC (全路径严格 42 周期)
        l_pad   = "    NOP"         # 42
        el_pad  = pad_cycles(18)    # 24+18 = 42
        s0_pad  = pad_cycles(9)     # 33+9  = 42
        es0_pad = pad_cycles(16)    # 26+16 = 42
        tf0_pad = pad_cycles(22)    # 20+22 = 42
        s1_pad  = pad_cycles(6)     # 36+6  = 42
        es1_pad = pad_cycles(16)    # 26+16 = 42
        tf1_pad = pad_cycles(22)    # 20+22 = 42
        fin_pad = pad_cycles(4)     # 38+4  = 42
        fex_pad = pad_cycles(22)    # 20+22 = 42
        fem_pad = pad_cycles(16)    # 26+16 = 42

    return f"""    .align 256
@{p}_L0_{tag}:
    LDA {buf}, Y
    {pre}
    STA {dac}
{l_pad}
    LDA REG_FIFO_STAT
    BMI @{p}_EL0_{tag}
    LDA REG_FIFO_DATA
    STA {obuf_target}, X
    INX
    LDA REG_FIFO_DATA
    STA {obuf_target}, X
    INX
    INY
@{p}_S0_{tag}:
    LDA {buf}, Y
    {pre}
    STA {dac}
    INY
    CPY #250
    BCS @{p}_ToFin0_{tag}
    LDA REG_FIFO_STAT
    BMI @{p}_ES0_{tag}
    LDA REG_FIFO_DATA
    STA {obuf_target}, X
    INX
{s0_pad}
@{p}_L1_{tag}:
    LDA {buf}, Y
    {pre}
    STA {dac}
{l_pad}
    LDA REG_FIFO_STAT
    BMI @{p}_EL1_{tag}
    LDA REG_FIFO_DATA
    STA {obuf_target}, X
    INX
    LDA REG_FIFO_DATA
    STA {obuf_target}, X
    INX
    INY
@{p}_S1_{tag}:
    LDA {buf}, Y
    {pre}
    STA {dac}
    INY
    CPX #$FA
    BCS @{p}_ToFin1_{tag}
    LDA REG_FIFO_STAT
    BMI @{p}_ES1_{tag}
    LDA REG_FIFO_DATA
    STA {obuf_target}, X
    INX
{s1_pad}
    JMP @{p}_L0_{tag}
@{p}_EL0_{tag}:
    INY
{el_pad}
    JMP @{p}_S0_{tag}
@{p}_ToFin0_{tag}:
{tf0_pad}
    JMP @{p}_Fin_{tag}
@{p}_ES0_{tag}:
{es0_pad}
    JMP @{p}_L1_{tag}
@{p}_EL1_{tag}:
    INY
{el_pad}
    JMP @{p}_S1_{tag}
@{p}_ToFin1_{tag}:
{tf1_pad}
    JMP @{p}_Fin_{tag}
@{p}_ES1_{tag}:
{es1_pad}
    JMP @{p}_L0_{tag}
@{p}_Fin_{tag}:
    LDA {buf}, Y
    {pre}
    STA {dac}
    INY
    CPY #254
    BEQ @{p}_FEx_{tag}
    LDA REG_FIFO_STAT
    BMI @{p}_FEm_{tag}
    LDA REG_FIFO_DATA
    STA {obuf_target}, X
    INX
    BEQ @{p}_PDone_{tag}
{fin_pad}
    JMP @{p}_Fin_{tag}
@{p}_PDone_{tag}:
    INC RxPhase
    JMP {next_phase_lbl}
@{p}_FEx_{tag}:
{fex_pad}
    JMP @Tail_254_{tag}
@{p}_FEm_{tag}:
{fem_pad}
    JMP @{p}_Fin_{tag}"""

def gen_block(region, mode_bit, ch, half, buf, obuf_lo, next_lbl, other_next_lbl):
    is7 = 1 if mode_bit == 7 else 0
    tag = f"{mode_bit}{ch}_{half}"
    dac = "APU_PCM_DAC" if is7 else "MMC5_PCM_DAC"
    pre = "LSR A" if is7 else "NOP"
    obuf_hi = f"{obuf_lo}+$100"

    new_bit = "$01" if is7 else "$02"
    new_t_top = "TILE_NUM_8_TOP" if is7 else "TILE_NUM_7_TOP"
    new_t_bot = "TILE_NUM_8_BOT" if is7 else "TILE_NUM_7_BOT"
    park_val = "$40" if is7 else "$80"

    if region == "DENDY":
        # 实测校准：每 512 采样共扣减 46 周期 (消除 43c 尖峰，全路径落在 41-42c)，对齐 NTSC 2999.37Hz
        pad_ppu = ["    NOP\n    NOP"] * 8
        pad_var = ["    NOP\n    NOP"] * 3 + ["    BIT $00\n    NOP"] * 5
        pad_mid = ["    BIT $00\n    NOP"] * 16
        s32_pad = "    NOP\n"
    elif region == "NTSC":
        pad_ppu = ["    BIT $00\n    NOP"] * 8
        pad_var = ["    BIT $00\n    NOP"] * 8
        pad_mid = ["    BIT $00\n    NOP"] * 16
        s32_pad = "    NOP\n"
    else:  # PAL
        pad_ppu = [""] + ["    NOP"] * 7
        pad_var = ["    NOP"] * 8
        pad_mid = ["    NOP"] * 16
        s32_pad = ""

    out = [f"{region}_Play{tag}:\n    LDX #$00"]

    # Sample 0..7: Top 发送 512B CMD_F_FRD + 写 PPU；Bot 仅写 PPU 不发 FIFO 命令
    ppu_args = [
        ("$2B",       "DynMin_T_Top", "ADDR_MIN_T_TOP"),
        ("$D4",       "DynMin_U_Top", "ADDR_MIN_U_TOP"),
        ("CMD_F_FRD", "DynSec_T_Top", "ADDR_SEC_T_TOP"),
        ("$35",       "DynSec_U_Top", "ADDR_SEC_U_TOP"),
        ("$00",       "DynMin_T_Bot", "ADDR_MIN_T_BOT"),
        ("$02",       "DynMin_U_Bot", "ADDR_MIN_U_BOT"),  # 512 字节 ($00000200)
        ("$00",       "DynSec_T_Bot", "ADDR_SEC_T_BOT"),
        ("$00",       "DynSec_U_Bot", "ADDR_SEC_U_BOT"),
    ]
    for (val, zv, addr), p in zip(ppu_args, pad_ppu):
        if half == "Top":
            out.append(f"    MAC_TX_PPU {buf}, {val}, {is7}, {zv}, {addr}")
        else:
            out.append(f"    MAC_PPU_ONLY {buf}, {is7}, {zv}, {addr}")
        if p:
            out.append(p)

    # Sample 8..15
    if half == "Top":
        var_args = [
            ("DynMin_T_Top", "CurMin", "Table_Time_Tens_Top"),
            ("DynMin_U_Top", "CurMin", "Table_Time_Ones_Top"),
            ("DynSec_T_Top", "CurSec", "Table_Time_Tens_Top"),
            ("DynSec_U_Top", "CurSec", "Table_Time_Ones_Top"),
            ("DynMin_T_Bot", "CurMin", "Table_Time_Tens_Bot"),
            ("DynMin_U_Bot", "CurMin", "Table_Time_Ones_Bot"),
            ("DynSec_T_Bot", "CurSec", "Table_Time_Tens_Bot"),
            ("DynSec_U_Bot", "CurSec", "Table_Time_Ones_Bot"),
        ]
        for (zv, cv, tbl), p in zip(var_args, pad_var):
            out.append(f"    MAC_TX_VAR {buf}, {is7}, {zv}, {cv}, {tbl}\n{p}")
    else:
        for i, p in enumerate(pad_var):
            addr_t = f"${0x5E29 + i:04X}+UI_ROW_OFF"
            addr_b = f"${0x5E49 + i:04X}+UI_ROW_OFF"
            out.append(f"""    LDA {buf}, Y
    {pre}
    STA {dac}
    LDX PlayMode
    LDA {region}_Mode_Top_{i}, X
    STA {addr_t}
    LDA {region}_Mode_Bot_{i}, X
    STA {addr_b}
    LDX #$00
    NOP
    NOP
    INY
{p}""")

    # Sample 16..32 (Top 含手柄轮询，Bot 省去手柄轮询直接跳到跳秒/跳分)
    core_mid = [
        f"MAC_ADV_PTR_1 {buf}, {is7}",
        f"MAC_ADV_PTR_2 {buf}, {is7}",
        f"MAC_DEC_CHUNKS_1 {buf}, {is7}",
        f"MAC_DEC_CHUNKS_2 {buf}, {is7}",
        f"MAC_TICK_TIME {buf}, {is7}",
    ]
    if half == "Top":
        joy_mid = [
            f"MAC_JOY_LATCH {buf}, $01, {is7}",
            f"MAC_JOY_LATCH {buf}, $00, {is7}",
        ] + [f"MAC_JOY_READ {buf}, {is7}"] * 8 + [
            f"MAC_JOY_EVAL {buf}, {is7}",
        ]
        for m, p in zip(core_mid + joy_mid, pad_mid):
            out.append(f"    {m}\n{p}")
        out.append(f"    MAC_JOY_SAVE {buf}, {is7}")
        out.append(f"{s32_pad}    JMP @Sample33_{tag}\n    .align 256")
    else:
        for m, p in zip(core_mid[:4], pad_mid[:4]):
            out.append(f"    {m}\n{p}")
        out.append(f"    {core_mid[4]}")
        out.append(f"{s32_pad}    JMP @Sample35_{tag}\n    .align 256")

    # 同页紧凑打包：Sample 33..36 + (Bot_Dispatch) + WaitACK + Done_Loop
    if region in ("DENDY", "NTSC"):
        s33_no_pad = nop(10)
        s33_do_pad = "    BIT $00\n    NOP"
        s34_no_pad = nop(10)
        s34_do_pad = "    NOP\n"
        s35_no_pad = "    BIT $00\n" + nop(8)
        s36_no_pad = "    BIT $00\n" + nop(8)
        d0_p = pad_cycles(18)
        d1_l, d1_f = pad_cycles(10), pad_cycles(9)
        d2_l, d2_f = pad_cycles(6), pad_cycles(5)
        d3_p = pad_cycles(11)
        wa_emp, wa_ext, wa_got = pad_cycles(17), pad_cycles(22), pad_cycles(7)
        dn_lp = pad_cycles(23)
    else:  # PAL (实测校准：每 512 采样共扣减 22 周期，对齐 NTSC 2999.37Hz)
        s33_no_pad = nop(8)                         # 38c (-1)
        s33_do_pad = "    NOP"
        s34_no_pad = "    BIT $00\n" + nop(7)       # 38c (-1)
        s34_do_pad = ""
        s35_no_pad = "    BIT $00\n" + nop(7)       # 39c (-2, Top+Bot 共 -4)
        s36_no_pad = "    BIT $00\n" + nop(7)       # 39c (-2, Top+Bot 共 -4)
        d0_p = pad_cycles(15)
        d1_l, d1_f = pad_cycles(7), pad_cycles(6)
        d2_l, d2_f = pad_cycles(3), pad_cycles(2)
        d3_p = pad_cycles(8)
        wa_emp, wa_ext, wa_got = pad_cycles(14), pad_cycles(19), pad_cycles(4)
        dn_lp = pad_cycles(20)

    if half == "Top":
        out.append(f"""@Sample33_{tag}:
    LDA {buf}, Y
    {pre}
    STA {dac}
    LDA JoypadTemp
    AND #$20
    BNE @DoSel33_{tag}
{s33_no_pad}
    INY
    JMP @Sample34_{tag}
@DoSel33_{tag}:
    LDX PlayMode
    LDA {region}_Table_NextMode, X
    STA PlayMode
    LDA #$FF
    STA PlayedCount
    LDX #$00
{s33_do_pad}
    INY
@Sample34_{tag}:
    LDA {buf}, Y
    {pre}
    STA {dac}
    LDA JoypadTemp
    AND #$10
    BNE @DoStart34_{tag}
{s34_no_pad}
    INY
    JMP @Sample35_{tag}
@DoStart34_{tag}:
    LDA #{new_bit}
    STA Bitmode
    STA PlayState
    LDA #{new_t_top}
    STA $5DA9+UI_ROW_OFF
    LDA #{new_t_bot}
    STA $5DC9+UI_ROW_OFF
{s34_do_pad}    INY""")

    out.append(f"""@Sample35_{tag}:
    LDA {buf}, Y
    {pre}
    STA {dac}
    LDA SubSec_H
    CMP #$A6
    BCS @DoTick35_{tag}
{s35_no_pad}
    INY
    JMP @Sample36_{tag}
@DoTick35_{tag}:
    LDA SubSec_L
    SBC #$75
    STA SubSec_L
    LDA SubSec_H
    SBC #$A6
    STA SubSec_H
    INC CurSec
    INY
@Sample36_{tag}:
    LDA {buf}, Y
    {pre}
    STA {dac}
    LDA CurSec
    CMP #60
    BCS @DoMin36_{tag}
{s36_no_pad}
    INY
    JMP @Sample37_{tag}
@DoMin36_{tag}:
    LDA #$00
    STA CurSec
    INC CurMin
{nop(4)}
    INY
    JMP @Sample37_{tag}""")

    if half == "Bot":
        out.append(f"""@Bot_Dispatch_{tag}:
    LDA {buf}, Y
    {pre}
    STA {dac}
    INY
    LDX RxIdx
    LDA RxPhase
    BEQ @Disp_0_{tag}
    CMP #$01
    BEQ @Disp_1_{tag}
    CMP #$02
    BEQ @Disp_2_{tag}
{d3_p}
    JMP @Done_Loop_{tag}
@Disp_0_{tag}:
{d0_p}
    JMP @WaitACK_{tag}
@Disp_1_{tag}:
    CPX #$FA
    BCS @Disp_1F_{tag}
{d1_l}
    JMP @Lo_L0_{tag}
@Disp_1F_{tag}:
{d1_f}
    JMP @Lo_Fin_{tag}
@Disp_2_{tag}:
    CPX #$FA
    BCS @Disp_2F_{tag}
{d2_l}
    JMP @Hi_L0_{tag}
@Disp_2F_{tag}:
{d2_f}
    JMP @Hi_Fin_{tag}""")

    out.append(f"""@WaitACK_{tag}:
    LDA {buf}, Y
    {pre}
    STA {dac}
    INY
    CPY #254
    BEQ @Exit_ACK_{tag}
    LDA REG_FIFO_STAT
    BPL @Got_ACK_{tag}
{wa_emp}
    JMP @WaitACK_{tag}
@Exit_ACK_{tag}:
{wa_ext}
    JMP @Tail_254_{tag}
@Got_ACK_{tag}:
    LDA REG_FIFO_DATA
    INC RxPhase
{wa_got}
    JMP @Lo_L0_{tag}
@Done_Loop_{tag}:
    LDA {buf}, Y
    {pre}
    STA {dac}
    INY
    CPY #254
    BEQ @Exit_ACK_{tag}
{dn_lp}
    JMP @Done_Loop_{tag}
    .align 256""")

    # 96.12ms 歌词等周期状态机 (246B 独占一页)
    if region in ("DENDY", "NTSC"):
        s37_skip = "    BIT $00\n" + nop(8)
        s37_noc  = nop(6)
        s37_car  = nop(4)
        s38_busy = "    BIT $00\n" + nop(9)
        s38_nl   = "    BIT $00\n" + nop(5)
        s38_nh   = "    BIT $00\n    NOP"
        s38_hit  = nop(2)
        s39_idle = "    BIT $00\n" + nop(9)
        s39_com  = "    BIT $00"
        s39_rd   = nop(2)
        s39_noc  = nop(3)
        s39_car  = "    NOP"
        s40_idle = "    BIT $00\n" + nop(9)
        s40_odd  = nop(6)
        s40_evn  = "    NOP"
    else:  # PAL (全部压回 39 周期，Top+Bot 共 -8)
        s37_skip = nop(8)
        s37_noc  = "    BIT $00\n" + nop(3)
        s37_car  = "    BIT $00\n    NOP"
        s38_busy = nop(9)
        s38_nl   = nop(5)
        s38_nh   = "    NOP"
        s38_hit  = ""
        s39_idle = nop(9)
        s39_com  = ""
        s39_rd   = ""
        s39_noc  = "    BIT $00"
        s39_car  = ""
        s40_idle = nop(9)
        s40_odd  = "    BIT $00\n" + nop(3)
        s40_evn  = ""

    s40_next = f"@WaitACK_{tag}" if half == "Top" else f"@Bot_Dispatch_{tag}"
    out.append(f"""@Sample37_{tag}:
    LDA {buf}, Y
    {pre}
    STA {dac}
    LDA CurrentPtr_1
    AND #$0F
    BNE @S37_Skip_{tag}
    INC LyricTick_L
    BNE @S37_NoC_{tag}
    INC LyricTick_H
{s37_car}
    INY
    JMP @Sample38_{tag}
@S37_Skip_{tag}:
{s37_skip}
    INY
    JMP @Sample38_{tag}
@S37_NoC_{tag}:
{s37_noc}
    INY
    JMP @Sample38_{tag}
@Sample38_{tag}:
    LDA {buf}, Y
    {pre}
    STA {dac}
    LDA LyricState
    BNE @S38_Busy_{tag}
    LDA LyricTick_L
    CMP NextTick_L
    BNE @S38_NL_{tag}
    LDA LyricTick_H
    CMP NextTick_H
    BNE @S38_NH_{tag}
    LDA #$09
    STA LyricState
{s38_hit}
    INY
@Sample39_{tag}:
    LDA {buf}, Y
    {pre}
    STA {dac}
    LDA LyricState
    BEQ @S39_Idle_{tag}
    CMP #$09
    BEQ @S39_Com_{tag}
    LSR A
    BCC @S39_Rd_{tag}
    INC LyricPtr_L
    BNE @S39_NoC_{tag}
    INC LyricPtr_H
{s39_car}
    INY
    JMP @Sample40_{tag}
@S38_Busy_{tag}:
{s38_busy}
    INY
    JMP @Sample39_{tag}
@S38_NL_{tag}:
{s38_nl}
    INY
    JMP @Sample39_{tag}
@S38_NH_{tag}:
{s38_nh}
    INY
    JMP @Sample39_{tag}
@S39_Idle_{tag}:
{s39_idle}
    INY
    JMP @Sample40_{tag}
@S39_Com_{tag}:
    LDA NextBank_L
    STA MMC5_LYRIC_LO
    LDA NextBank_H
    STA MMC5_LYRIC_HI
{s39_com}
    INY
    JMP @Sample40_{tag}
@S39_Rd_{tag}:
    LDA (LyricPtr_L, X)
    STA LyricFetchByte
{s39_rd}
    INY
    JMP @Sample40_{tag}
@S39_NoC_{tag}:
{s39_noc}
    INY
    JMP @Sample40_{tag}
@Sample40_{tag}:
    LDA {buf}, Y
    {pre}
    STA {dac}
    LDA LyricState
    BEQ @S40_Idle_{tag}
    LSR A
    BCS @S40_Odd_{tag}
    TAX
    LDA LyricFetchByte
    STA NextLyricBuf-1, X
    LDX #$00
    DEC LyricState
{s40_evn}
    INY
    JMP {s40_next}
@S40_Idle_{tag}:
{s40_idle}
    INY
    JMP {s40_next}
@S40_Odd_{tag}:
    DEC LyricState
{s40_odd}
    INY
    JMP {s40_next}""")

    # 低 256B 与高 256B 平滑 2-采样接收页
    out.append(gen_page_rx(region, tag, "Lo", buf, pre, dac, obuf_lo, f"@Hi_L0_{tag}"))
    out.append(gen_page_rx(region, tag, "Hi", buf, pre, dac, obuf_hi, f"@Done_Loop_{tag}"))

    # 尾部结算：Top 无阻塞交棒给 Bot；Bot 统一判 EOF / 按键 / 512B 完备性 / 7-8Bit 热切换
    if half == "Top":
        if region == "PAL":
            t254_p = pad_cycles(26)   # 38c (-1)
            t255_p = pad_cycles(18)   # 38c (-1)
        else:
            t254_p = pad_cycles(30)
            t255_p = pad_cycles(22)
        out.append(f"""@Tail_254_{tag}:
    LDA {buf}, Y
    {pre}
    STA {dac}
{t254_p}
    INY
@Tail_255_{tag}:
    LDA {buf}, Y
    {pre}
    STA {dac}
    STX RxIdx
    INY
{t255_p}
    JMP {next_lbl}
""")
    else:  # Bot
        if region == "PAL":
            t254_p = pad_cycles(7)    # 38c (-1)
            f_ok_p = pad_cycles(2)    # 38c (-1)
        else:  # NTSC / DENDY (31 + 11 = 42c)
            t254_p = pad_cycles(11)
            f_ok_p = pad_cycles(6)
        out.append(f"""@Tail_254_{tag}:
    LDA {buf}, Y
    {pre}
    STA {dac}
    LDA Track_Chunks_L
    ORA Track_Chunks_H
    ORA Track_Chunks_E
    BNE @NoEOF_{tag}
    JMP Go_Next_Track
@NoEOF_{tag}:
    LDA JoypadTemp
    AND #$CF
    BNE {region}_Handle_Btns{tag}
{t254_p}
    INY
@Tail_255_{tag}:
    LDA {buf}, Y
    {pre}
    STA {dac}
    LDA RxPhase
    CMP #$03
    BNE @WaitFIFO_{tag}
@FIFO_OK_{tag}:
    LDA #$00
    STA RxPhase
    INY
    LDA Bitmode
    CMP #{new_bit}
    BEQ @SwitchBit_{tag}
{f_ok_p}
    JMP {next_lbl}
@SwitchBit_{tag}:
    LDA #{park_val}
    STA {dac}
    JMP {other_next_lbl}
@WaitFIFO_{tag}:
    LDA RxPhase
    BNE @WF_Check1_{tag}
@WF_Ack_{tag}:
    INC Entropy
    LDA REG_FIFO_STAT
    BMI @WF_Ack_{tag}
    LDA REG_FIFO_DATA
    INC RxPhase
    LDX #$00
@WF_Check1_{tag}:
    LDA RxPhase
    CMP #$01
    BNE @WF_Check2_{tag}
@WF_Lo_{tag}:
    INC Entropy
    LDA REG_FIFO_STAT
    BMI @WF_Lo_{tag}
    LDA REG_FIFO_DATA
    STA {obuf_lo}, X
    INX
    BNE @WF_Lo_{tag}
    INC RxPhase
@WF_Check2_{tag}:
    LDA RxPhase
    CMP #$02
    BNE @WF_Done_{tag}
@WF_Hi_{tag}:
    INC Entropy
    LDA REG_FIFO_STAT
    BMI @WF_Hi_{tag}
    LDA REG_FIFO_DATA
    STA {obuf_hi}, X
    INX
    BNE @WF_Hi_{tag}
    INC RxPhase
@WF_Done_{tag}:
    JMP @FIFO_OK_{tag}
{region}_Handle_Btns{tag}:
    JMP {region}_Check_Btns_Shared
""")
    return "\n".join(out)

def gen_btns_shared(region):
    return f"""{region}_Check_Btns_Shared:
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
"""

def build_all():
    base_dir = os.path.dirname(os.path.abspath(__file__))
    out_dir = os.path.join(base_dir, "src") if os.path.isdir(os.path.join(base_dir, "src")) else base_dir
    targets = [
        ("DENDY", "pcm_engine_dendy.asm"),
        ("NTSC",  "pcm_engine_ntsc.asm"),
        ("PAL",   "pcm_engine_pal.asm"),
    ]
    for region, fname in targets:
        blocks = [
            (8, "A", "Top", "BufferA",      "BufferB", f"{region}_Play8A_Bot", f"{region}_Play7A_Bot"),
            (8, "A", "Bot", "BufferA+$100", "BufferB", f"{region}_Play8B_Top", f"{region}_Play7B_Top"),
            (8, "B", "Top", "BufferB",      "BufferA", f"{region}_Play8B_Bot", f"{region}_Play7B_Bot"),
            (8, "B", "Bot", "BufferB+$100", "BufferA", f"{region}_Play8A_Top", f"{region}_Play7A_Top"),
            (7, "A", "Top", "BufferA",      "BufferB", f"{region}_Play7A_Bot", f"{region}_Play8A_Bot"),
            (7, "A", "Bot", "BufferA+$100", "BufferB", f"{region}_Play7B_Top", f"{region}_Play8B_Top"),
            (7, "B", "Top", "BufferB",      "BufferA", f"{region}_Play7B_Bot", f"{region}_Play8B_Bot"),
            (7, "B", "Bot", "BufferB+$100", "BufferA", f"{region}_Play7A_Top", f"{region}_Play8A_Top"),
        ]
        content = (
            [gen_block(region, *b) for b in blocks]
            + [gen_mode_tables(region)]
            + [gen_btns_shared(region)]
        )
        path = os.path.join(out_dir, fname)
        with open(path, "w", encoding="utf-8") as f:
            f.write("\n".join(content))
        print(f"[OK] 已生成三制式校准版平滑真双512B引擎: {path}")

if __name__ == "__main__":
    build_all()