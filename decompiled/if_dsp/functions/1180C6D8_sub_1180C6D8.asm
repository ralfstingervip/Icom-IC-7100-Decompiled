; ============================================================================
; Function: sub_1180C6D8
; Address:  0x1180C6D8 - 0x1180CAB4 (size=988 bytes, chunks=1)
; Callers (1):
;   <- 0x1180DF60 (sub_1180DAC0) [Code_Near_Call]
; Callees (5):
;   -> 0x118004D8 (sub_118004D8) [Code_Near_Call]
;   -> 0x11815C80 (sub_11815C80) [Code_Near_Call]
;   -> 0x1180C230 (sub_1180C230) [Code_Near_Call]
;   -> 0x1180082C (sub_1180082C) [Code_Near_Call]
;   -> 0x11814F80 (sub_11814F80) [Code_Near_Call]
; ============================================================================

sub_1180C6D8:
  ; XREF IN: 0x1180DF60(Code_Near_Call)
  1180C6D8  F735                      STW     .D2    B11, *B15--(8)
  1180C6DA  7735                      STW     .D2    B10, *B15--(8)
  1180C6DC  000000EC          .fphead n, l, W, BU, nobr, nosat, 1100000b
  1180C6E0  F731                      STW     .D2    B3, *B15--(8)
  1180C6E2  7785                      STDW    .D2    A11:A10, *B15--(8)
  1180C6E4  6E6D0000                  LDW     .D2    *B14(1B4h), B0  ; XREF OUT: 0x1182D6BC:dword_1182D6BC
  1180C6E8  4666                      MV      .L1    A4, A11
  1180C6EA  4766                      MV      .L2    B4, B11
  1180C6EC  6E2C                      NOP            2
  1180C6EE  67EA                [!B0] MVK     .L2    1, B4
  1180C6F0  20813A20          ||[B0]  BNOP    .S1    loc_1180C754, 4  ; XREF OUT: 0x1180C754:loc_1180C754
  1180C6F4  7E6D0032            [!B0] STW     .D2    B4, *B14(1B4h)  ; XREF OUT: 0x1182D6BC:dword_1182D6BC
  1180C6F8  293CB701                  MVK     .S1    6E78h, A3
  1180C6FC  8000A0E1          .fphead n, l, W, BU, nobr, nosat, 0001101b
  1180C700  5AA30002          ||      MVK     .L2    0, B4
  1180C704  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816E78:unk_11816E78
  1180C708  56020C02                  STH     .D1    B4, *A3
  1180C70C  938A                      MVK     .S2    12, B5
  1180C70E  D1B1                      ADD     .L2X   B5, A3, B5
  1180C710  D6021402                  STH     .D2    B4, *B5
  1180C714  2706                      MVK     .L2    0, B4
  1180C716  E085              ||      ADD     .L1    4, A3, A6
  1180C718  8AFD1202                  SET     .S2    B4, 23, 29, B4
  1180C71C  000400E5          .fphead n, l, W, BU, nobr, nosat, 0101000b
  1180C720  4411                      STW     .D1    B4, *A6
  1180C722  A606                      MVK     .L1    0, A5
  1180C724  41BD9801          ||      ADDAW   .D1    A6, 5, A3
  1180C728  28A86102          ||      MVK     .S1    0FFFFC350h, A4
  1180C72C  68000002                  MVKH    .S1    0, A4
  1180C730  44030C02                  STDW    .D1    A5:A4, *A3
  1180C734  2BB03C02                  MVK     .S2    7960h, B4
  1180C738  43E08302          ||      MVK     .D2    -1, B5
  1180C73C  020020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  1180C740  5A801403          ||      ADD     .L2    4, B5, B6
  1180C744  6AFF7F02                  MVKH    .S2    0FFFE0000h, B4
  1180C748  C6031802                  STDW    .D2    B5:B4, *B6
  1180C74C  30CF                      ADD     .L1    -2, A6, A3
  1180C74E  CE82              ||      MV      .S1    A5, A4
  1180C750  34020C02                  STB     .D1    A4, *A3
