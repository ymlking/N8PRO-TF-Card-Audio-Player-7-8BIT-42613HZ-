#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
自动修复 map_005.sv 在 Dendy 下的歌词/底部闪烁问题：
1. $5131/$5132 改走 Dendy M2 滤波器 (xram_wr_tick) + VBlank 双缓冲提交
2. 移除 negedge cpu.m2 中原有的 $5131/$5132 异步写入与复位
3. 独立加固 lyric_row_lat 采样 (同步 ppu.oe + 60~80ns 稳定窗口 + 两拍防抖 + VBlank 清零)
"""

import os
import shutil
import sys


PATCHES = [
    (
        "1. 歌词寄存器增加 Dendy 滤波与 VBlank 双缓冲",
        """    // Lyric partition registers ($5131 low latch, $5132 bit7=enable & bit4:0=high commit)
    reg [7:0]lyric_lo_lat;
    reg [12:0]lyric_bank;
    reg lyric_en;""",
        """    // Lyric partition registers ($5131 low latch, $5132 bit7=enable & bit4:0=high commit)
    reg [7:0]  lyric_lo_lat;
    reg [12:0] lyric_bank;
    reg        lyric_en;
    reg [12:0] lyric_bank_pend;
    reg        lyric_en_pend;
    reg [1:0]  in_frame_sync;

    always @(posedge mai.clk) begin
        if (mai.map_rst) begin
            lyric_lo_lat    <= 8'd0;
            lyric_bank      <= 13'd0;
            lyric_en        <= 1'b0;
            lyric_bank_pend <= 13'd0;
            lyric_en_pend   <= 1'b0;
            in_frame_sync   <= 2'b00;
        end else begin
            in_frame_sync <= {in_frame_sync[0], in_frame};

            if (xram_wr_tick && !cpu_rw_lat) begin
                if (cpu_addr_lat == 16'h5131)
                    lyric_lo_lat <= cpu_data_lat;
                if (cpu_addr_lat == 16'h5132) begin
                    lyric_en_pend   <= cpu_data_lat[7];
                    lyric_bank_pend <= {cpu_data_lat[4:0], lyric_lo_lat};
                end
            end

            // VBlank 或关屏初始化期间原子提交，消除播歌切词撞扫描行撕裂
            if (!in_frame_sync[1]) begin
                lyric_en   <= lyric_en_pend;
                lyric_bank <= lyric_bank_pend;
            end
        end
    end""",
    ),
    (
        "2. 移除 negedge cpu.m2 复位中的旧歌词寄存器赋值",
        """        sprite_mode     <= 0;
        bgr_on          <= 0;

        lyric_lo_lat    <= 8'd0;
        lyric_bank      <= 13'd0;
        lyric_en        <= 1'b0;
    end""",
        """        sprite_mode     <= 0;
        bgr_on          <= 0;
    end""",
    ),
    (
        "3. 移除 negedge cpu.m2 中的旧 $5131/$5132 写入",
        """        if(!cpu.rw & cpu_addr_lat[15:0] == 16'h5130)chr_hi[1:0] <= cpu.data[1:0];
        if(!cpu.rw & cpu_addr_lat[15:0] == 16'h5131)lyric_lo_lat[7:0] <= cpu.data[7:0];
        if(!cpu.rw & cpu_addr_lat[15:0] == 16'h5132){lyric_en, lyric_bank[12:0]} <= {cpu.data[7], cpu.data[4:0], lyric_lo_lat[7:0]};
        if(!cpu.rw & cpu_addr_lat[15:0] == 16'h5200)split_mode[7:0] <= cpu.data[7:0];""",
        """        if(!cpu.rw & cpu_addr_lat[15:0] == 16'h5130)chr_hi[1:0] <= cpu.data[1:0];
        if(!cpu.rw & cpu_addr_lat[15:0] == 16'h5200)split_mode[7:0] <= cpu.data[7:0];""",
    ),
    (
        "4. 拆分并加固 lyric_row_lat 采样窗口与地址防抖",
        """    reg [7:0]ext_atr;
    reg [3:0]nt_rd_st;
    reg lyric_row_lat;
    always @(posedge mai.clk)
    begin
        nt_rd_st[3:0] <= {nt_rd_st[2:0], (ppu_ntb_ce & !ppu.oe)};
        if(mai.map_rst)
            lyric_row_lat <= 1'b0;
        else if(nt_rd_st[2:0] == 3'b011)
            lyric_row_lat <= (ppu.addr[9:6] == 4'd10);

        if(!in_frame)
            ext_atr[7:0] <= 8'd0;
        else if(nt_rd_st[2:0] == 3'b011)
            ext_atr[7:0] <= xram_dout[7:0];
    end""",
        """    reg [7:0]ext_atr;
    reg [3:0]nt_rd_st;
    always @(posedge mai.clk)
    begin
        nt_rd_st[3:0] <= {nt_rd_st[2:0], (ppu_ntb_ce & !ppu.oe)};
        if(!in_frame)
            ext_atr[7:0] <= 8'd0;
        else if(nt_rd_st[2:0] == 3'b011)
            ext_atr[7:0] <= xram_dout[7:0];
    end

    // 独立加固的歌词行锁存：同步 ppu.oe -> 等待 60~80ns 地址完全建立 -> 连续两拍一致才锁存
    reg [1:0]  ppu_oe_sync;
    reg [3:0]  ppu_oe_low_cnt;
    reg [13:6] ppu_addr_d1;
    reg        lyric_row_lat;
    always @(posedge mai.clk) begin
        if (mai.map_rst) begin
            ppu_oe_sync    <= 2'b11;
            ppu_oe_low_cnt <= 4'd0;
            ppu_addr_d1    <= 8'd0;
            lyric_row_lat  <= 1'b0;
        end else begin
            ppu_oe_sync <= {ppu_oe_sync[0], ppu.oe};
            ppu_addr_d1 <= ppu.addr[13:6];

            if (ppu_oe_sync[1]) begin
                ppu_oe_low_cnt <= 4'd0;
            end else begin
                if (ppu_oe_low_cnt != 4'hF)
                    ppu_oe_low_cnt <= ppu_oe_low_cnt + 4'd1;

                if (ppu_oe_low_cnt == 4'd2 &&
                    ppu_addr_d1 == ppu.addr[13:6] &&
                    ppu_addr_d1[13] &&
                    ppu_addr_d1[9:6] != 4'b1111) begin
                    lyric_row_lat <= (ppu_addr_d1[9:6] == 4'd10);
                end
            end

            if (!in_frame_sync[1])
                lyric_row_lat <= 1'b0;
        end
    end""",
    ),
]


def main():
    if len(sys.argv) > 1:
        target = sys.argv[1]
    else:
        script_dir = os.path.dirname(os.path.abspath(__file__))
        target = os.path.join(script_dir, "map_005.sv")

    if not os.path.isfile(target):
        print(f"[!] 找不到文件: {target}")
        print("用法: python patch_map005.py [map_005.sv路径]")
        sys.exit(1)

    with open(target, "rb") as f:
        raw_bytes = f.read()

    # 保留原始换行符风格 (CRLF / LF)
    newline = "\r\n" if b"\r\n" in raw_bytes else "\n"
    text = raw_bytes.decode("utf-8").replace("\r\n", "\n")

    if "lyric_bank_pend" in text and "ppu_oe_low_cnt" in text:
        print("[*] 检测到 map_005.sv 已经打过此补丁，无需重复操作。")
        sys.exit(0)

    # 先全量预检，确保 4 处全部精确命中 1 次
    failed = False
    for name, old_block, _ in PATCHES:
        cnt = text.count(old_block)
        if cnt != 1:
            print(f"[!] 预检失败 -> {name} (命中次数: {cnt}, 预期: 1)")
            failed = True
        else:
            print(f"[OK] 预检命中 -> {name}")

    if failed:
        print("\n[!] 已中止修改，原文件未被改动。请确认 map_005.sv 版本一致。")
        sys.exit(1)

    # 备份原文件
    bak_path = target + ".bak"
    shutil.copy2(target, bak_path)
    print(f"[+] 已备份原文件至: {bak_path}")

    # 执行替换
    patched = text
    for _, old_block, new_block in PATCHES:
        patched = patched.replace(old_block, new_block, 1)

    out_bytes = patched.replace("\n", newline).encode("utf-8")
    with open(target, "wb") as f:
        f.write(out_bytes)

    print(f"\n[DONE] 全部 4 处修复已安全写入: {target}")


if __name__ == "__main__":
    main()