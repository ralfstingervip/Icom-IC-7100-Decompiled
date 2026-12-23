; ============================================================================
; Function: sub_118094B4
; Address:  0x118094B4 - 0x11809720 (size=620 bytes, chunks=1)
; Callees (2):
;   -> 0x118004D8 (sub_118004D8) [Code_Near_Call]
;   -> 0x1180082C (sub_1180082C) [Code_Near_Call]
; ============================================================================

sub_118094B4:
  ; XREF IN: 0x11806E84(Data_Offset), 0x11807080(Data_Offset), 0x118070C8(Data_Offset), 0x11807110(Data_Offset), 0x11807160(Data_Offset), 0x118071B0(Data_Offset), 0x118071F8(Data_Offset)
  118094B4  F694BD01                  STW     .D2    B3, *B15--(30h)
  118094B8  F4623D05                  STW     .D2    A10, *B15(2Ch)
  118094BC  D81F1005                  MV      .L1X   B4, A10
  118094C0  28E49601                  MVK     .S1    2DC8h, A3
  118094C4  68C18801                  MVKH    .S1    11820000h, A3  ; XREF OUT: 0x11822DC8:flt_11822DC8
  118094C8  64030C03                  LDDW    .D1    *A3, A7:A6
  118094CC  64230C02                  LDDW    .D1    *A3(8), A5:A4
  118094D0  5A003D02                  ADD     .L2    8, B15, B4
  118094D4  6E2C                      NOP            2
  118094D6  6500                      STDW    .D2    A7:A6, *B4
  118094D8  C4231002                  STDW    .D2    A5:A4, *B4(8)
  118094DC  000004E4          .fphead n, l, DW/NDW, W, nobr, nosat, 0100000b
  118094E0  6EDB0000                  LDW     .D2    *B14(36Ch), B0  ; XREF OUT: 0x1182D874:dword_1182D874
  118094E4  6E6C                      NOP            4
  118094E6  67EA                [!B0] MVK     .L2    1, B4
  118094E8  20813420          ||[B0]  BNOP    .S1    loc_11809548, 4  ; XREF OUT: 0x11809548:loc_11809548
  118094EC  7EDB0032            [!B0] STW     .D2    B4, *B14(36Ch)  ; XREF OUT: 0x1182D874:dword_1182D874
  118094F0  2904C501                  MVK     .S1    0FFFF8A08h, A3
  118094F4  5AA30002          ||      MVK     .L2    0, B4
  118094F8  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11818A08:unk_11818A08
  118094FC  080040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  11809500  56020C02                  STH     .D1    B4, *A3
  11809504  938A                      MVK     .S2    12, B5
  11809506  D1B1                      ADD     .L2X   B5, A3, B5
  11809508  D6021402                  STH     .D2    B4, *B5
  1180950C  2706                      MVK     .L2    0, B4
  1180950E  E085              ||      ADD     .L1    4, A3, A6
  11809510  8AFD1202                  SET     .S2    B4, 23, 29, B4
  11809514  4411                      STW     .D1    B4, *A6
  11809516  A606                      MVK     .L1    0, A5
  11809518  41BD9801          ||      ADDAW   .D1    A6, 5, A3
  1180951C  400840E5          .fphead n, l, W, BU, nobr, nosat, 0101010b
  11809520  28A86102          ||      MVK     .S1    0FFFFC350h, A4
  11809524  68000002                  MVKH    .S1    0, A4
  11809528  44030C02                  STDW    .D1    A5:A4, *A3
  1180952C  2BB03C02                  MVK     .S2    7960h, B4
  11809530  5B801403          ||      ADD     .L2    4, B5, B6
  11809534  42E08302          ||      MVK     .D2    -1, B5
  11809538  6AFF7F02                  MVKH    .S2    0FFFE0000h, B4
  1180953C  C6031802                  STDW    .D2    B5:B4, *B6
  11809540  30CF                      ADD     .L1    -2, A6, A3
  11809542  CE82              ||      MV      .S1    A5, A4
  11809544  34020C02                  STB     .D1    A4, *A3