loc_1180C754:
  ; XREF IN: 0x1180C6F0(Code_Near_Jump)
  1180C754  2ECC0100                  LDB     .D2    *B14(1CCh), B0  ; XREF OUT: 0x1182D6D4:byte_1182D6D4
  1180C758  20A12E30            [!B0] BNOP    .S1    loc_1180C79C, 5  ; XREF OUT: 0x1180C79C:loc_1180C79C
  1180C75C  400010E1          .fphead p, l, W, BU, nobr, nosat, 0001000b
  1180C760  A606                      MVK     .L1    0, A5
  1180C762  1202              ||      MVK     .S1    0, A4
  1180C764  2950B701                  MVK     .S1    6EA0h, A3
  1180C768  270E              ||      MVK     .L2    8, B4
  1180C76A  6FDA                      MVC     .S2    B4, ILC
  1180C76C  01A00300                  SPLOOPD        1
  1180C770  E8C08801          ||      MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816EA0:unk_11816EA0
  1180C774  44370C02                  STDW    .D1    A5:A4, *A3++(8)
  1180C778  00400308                  SPKERNEL        1,0
  1180C77C  0100A0E0          .fphead n, l, W, BU, nobr, nosat, 0000101b
  1180C780  2A343702                  MVK     .S2    6E68h, B4
  1180C784  293C3702                  MVK     .S1    6E78h, A4
  1180C788  EAC00802          ||      MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11816E68:off_11816E68
  1180C78C  13ABE71F                  CALLP   .S2    sub_118004D8, B3  ; XREF OUT: 0x118004D8:sub_118004D8
  1180C790  E8C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11816E78:unk_11816E78
  1180C794  5AA30002                  MVK     .L2    0, B4
  1180C798  3ECC0102                  STB     .D2    B4, *B14(1CCh)  ; XREF OUT: 0x1182D6D4:byte_1182D6D4
loc_1180C79C:
  ; XREF IN: 0x1180C758(Code_Near_Jump)
  1180C79C  28103005                  MVK     .S1    6020h, A10
  1180C7A0  E8C00805                  MVKH    .S1    11810000h, A10  ; XREF OUT: 0x11816020:unk_11816020
  1180C7A4  6402A801                  LDW     .D1    *A10, A3
  1180C7A8  1EC40102                  LDBU    .D2    *B14(1C4h), B4  ; XREF OUT: 0x1182D6CC:byte_1182D6CC
  1180C7AC  6E700005                  LDW     .D2    *B14(1C0h), B10  ; XREF OUT: 0x1182D6C8:dword_1182D6C8
  1180C7B0  00200000                  NOP            2
  1180C7B4  08188E01                  EXTU    .S1    A3, 16, 24, A3
  1180C7B8  6E0C                      NOP
  1180C7BA  E995                      CMPEQ   .L2X   B4, A3, B0
  1180C7BC  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  1180C7C0  20A11120            [B0]  BNOP    .S1    loc_1180C804, 5  ; XREF OUT: 0x1180C804:loc_1180C804
  1180C7C4  3A190C05                  INTSPU  .L2X   A3, B10
  1180C7C8  00400000                  NOP            3
  1180C7CC  7E720005                  STW     .D2    B10, *B14(1C8h)  ; XREF OUT: 0x1182D6D0:dword_1182D6D0
  1180C7D0  10981200                  B       .S1    sub_11815C80  ; XREF OUT: 0x11815C80:sub_11815C80
  1180C7D4  D81F2802                  MV      .L1X   B10, A4
  1180C7D8  62618701                  ADDKPC  .S2    loc_1180C7DC, B3, 3  ; XREF OUT: 0x1180C7DC:loc_1180C7DC
