; ==============================================================================
; 常量与内存映射表 (constants.inc)
; ==============================================================================

UI_PTR_L         = $0C
UI_PTR_H         = $0D
TEMP_ADDR_H      = $0E
TEMP_ADDR_L      = $0F

CurrentTrack     = $10     
JoypadState      = $11     
JoypadLast       = $12     
DelayCounter     = $13     
PlayState        = $15  
Bitmode          = $17     ; 专门用来记忆 7/8 Bit 音质的变量  
SystemRegion	 = $18     ; [新增] 全局制式记录器 (0=PAL, 1=NTSC, 2=Dendy) ---
JoypadTemp       = $19     
DirLen           = $1A     
TotalLen         = $1B     

Track_Chunks_L   = $1C
Track_Chunks_H   = $1D
Track_Chunks_E   = $1E     ; [修改] 占用原废弃的 Bitmode_Dup，作为 24位扩容的高 8 位
FileIsOpen       = $1F     ; 标记当前是否有文件打开 (0=否, 1=是)

; --- [新增] 32位(4字节)文件指针与快进计算变量 ---
CurrentPtr_0     = $20     ; 当前播放指针 (最低字节)
CurrentPtr_1     = $21
CurrentPtr_2     = $22
CurrentPtr_3     = $23     ; 当前播放指针 (最高字节)

TargetPtr_0      = $24     ; 计算得出的跳转目标指针
TargetPtr_1      = $25
TargetPtr_2      = $26
TargetPtr_3      = $27

FileSize_0       = $28     ; 当前曲目总大小 (获取后缓存)
FileSize_1       = $29
FileSize_2       = $2A
FileSize_3       = $2B

; --- [新增] 跨曲目欠款与死循环防范变量 ---
DebtPtr_0        = $2C     ; 欠款指针 (最低字节)
DebtPtr_1        = $2D
DebtPtr_2        = $2E
DebtPtr_3        = $2F     ; 欠款指针 (最高字节)
HopCount         = $30     ; 连续跨曲计数器 (用于防死循环)
MaxTrack         = $31     ; [新增] 动态记录系统内有效的总歌曲数
; --- [新增] 长按切歌引擎专用变量 ---
ScrollTimer 	  = $70     ; 帧计时器 (用于计算0.5s延迟和切歌速度)
TempBtnMask       = $71     ; 当前按下的按键掩码缓存
ScrollDir   	  = $72     ; 滚动方向 (1=下一首, $FF=上一首)
TempTrackStart    = $73     ; 【新增】记录按下快进时的起点曲目，用于判定是否跨歌

; --- [新增] 系统信息 UI 显示与长按控制变量 ---
HoldB_Timer       = $74     ; 长按 B 键计时器 (120帧 = 2秒)
SysShowState      = $75     ; SYS 信息显示状态 (0=隐藏, 1=显示)
HoldB_Lock        = $76     ; 触发锁，防止长按时疯狂闪烁

; --- [新增] 96ms 歌词状态机与索引缓存 (Zero Page) ---
CurLyricPrgBank   = $77     ; 当前曲目歌词所在的 8KB PRG Bank ($87..$8E)
LyricPtr_L        = $78     ; 当前曲目歌词表指针低位 ($C000-$DFFF)
LyricPtr_H        = $79     ; 当前曲目歌词表指针高位
NextLyricBuf      = $7A     ; 4 字节连续缓存 (供 NextLyricBuf-1, X 倒序写入)
NextBank_H        = $7A     ; $5132 值 (bit7=1使能 + 高5位)
NextBank_L        = $7B     ; $5131 值 (低8位)
NextTick_H        = $7C     ; 下一句触发 Tick 高位
NextTick_L        = $7D     ; 下一句触发 Tick 低位
LyricTick_L       = $7E     ; 当前 96.12ms 计数器低位 (CurrentPtr >> 12)
LyricTick_H       = $7F     ; 当前 96.12ms 计数器高位
LyricState        = $80     ; 0=监测, 9=提交寄存器, 8..1=分帧预取4字节
LyricFetchByte    = $81     ; 预取单字节暂存
LyricTmp_0        = $82     ; Sync 移位计算临时变量
LyricTmp_1        = $83
LyricTmp_2        = $84
LyricCurBnk_L     = $85     ; Sync 扫描期间暂存当前命中的歌词 Bank
LyricCurBnk_H     = $86
RxPhase           = $87     ; 512B 跨块接收状态 (0=等ACK, 1=写低256B, 2=写高256B, 3=已收满512B)
RxIdx             = $88     ; 跨 Top/Bot 暂存当前写缓冲偏移 X