loc_11809548:
  ; XREF IN: 0x118094E8(Code_Near_Jump)
  11809548  6EDC0000                  LDW     .D2    *B14(370h), B0  ; XREF OUT: 0x1182D878:dword_1182D878
  1180954C  6E6C                      NOP            4
  1180954E  67EA                [!B0] MVK     .L2    1, B4
  11809550  20813A20          ||[B0]  BNOP    .S1    loc_118095B4, 4  ; XREF OUT: 0x118095B4:loc_118095B4
  11809554  7EDC0032            [!B0] STW     .D2    B4, *B14(370h)  ; XREF OUT: 0x1182D878:dword_1182D878
  11809558  2918C501                  MVK     .S1    0FFFF8A30h, A3
  1180955C  810020E1          .fphead n, l, W, BU, nobr, nosat, 0001001b
  11809560  5AA30002          ||      MVK     .L2    0, B4
  11809564  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11818A30:unk_11818A30
  11809568  56020C02                  STH     .D1    B4, *A3
  1180956C  938A                      MVK     .S2    12, B5
  1180956E  D1B1                      ADD     .L2X   B5, A3, B5
  11809570  D6021402                  STH     .D2    B4, *B5
  11809574  2706                      MVK     .L2    0, B4
  11809576  E085              ||      ADD     .L1    4, A3, A6
  11809578  8AFD1202                  SET     .S2    B4, 23, 29, B4
  1180957C  000400E5          .fphead n, l, W, BU, nobr, nosat, 0101000b
  11809580  4411                      STW     .D1    B4, *A6
  11809582  A606                      MVK     .L1    0, A5
  11809584  41BD9801          ||      ADDAW   .D1    A6, 5, A3
  11809588  28A86102          ||      MVK     .S1    0FFFFC350h, A4
  1180958C  68000002                  MVKH    .S1    0, A4
  11809590  44030C02                  STDW    .D1    A5:A4, *A3
  11809594  2BB03C02                  MVK     .S2    7960h, B4
  11809598  43E08302          ||      MVK     .D2    -1, B5
  1180959C  020020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  118095A0  5A801403          ||      ADD     .L2    4, B5, B6
  118095A4  6AFF7F02                  MVKH    .S2    0FFFE0000h, B4
  118095A8  C6031802                  STDW    .D2    B5:B4, *B6
  118095AC  30CF                      ADD     .L1    -2, A6, A3
  118095AE  CE82              ||      MV      .S1    A5, A4
  118095B0  34020C02                  STB     .D1    A4, *A3
loc_118095B4:
  ; XREF IN: 0x11809550(Code_Near_Jump)
  118095B4  2E740300                  LDB     .D2    *B14(374h), B0  ; XREF OUT: 0x1182D87C:byte_1182D87C
  118095B8  11140030            [!B0] B       .S1    loc_11809640  ; XREF OUT: 0x11809640:loc_11809640
  118095BC  400010E1          .fphead p, l, W, BU, nobr, nosat, 0001000b
  118095C0  AB991932          ||[!B0] MVK     .S2    3333h, B4
  118095C4  58802B3B          ||[!B0] SUB     .L1    A10, 4, A22
  118095C8  EB991F32            [!B0] MVKH    .S2    3F330000h, B4
  118095CC  2833B339          ||[!B0] MVK     .S1    6666h, A19
  118095D0  2904C53A            [!B0] MVK     .S1    0FFFF8A08h, A21
  118095D4  2A808033          ||[!B0] MVK     .S2    100h, B7
  118095D8  68B39F39            [!B0] MVKH    .S1    3F660000h, A19
  118095DC  D81F103A            [!B0] MV      .L1X   B4, A20
  118095E0  E8C0883A            [!B0] MVKH    .S1    11810000h, A21  ; XREF OUT: 0x11818A08:unk_11818A08
  118095E4  10DFED0F                  B       .S1    sub_118004D8  ; XREF OUT: 0x118004D8:sub_118004D8
  118095E8  2AF84402                  MVK     .S2    0FFFF89F0h, B4
  118095EC  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x118189F0:off_118189F0
  118095F0  28044502                  MVK     .S1    0FFFF8A08h, A4
  118095F4  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11818A08:unk_11818A08
  118095F8  62018701                  ADDKPC  .S2    loc_118095FC, B3, 0  ; XREF OUT: 0x118095FC:loc_118095FC
loc_118095FC:
  ; XREF IN: 0x118095F8(Code_Near_Jump)
  118095FC  2AFE4402                  MVK     .S2    0FFFF89FCh, B4
  11809600  29184502                  MVK     .S1    0FFFF8A30h, A4
  11809604  EAC00802          ||      MVKH    .S2    11810000h, B4  ; XREF OUT: 0x118189FC:off_118189FC
  11809608  13DBED1F                  CALLP   .S2    sub_118004D8, B3  ; XREF OUT: 0x118004D8:sub_118004D8
  1180960C  E8C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11818A30:unk_11818A30
  11809610  5AA30002                  MVK     .L2    0, B4
  11809614  AB991902                  MVK     .S2    3333h, B4
  11809618  3F740302          ||      STB     .D2    B4, *B14(374h)  ; XREF OUT: 0x1182D87C:byte_1182D87C
  1180961C  2804C50A          ||      MVK     .S1    0FFFF8A08h, A21
  11809620  EB991F02                  MVKH    .S2    3F330000h, B4
  11809624  2833B309          ||      MVK     .S1    6666h, A19
  11809628  E8C0880A                  MVKH    .S1    11810000h, A21  ; XREF OUT: 0x11818A08:unk_11818A08
  1180962C  D91F100A                  MV      .L1X   B4, A20
  11809630  69B39F09          ||      MVKH    .S1    3F660000h, A19
  11809634  C189280B          ||      SUB     .D1    A10, 4, A22
  11809638  2B808003          ||      MVK     .S2    100h, B7
  1180963C  00000000          ||      NOP