loc_1180C7DC:
  ; XREF IN: 0x1180C7D8(Code_Near_Jump)
  1180C7DC  3CC40102                  STB     .D2    A4, *B14(1C4h)  ; XREF OUT: 0x1182D6CC:byte_1182D6CC
  1180C7E0  2A1E9E02                  MVK     .S2    3C3Ch, B5
  1180C7E4  5BA30002                  MVK     .L2    0, B4
  1180C7E8  6A0EA002          ||      MVKH    .S2    401C0000h, B5
  1180C7EC  6A202C02                  MVKH    .S2    58400000h, B4
  1180C7F0  B2451102                  MPYSPDP .M2    B10, B5:B4, B5:B4
  1180C7F4  00A00000                  NOP            6
  1180C7F8  3A811405                  DPSP    .L2    B5:B4, B10
  1180C7FC  00400000                  NOP            3
  1180C800  7E700005                  STW     .D2    B10, *B14(1C0h)  ; XREF OUT: 0x1182D6C8:dword_1182D6C8
loc_1180C804:
  ; XREF IN: 0x1180C7C0(Code_Near_Jump)
  1180C804  6E6E8000                  LDW     .D2    *B14(1B8h), B1  ; XREF OUT: 0x1182D6C0:dword_1182D6C0
  1180C808  58A38401                  MVK     .L1    1, A3
  1180C80C  6E750002                  LDW     .D2    *B14(1D4h), B4  ; XREF OUT: 0x1182D6DC:dword_1182D6DC
  1180C810  00200000                  NOP            2
  1180C814  7C6E8051            [!B1] STW     .D2    A3, *B14(1B8h)  ; XREF OUT: 0x1182D6C0:dword_1182D6C0
  1180C818  6E6F0000                  LDW     .D2    *B14(1BCh), B0  ; XREF OUT: 0x1182D6C4:dword_1182D6C4
  1180C81C  6E760003                  LDW     .D2    *B14(1D8h), B6  ; XREF OUT: 0x1182D6E0:dword_1182D6E0
  1180C820  DA1F8C02                  MV      .L2X   A3, B5
  1180C824  DA0F2852            [!B1] MV      .L2    B10, B4
  1180C828  7E750052            [!B1] STW     .D2    B4, *B14(1D4h)  ; XREF OUT: 0x1182D6DC:dword_1182D6DC
  1180C82C  7E6F8032            [!B0] STW     .D2    B5, *B14(1BCh)  ; XREF OUT: 0x1182D6C4:dword_1182D6C4
  1180C830  DA0F2833            [!B0] MV      .L2    B10, B6
  1180C834  7E760033            [!B0] STW     .D2    B6, *B14(1D8h)  ; XREF OUT: 0x1182D6E0:dword_1182D6E0
  1180C838  DB0FAC03                  MV      .L2    B11, B7
  1180C83C  D90FAC08          ||      MV      .L1    A11, A17
  1180C840  C01DA901          ||      SUBAW   .D1    A10, 8, A3
  1180C844  64028C01                  LDW     .D1    *A3, A3
  1180C848  5AA30004                  MVK     .L2    0, B8
  1180C84C  5AA39000                  MVK     .L2    4, B1
  1180C850  283C3709                  MVK     .S1    6E78h, A18
  1180C854  E8C00809                  MVKH    .S1    11810000h, A18  ; XREF OUT: 0x11816E78:unk_11816E78
  1180C858  8259                      EXTU    .S1    A3, 26, 31, A0
  1180C85A  AAE4                [A0]  BNOP    .S1    loc_1180C964, 5  ; XREF OUT: 0x1180C964:loc_1180C964
  1180C85C  008000E8          .fphead n, l, W, BU, br, nosat, 1000000b
  1180C860  3A829803                  SUBSP   .L2    B4, B6, B7
  1180C864  0784                      MV      .L2    B8, B4
  1180C866  A706                      MVK     .L2    0, B5
  1180C868  6AE89F02                  MVKH    .S2    3FD00000h, B5
  1180C86C  B2E51002                  MPYSPDP .M2    B7, B5:B4, B5:B4
  1180C870  00A00000                  NOP            6
  1180C874  3A811404                  DPSP    .L2    B5:B4, B8
  1180C878  29F5ED01                  MVK     .S1    0FFFFDBEAh, A3
  1180C87C  000040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  1180C880  6F748003          ||      LDW     .D2    *B14(1D0h), B7  ; XREF OUT: 0x1182D6D8:dword_1182D6D8
  1180C884  DA1F2C09          ||      MV      .L2X   A11, B18
  1180C888  29803702                  MVK     .S1    6F00h, A4
  1180C88C  E602C809          ||      LDW     .D2    *B18, B19
  1180C890  2B0C0002                  MVK     .S2    18h, B4
  1180C894  E8C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11816F00:unk_11816F00
  1180C898  01400010                  DINT
  1180C89C  E8B89F01          ||      MVKH    .S1    3F710000h, A3
  1180C8A0  2B50B702                  MVK     .S2    6EA0h, B5
  1180C8A4  473A              ||      MV      .L2X   A4, B17
  1180C8A6  80DC                      ADD     .L1X   -2, B1, A0
  1180C8A8  DB0FAC04          ||      MV      .L2    B11, B9
  1180C8AC  EBC08802          ||      MVKH    .S2    11810000h, B5  ; XREF OUT: 0x11816EA0:unk_11816EA0
  1180C8B0  F2180C08          ||      MV      .D2X   A3, B16