; ==============================================================================
; [新增] 播放模式与洗牌核心变量
; ==============================================================================
PlayMode      = $32     ; 0=LP(顺序), 1=LR(循环), 2=SP(单曲), 3=SR(单循), 4=RD(随机)
Entropy       = $33     ; 熵值：由各种等待循环疯狂自增，提供物理随机种子
RandomSeed    = $34     ; LFSR 伪随机算法的当前种子
PlayedCount   = $35     ; 洗牌算法：已播放的曲目数量

; --- [新增] 时间计算与动态 UI 变量 (修复17位溢出) ---
Div_Num_0      = $36    ; 除法运算：商/被除数
Div_Num_1      = $37
Div_Num_2      = $38
Div_Num_3      = $39
Div_Rem_0      = $3A    ; 除法运算：余数低位
Div_Rem_1      = $3B    ; 除法运算：余数中位
Div_Rem_2      = $3C    ; [新增] 余数高位 (接住移位溢出缓存)
TrackMin       = $3D    ; 计算出的当前曲目总分钟数
TrackSec       = $3E    ; 计算出的当前曲目总秒数

; --- 动态时间追踪变量 (Zero Page) ---
CurMin        = $3F     ; 当前播放分钟数
CurSec        = $40     ; 当前播放秒数
SubSec_L      = $41     ; 亚秒累加器低位 (每区块+256)
SubSec_H      = $42     ; 亚秒累加器高位
DynMin_T_Top  = $43     ; 分钟十位 (上半截)
DynMin_U_Top  = $44     ; 分钟个位 (上半截)
DynSec_T_Top  = $45     ; 秒数十位 (上半截)
DynSec_U_Top  = $46     ; 秒数个位 (上半截)
DynMin_T_Bot  = $47     ; 分钟十位 (下半截)
DynMin_U_Bot  = $48     ; 分钟个位 (下半截)
DynSec_T_Bot  = $49     ; 秒数十位 (下半截)
DynSec_U_Bot  = $4A     ; 秒数个位 (下半截)

; --- 动态 UI 碎片化渲染变量 (Zero Page) ---
DynBit_0      = $4B
DynBit_1      = $4C
DynBit_2      = $4D
DynBit_3      = $4E
DynBit_4      = $4F
DynBit_5      = $50
DynBit_6      = $51
DynBit_7      = $52
DynBit_8      = $53
DynBit_9      = $54

DynMode_0     = $55
DynMode_1     = $56
DynMode_2     = $57
DynMode_3     = $58
DynMode_4     = $59
DynMode_5     = $5A
DynMode_6     = $5B
DynMode_7     = $5C
DynMode_8     = $5D
DynMode_9     = $5E
DynMode_10    = $5F
DynMode_11    = $60
DynMode_12    = $61
DynMode_13    = $62
DynMode_14    = $63
DynMode_15    = $64
DynStat_0     = $65
DynStat_1     = $66
DynStat_2     = $67
DynStat_3     = $68
DynStat_4     = $69
DynStat_5     = $6A
DynStat_6     = $6B
DynStat_7     = $6C

FileNameRAM   = $0700   ; 原本是 $0300，搬家到无人区
BufferA       = $0200   ; 原本是 $0400，侵占精灵区，连续跨越 $0200 和 $0300
BufferB       = $0400   ; 原本是 $0500，连续跨越 $0400 和 $0500
Played_Flags  = $0600   ; [新增] 占用 100 字节，记录哪些歌播过了 (0=未播, 1=已播) 

COLOR_INIT    = $12     
COLOR_OPEN    = $16     
COLOR_READ    = $28     
COLOR_PLAY8   = $1A     
COLOR_PLAY7   = $2C     
COLOR_PAUSE   = $00     

MMC5_PRG_MODE = $5100
MMC5_PCM_CTRL = $5010
MMC5_PCM_DAC  = $5011   
MMC5_PRG_0    = $5114   
MMC5_PRG_1    = $5115   
MMC5_PRG_2    = $5116   
MMC5_PRG_3    = $5117
MMC5_LYRIC_LO = $5131       ; 1KB 歌词 Bank 低 8 位锁存
MMC5_LYRIC_HI = $5132       ; bit7=歌词分区开关, bit4:0=高 5 位原子提交   

APU_PCM_DAC   = $4011   

REG_FIFO_DATA = $40F0   
REG_FIFO_STAT = $40F1   

; ==============================================================================
; 常量与内存映射表 (constants.inc) 结尾处
; ==============================================================================
CMD_STATUS    = $10     
CMD_F_DIR_PATH= $C7     
CMD_F_FCLOSE  = $C8     
CMD_F_FOPN    = $C9     
CMD_F_FRD     = $CA     
CMD_F_FPTR    = $CF     ; [新增] 设置文件指针的 ARM 命令
CMD_F_AVB     = $D5     
FA_READ       = $01