loc_11809640:
  ; XREF IN: 0x118095B8(Code_Near_Jump)
  11809640  2B003004                  MVK     .S2    6000h, B8
  11809644  FD060019          ||      ADDAW   .D1X   B15, 6, A18
  11809648  5AA39000          ||      MVK     .L2    4, B1
  1180964C  EAC00804                  MVKH    .S2    11810000h, B8  ; XREF OUT: 0x11816000:unk_11816000
loc_11809650:
  ; XREF IN: 0x118096BC(Code_Near_Jump)
  11809650  6432D801                  LDW     .D1    *++A22(4), A3
  11809654  008E8E01                  MPYSP   .M1    A20, A3, A3
  11809658  E6022002                  LDW     .D2    *B8, B4
  1180965C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  11809660  7AEF1000                  AND     .L2    B7, B4, B0
  11809664  606E4C20            [B0]  CMPGTSP .S1    A3, A19, A0
  11809668  58A30030            [!B0] MVK     .L1    0, A0
  1180966C  D80FCCC1            [A0]  MV      .L1    A19, A3
  11809670  2833B328            [B0]  MVK     .S1    6666h, A17
  11809674  68B3DF28            [B0]  MVKH    .S1    0BF660000h, A17
  11809678  A06E4420            [B0]  CMPLTSP .S1    A3, A17, A0
  1180967C  58A30030            [!B0] MVK     .L1    0, A0
  11809680  D80FC4C1            [A0]  MV      .L1    A17, A3
  11809684  6EDE8002                  LDW     .D2    *B14(378h), B5  ; XREF OUT: 0x1182D880:dword_1182D880
  11809688  00600000                  NOP            4
  1180968C  42BC3C02                  ADDAW   .D2    B15, B5, B4
  11809690  4D50                      LDW     .D2    *B4(8), B4
  11809692  D126                      ADD     .L2    1, B5, B5
  11809694  5A6F9402                  AND     .L2    3, B5, B5
  11809698  7EDE8002                  STW     .D2    B5, *B14(378h)  ; XREF OUT: 0x1182D880:dword_1182D880
  1180969C  000000E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  118096A0  00000000                  NOP
  118096A4  029E0C02                  MPYSP   .M2X   B4, A3, B4
  118096A8  9031EE0F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  118096AC  62618501                  ADDKPC  .S2    loc_118096B4, B3, 3  ; XREF OUT: 0x118096B4:loc_118096B4
  118096B0  D80F5402                  MV      .L1    A21, A4
loc_118096B4:
  ; XREF IN: 0x118096AC(Code_Near_Jump)
  118096B4  74364802                  STW     .D1    A4, *A18++(4)
  118096B8  5AE08700                  SUB     .L2    B1, 1, B1
  118096BC  20A1EC4F            [B1]  BNOP    .S1    loc_11809650, 5  ; XREF OUT: 0x11809650:loc_11809650
  118096C0  E6C2BC02                  LDW     .D2    *B15(18h), B5
  118096C4  AA666602                  MVK     .S2    0FFFFCCCDh, B4
  118096C8  6AA61F02                  MVKH    .S2    3F4C0000h, B4
  118096CC  58A38001                  MVK     .L1    0, A3
  118096D0  6840A001                  MVKH    .S1    40800000h, A3
  118096D4  028E1402                  MPYSP   .M2    B4, B5, B4
  118096D8  00600000                  NOP            4
  118096DC  017E1002                  MPYSP   .M1X   A3, B4, A4
  118096E0  6E280002          ||      LDW     .D2    *B14(0A0h), B4  ; XREF OUT: 0x1182D5A8:off_1182D5A8
  118096E4  6E6C                      NOP            4
  118096E6  6F02                      BNOP    .S2    B4, 0
  118096E8  62818301                  ADDKPC  .S2    loc_118096EC, B3, 4  ; XREF OUT: 0x118096EC:loc_118096EC
loc_118096EC:
  ; XREF IN: 0x118096E8(Code_Near_Jump)
  118096EC  58A38001                  MVK     .L1    0, A3
  118096F0  881D8F01                  SET     .S1    A3, 24, 29, A3
  118096F4  006E9001                  MPYSP   .M1    A3, A4, A3
  118096F8  2A184502                  MVK     .S2    0FFFF8A30h, B4
  118096FC  000040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  11809700  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11818A30:unk_11818A30
  11809704  6E2C                      NOP            2
  11809706  4692                      MV      .L1X   B4, A4
  11809708  9325EE1F          ||      CALLP   .S2    sub_1180082C, B3  ; XREF OUT: 0x1180082C:sub_1180082C
  1180970C  DA1F0C02          ||      MV      .L2X   A3, B4
  11809710  E4623D05                  LDW     .D2    *B15(2Ch), A10
  11809714  E692BD01                  LDW     .D2    *++B15(30h), B3
  11809718  6E6C                      NOP            4
  1180971A  EFA1                      BNOP    .S2    B3, 5
  1180971C  080040E8          .fphead n, l, W, BU, nobr, nosat, 1000010b