loc_1180C8B4:
  ; XREF IN: 0x1180C8DC(Code_Near_Jump)
  1180C8B4  00200000                  NOP            2
  1180C8B8  E6EA9409                  LDW     .D2    *B5[B7], B19
  1180C8BC  080040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  1180C8C0  00000000                  NOP
  1180C8C4  02CECC09                  MPYSP   .M2    B6, B19, B19
  1180C8C8  00200000                  NOP            2
  1180C8CC  026E9A09                  MPYSP   .M2    B19, B6, B19
  1180C8D0  F636C409                  STW     .D2    B19, *B17++(4)
  1180C8D4  E636C809                  LDW     .D2    *B18++(4), B19
  1180C8D8  00000000                  NOP
  1180C8DC  21B07FC0            [A0]  BDEC    .S1    loc_1180C8B4, A0  ; XREF OUT: 0x1180C8B4:loc_1180C8B4
  1180C8E0  020ECE09          ||      MPYSP   .M2    B16, B19, B19
  1180C8E4  00000000                  NOP
  1180C8E8  1A021903                  ADDSP   .L2    B8, B6, B6
  1180C8EC  F7EA9409                  STW     .D2    B19, *B5[B7]
  1180C8F0  F127              ||      ADD     .L2    1, B7, B7
  1180C8F2  09EE                      CMPLT   .L2    B7, B4, B0
  1180C8F4  F636A409          ||      STW     .D2    B19, *B9++(4)
  1180C8F8  E702C809                  LDW     .D2    *B18, B19
  1180C8FC  000200E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  1180C900  EFCB              ||[!B0] MVK     .S2    0, B7
  1180C902  6E2C                      NOP            2
  1180C904  E6EA9409                  LDW     .D2    *B5[B7], B19
  1180C908  00000000                  NOP
  1180C90C  02CECC09                  MPYSP   .M2    B6, B19, B19
  1180C910  00200000                  NOP            2
  1180C914  026E9A09                  MPYSP   .M2    B19, B6, B19
  1180C918  F636C409                  STW     .D2    B19, *B17++(4)
  1180C91C  000020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  1180C920  E636C809                  LDW     .D2    *B18++(4), B19
  1180C924  00000000                  NOP
  1180C928  020ECE09                  MPYSP   .M2    B16, B19, B19
  1180C92C  00000000                  NOP
  1180C930  1A021903                  ADDSP   .L2    B8, B6, B6
  1180C934  F7EA9409                  STW     .D2    B19, *B5[B7]
  1180C938  F127              ||      ADD     .L2    1, B7, B7
  1180C93A  09EE                      CMPLT   .L2    B7, B4, B0
  1180C93C  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  1180C940  00600010                  RINT
  1180C944  F636A409                  STW     .D2    B19, *B9++(4)
  1180C948  5AA38033            [!B0] MVK     .L2    0, B7
  1180C94C  7E760003                  STW     .D2    B6, *B14(1D8h)  ; XREF OUT: 0x1182D6E0:dword_1182D6E0
  1180C950  131EFF1F                  CALLP   .S2    sub_1180C230, B3  ; XREF OUT: 0x1180C230:sub_1180C230
  1180C954  7E748003          ||      STW     .D2    B7, *B14(1D0h)  ; XREF OUT: 0x1182D6D8:dword_1182D6D8
  1180C958  21815A00                  BNOP    .S1    loc_1180CAA8, 4  ; XREF OUT: 0x1180CAA8:loc_1180CAA8
  1180C95C  025E1102          ||      MPYSP   .M2X   B10, A4, B4
  1180C960  7E750002                  STW     .D2    B4, *B14(1D4h)  ; XREF OUT: 0x1182D6DC:dword_1182D6DC
loc_1180C964:
  ; XREF IN: 0x1180C85A(Code_Near_Jump), 0x1180C988(Code_Near_Jump)
  1180C964  6436C401                  LDW     .D1    *A17++(4), A3
  1180C968  D80F4802                  MV      .L1    A18, A4
  1180C96C  90D9E70F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  1180C970  62218801                  ADDKPC  .S2    loc_1180C980, B3, 1  ; XREF OUT: 0x1180C980:loc_1180C980
  1180C974  200F8C01                  ABSSP   .S1    A3, A3
  1180C978  6E0C                      NOP
  1180C97A  C791                      MV      .L2X   A3, B4
  1180C97C  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
loc_1180C980:
  ; XREF IN: 0x1180C970(Code_Near_Jump)
  1180C980  F6361C04                  STW     .D2    B8, *B7++(4)
  1180C984  5AE08700                  SUB     .L2    B1, 1, B1
  1180C988  20A1F24F            [B1]  BNOP    .S1    loc_1180C964, 5  ; XREF OUT: 0x1180C964:loc_1180C964
  1180C98C  DA0F2005                  MV      .L2    B8, B10
  1180C990  7E770005                  STW     .D2    B10, *B14(1DCh)  ; XREF OUT: 0x1182D6E4:dword_1182D6E4
  1180C994  6E780002                  LDW     .D2    *B14(1E0h), B4  ; XREF OUT: 0x1182D6E8:dword_1182D6E8
  1180C998  6E6C                      NOP            4
  1180C99A  4126                      ADD     .L2    1, B4, B4
  1180C99C  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  1180C9A0  7E780002                  STW     .D2    B4, *B14(1E0h)  ; XREF OUT: 0x1182D6E8:dword_1182D6E8
  1180C9A4  DA0A1100                  CMPLT   .L2    8, B4, B0
  1180C9A8  20A18430            [!B0] BNOP    .S1    loc_1180CAA8, 5  ; XREF OUT: 0x1180CAA8:loc_1180CAA8
  1180C9AC  6402A801                  LDW     .D1    *A10, A3
  1180C9B0  08188E01                  EXTU    .S1    A3, 16, 24, A3
  1180C9B4  38098C01                  INTSPU  .L1    A3, A3
  1180C9B8  00000000                  NOP
  1180C9BC  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  1180C9C0  10B81000                  B       .S1    sub_11814F80  ; XREF OUT: 0x11814F80:sub_11814F80
  1180C9C4  62018401                  ADDKPC  .S2    loc_1180C9D0, B3, 0  ; XREF OUT: 0x1180C9D0:loc_1180C9D0
  1180C9C8  008E0C02                  MPYSP   .M1    A4, A3, A4
  1180C9CC  00400000                  NOP            3
loc_1180C9D0:
  ; XREF IN: 0x1180C9C4(Code_Near_Jump)
  1180C9D0  A8629001                  MVK     .S1    20C5h, A3
  1180C9D4  68D89E01                  MVKH    .S1    3DB00000h, A3
  1180C9D8  006E9001                  MPYSP   .M1    A3, A4, A3
  1180C9DC  AA654202                  MVK     .S2    0FFFF84CBh, B4
  1180C9E0  EA2F1F02                  MVKH    .S2    3E5F0000h, B4
  1180C9E4  00200000                  NOP            2
  1180C9E8  1A928C02                  ADDSP   .L2X   B4, A3, B5
  1180C9EC  6E070003                  LDW     .D2    *B14(1Ch), B6  ; XREF OUT: 0x1182D524:dword_1182D524
  1180C9F0  AA666602                  MVK     .S2    0FFFFCCCDh, B4
  1180C9F4  6A562002                  MVKH    .S2    40AC0000h, B4
  1180C9F8  00200000                  NOP            2
  1180C9FC  028E1802                  MPYSP   .M2    B4, B6, B4
  1180CA00  00400000                  NOP            3
  1180CA04  A2AE1000                  CMPLTSP .S2    B5, B4, B0
  1180CA08  DA0F9022            [B0]  MV      .L2    B4, B5
  1180CA0C  58A38001                  MVK     .L1    0, A3
  1180CA10  68889F01                  MVKH    .S1    3F100000h, A3
  1180CA14  5AA3800F                  MVK     .L2    0, B31
  1180CA18  02BE0C02                  MPYSP   .M2X   B5, A3, B4
  1180CA1C  6AC0A20F                  MVKH    .S2    45800000h, B31
  1180CA20  00200000                  NOP            2
  1180CA24  02EE1302                  MPYSP   .M2    B31, B4, B4
  1180CA28  00400000                  NOP            3
  1180CA2C  A28E2800                  CMPLTSP .S2    B4, B10, B0
  1180CA30  DA0F2822            [B0]  MV      .L2    B10, B4
  1180CA34  2800E001                  MVK     .S1    0FFFFC000h, A3
  1180CA38  E83FA201                  MVKH    .S1    447F0000h, A3
  1180CA3C  A07E1000                  CMPLTSP .S1X   A3, B4, A0
  1180CA40  DA1F0CC2            [A0]  MV      .L2X   A3, B4
  1180CA44  7A011003                  SPTRUNC .L2    B4, B6
  1180CA48  2A000202                  MVK     .S2    400h, B4
  1180CA4C  6E2C                      NOP            2
  1180CA4E  09CE                      CMPLT   .L2    B6, B4, B0
  1180CA50  AAFF0133            [!B0] MVK     .S2    3FFh, B6
  1180CA54  283CB001                  MVK     .S1    6078h, A3
  1180CA58  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816078:unk_11816078
  1180CA5C  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  1180CA60  04A20C02                  LDHU    .D1    *A3(0Ah), A4
  1180CA64  2A058002                  MVK     .S2    0Ah, B5
  1180CA68  0AD61A02                  EXTU    .S2    B6, 22, 22, B4
  1180CA6C  D1B1                      ADD     .L2X   B5, A3, B5
  1180CA6E  6E0C                      NOP
  1180CA70  C8091002                  CLR     .S1    A4, 0, 9, A4
  1180CA74  00000000                  NOP
  1180CA78  FA9F1003                  OR      .L2X   B4, A4, B6
  1180CA7C  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  1180CA80  D6021403                  STH     .D2    B6, *B5
  1180CA84  04228E01                  LDHU    .D1    *A3(22h), A3
  1180CA88  C27E1403                  ADDAD   .D2    B5, 3, B6
  1180CA8C  00400000                  NOP            3
  1180CA90  C8098C01                  CLR     .S1    A3, 0, 9, A3
  1180CA94  F87F9001                  OR      .L1X   A3, B4, A3
  1180CA98  3503                      STH     .D2    A3, *B6
  1180CA9A  0785                      MV      .L2    B10, B4
  1180CA9C  000002E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  1180CAA0  7E780002                  STW     .D2    B4, *B14(1E0h)  ; XREF OUT: 0x1182D6E8:dword_1182D6E8
  1180CAA4  7E770005                  STW     .D2    B10, *B14(1DCh)  ; XREF OUT: 0x1182D6E4:dword_1182D6E4
loc_1180CAA8:
  ; XREF IN: 0x1180C958(Code_Near_Jump), 0x1180C9A8(Code_Near_Jump)
  1180CAA8  77C5                      LDDW    .D2    *++B15(8), A11:A10
  1180CAAA  F771                      LDW     .D2    *++B15(8), B3
  1180CAAC  7775                      LDW     .D2    *++B15(8), B10
  1180CAAE  F775                      LDW     .D2    *++B15(8), B11
  1180CAB0  6E2C                      NOP            2
  1180CAB2  EFA1                      BNOP    .S2    B3, 5
