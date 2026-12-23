; ============================================================================
; Function: sub_1180F498
; Address:  0x1180F498 - 0x11810788 (size=4848 bytes, chunks=1)
; Callers (1):
;   <- 0x1181132C (sub_11811204) [Code_Near_Call]
; Callees (15):
;   -> 0x118003C0 (sub_118003C0) [Code_Near_Call]
;   -> 0x11810908 (sub_11810788) [Code_Near_Jump]
;   -> 0x118004D8 (sub_118004D8) [Code_Near_Call]
;   -> 0x1180B428 (sub_1180B428) [Code_Near_Call]
;   -> 0x1180DAC0 (sub_1180DAC0) [Code_Near_Call]
;   -> 0x1180E8B0 (sub_1180E8B0) [Code_Near_Call]
;   -> 0x1180082C (sub_1180082C) [Code_Near_Call]
;   -> 0x1180EE70 (sub_1180EE70) [Code_Near_Call]
;   -> 0x11815800 (sub_11815800) [Code_Near_Call]
;   -> 0x11815DE0 (sub_11815DE0) [Code_Near_Call]
;   -> 0x11809720 (sub_11809720) [Code_Near_Call]
;   -> 0x11810848 (sub_11810788) [Code_Near_Jump]
;   -> 0x118107EC (sub_11810788) [Code_Near_Jump]
;   -> 0x118107A0 (sub_11810788) [Code_Near_Jump]
;   -> 0x1181086C (sub_11810788) [Code_Near_Jump]
; ============================================================================

sub_1180F498:
  ; XREF IN: 0x1181132C(Code_Near_Call)
  1180F498  F727                      STW     .D2    A15, *B15--(8)
  1180F49A  7796                      STDW    .D2    B13:B12, *B15--(8)
  1180F49C  000000EE          .fphead n, l, W, BU, nobr, nosat, 1110000b
  1180F4A0  7795                      STDW    .D2    B11:B10, *B15--(8)
  1180F4A2  F731                      STW     .D2    B3, *B15--(8)
  1180F4A4  7727                      STW     .D2    A14, *B15--(8)
  1180F4A6  7786                      STDW    .D2    A13:A12, *B15--(8)
  1180F4A8  C4353C05                  STDW    .D2    A11:A10, *B15--(8)
  1180F4AC  5294FF07                  ADDK    .S2    -216, B15
  1180F4B0  6E470000                  LDW     .D2    *B14(11Ch), B0  ; XREF OUT: 0x1182D624:dword_1182D624
  1180F4B4  FC340002                  STW     .D2    A4, *B15(0D0h)
  1180F4B8  6E4C                      NOP            3
  1180F4BA  67EA                [!B0] MVK     .L2    1, B4
  1180F4BC  002060E8          .fphead n, l, W, BU, nobr, nosat, 1000011b
  1180F4C0  10050020          ||[B0]  B       .S1    loc_1180F4E8  ; XREF OUT: 0x1180F4E8:loc_1180F4E8
  1180F4C4  7E470032            [!B0] STW     .D2    B4, *B14(11Ch)  ; XREF OUT: 0x1182D624:dword_1182D624
  1180F4C8  6E480020            [B0]  LDW     .D2    *B14(120h), B0  ; XREF OUT: 0x1182D628:dword_1182D628
  1180F4CC  00400000                  NOP            3
  1180F4D0  10E0E10F                  B       .S1    sub_118003C0  ; XREF OUT: 0x118003C0:sub_118003C0
  1180F4D4  285C3102                  MVK     .S1    62B8h, A4
  1180F4D8  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x118162B8:unk_118162B8
  1180F4DC  62418801                  ADDKPC  .S2    loc_1180F4E0, B3, 2  ; XREF OUT: 0x1180F4E0:loc_1180F4E0
loc_1180F4E0:
  ; XREF IN: 0x1180F4DC(Code_Near_Jump)
  1180F4E0  6E480000                  LDW     .D2    *B14(120h), B0  ; XREF OUT: 0x1182D628:dword_1182D628
  1180F4E4  00400000                  NOP            3
loc_1180F4E8:
  ; XREF IN: 0x1180F4C0(Code_Near_Jump)
  1180F4E8  6E0C                      NOP
  1180F4EA  67EA                [!B0] MVK     .L2    1, B4
  1180F4EC  10070020          ||[B0]  B       .S1    loc_1180F518  ; XREF OUT: 0x1180F518:loc_1180F518
  1180F4F0  7E480032            [!B0] STW     .D2    B4, *B14(120h)  ; XREF OUT: 0x1182D628:dword_1182D628
  1180F4F4  6E490020            [B0]  LDW     .D2    *B14(124h), B0  ; XREF OUT: 0x1182D62C:dword_1182D62C
  1180F4F8  00400000                  NOP            3
  1180F4FC  200080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  1180F500  10D8E10F                  B       .S1    sub_118003C0  ; XREF OUT: 0x118003C0:sub_118003C0
  1180F504  28703102                  MVK     .S1    62E0h, A4
  1180F508  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x118162E0:unk_118162E0
  1180F50C  62418401                  ADDKPC  .S2    loc_1180F510, B3, 2  ; XREF OUT: 0x1180F510:loc_1180F510
loc_1180F510:
  ; XREF IN: 0x1180F50C(Code_Near_Jump)
  1180F510  6E490000                  LDW     .D2    *B14(124h), B0  ; XREF OUT: 0x1182D62C:dword_1182D62C
  1180F514  00400000                  NOP            3
loc_1180F518:
  ; XREF IN: 0x1180F4EC(Code_Near_Jump)
  1180F518  6E0C                      NOP
  1180F51A  67EA                [!B0] MVK     .L2    1, B4
  1180F51C  002000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  1180F520  10050020          ||[B0]  B       .S1    loc_1180F548  ; XREF OUT: 0x1180F548:loc_1180F548
  1180F524  7E490032            [!B0] STW     .D2    B4, *B14(124h)  ; XREF OUT: 0x1182D62C:dword_1182D62C
  1180F528  6E4A0020            [B0]  LDW     .D2    *B14(128h), B0  ; XREF OUT: 0x1182D630:dword_1182D630
  1180F52C  00400000                  NOP            3
  1180F530  10D4E10F                  B       .S1    sub_118003C0  ; XREF OUT: 0x118003C0:sub_118003C0
  1180F534  28843102                  MVK     .S1    6308h, A4
  1180F538  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11816308:unk_11816308
  1180F53C  62418801                  ADDKPC  .S2    loc_1180F540, B3, 2  ; XREF OUT: 0x1180F540:loc_1180F540
loc_1180F540:
  ; XREF IN: 0x1180F53C(Code_Near_Jump)
  1180F540  6E4A0000                  LDW     .D2    *B14(128h), B0  ; XREF OUT: 0x1182D630:dword_1182D630
  1180F544  00400000                  NOP            3
loc_1180F548:
  ; XREF IN: 0x1180F520(Code_Near_Jump)
  1180F548  6E0C                      NOP
  1180F54A  67EA                [!B0] MVK     .L2    1, B4
  1180F54C  10070020          ||[B0]  B       .S1    loc_1180F578  ; XREF OUT: 0x1180F578:loc_1180F578
  1180F550  7E4A0032            [!B0] STW     .D2    B4, *B14(128h)  ; XREF OUT: 0x1182D630:dword_1182D630
  1180F554  6E4B0020            [B0]  LDW     .D2    *B14(12Ch), B0  ; XREF OUT: 0x1182D634:dword_1182D634
  1180F558  00400000                  NOP            3
  1180F55C  200080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  1180F560  10CCE10F                  B       .S1    sub_118003C0  ; XREF OUT: 0x118003C0:sub_118003C0
  1180F564  28983102                  MVK     .S1    6330h, A4
  1180F568  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11816330:unk_11816330
  1180F56C  62418401                  ADDKPC  .S2    loc_1180F570, B3, 2  ; XREF OUT: 0x1180F570:loc_1180F570
loc_1180F570:
  ; XREF IN: 0x1180F56C(Code_Near_Jump)
  1180F570  6E4B0000                  LDW     .D2    *B14(12Ch), B0  ; XREF OUT: 0x1182D634:dword_1182D634
  1180F574  00400000                  NOP            3
loc_1180F578:
  ; XREF IN: 0x1180F54C(Code_Near_Jump)
  1180F578  6E0C                      NOP
  1180F57A  67EA                [!B0] MVK     .L2    1, B4
  1180F57C  002000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  1180F580  10050020          ||[B0]  B       .S1    loc_1180F5A8  ; XREF OUT: 0x1180F5A8:loc_1180F5A8
  1180F584  7E4B0032            [!B0] STW     .D2    B4, *B14(12Ch)  ; XREF OUT: 0x1182D634:dword_1182D634
  1180F588  6E4C0020            [B0]  LDW     .D2    *B14(130h), B0  ; XREF OUT: 0x1182D638:dword_1182D638
  1180F58C  00400000                  NOP            3
  1180F590  10C8E10F                  B       .S1    sub_118003C0  ; XREF OUT: 0x118003C0:sub_118003C0
  1180F594  28AC3102                  MVK     .S1    6358h, A4
  1180F598  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11816358:unk_11816358
  1180F59C  62418801                  ADDKPC  .S2    loc_1180F5A0, B3, 2  ; XREF OUT: 0x1180F5A0:loc_1180F5A0
loc_1180F5A0:
  ; XREF IN: 0x1180F59C(Code_Near_Jump)
  1180F5A0  6E4C0000                  LDW     .D2    *B14(130h), B0  ; XREF OUT: 0x1182D638:dword_1182D638
  1180F5A4  00400000                  NOP            3
loc_1180F5A8:
  ; XREF IN: 0x1180F580(Code_Near_Jump)
  1180F5A8  6E0C                      NOP
  1180F5AA  67EA                [!B0] MVK     .L2    1, B4
  1180F5AC  10070020          ||[B0]  B       .S1    loc_1180F5D8  ; XREF OUT: 0x1180F5D8:loc_1180F5D8
  1180F5B0  7E4C0032            [!B0] STW     .D2    B4, *B14(130h)  ; XREF OUT: 0x1182D638:dword_1182D638
  1180F5B4  6E4D0020            [B0]  LDW     .D2    *B14(134h), B0  ; XREF OUT: 0x1182D63C:dword_1182D63C
  1180F5B8  00400000                  NOP            3
  1180F5BC  200080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  1180F5C0  10C0E10F                  B       .S1    sub_118003C0  ; XREF OUT: 0x118003C0:sub_118003C0
  1180F5C4  28C03102                  MVK     .S1    6380h, A4
  1180F5C8  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11816380:unk_11816380
  1180F5CC  62418401                  ADDKPC  .S2    loc_1180F5D0, B3, 2  ; XREF OUT: 0x1180F5D0:loc_1180F5D0
loc_1180F5D0:
  ; XREF IN: 0x1180F5CC(Code_Near_Jump)
  1180F5D0  6E4D0000                  LDW     .D2    *B14(134h), B0  ; XREF OUT: 0x1182D63C:dword_1182D63C
  1180F5D4  00400000                  NOP            3
loc_1180F5D8:
  ; XREF IN: 0x1180F5AC(Code_Near_Jump)
  1180F5D8  6E0C                      NOP
  1180F5DA  67EA                [!B0] MVK     .L2    1, B4
  1180F5DC  002000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  1180F5E0  10050020          ||[B0]  B       .S1    loc_1180F608  ; XREF OUT: 0x1180F608:loc_1180F608
  1180F5E4  7E4D0032            [!B0] STW     .D2    B4, *B14(134h)  ; XREF OUT: 0x1182D63C:dword_1182D63C
  1180F5E8  6E4E0020            [B0]  LDW     .D2    *B14(138h), B0  ; XREF OUT: 0x1182D640:dword_1182D640
  1180F5EC  00400000                  NOP            3
  1180F5F0  10BCE10F                  B       .S1    sub_118003C0  ; XREF OUT: 0x118003C0:sub_118003C0
  1180F5F4  28D43102                  MVK     .S1    63A8h, A4
  1180F5F8  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x118163A8:unk_118163A8
  1180F5FC  62418801                  ADDKPC  .S2    loc_1180F600, B3, 2  ; XREF OUT: 0x1180F600:loc_1180F600
loc_1180F600:
  ; XREF IN: 0x1180F5FC(Code_Near_Jump)
  1180F600  6E4E0000                  LDW     .D2    *B14(138h), B0  ; XREF OUT: 0x1182D640:dword_1182D640
  1180F604  00400000                  NOP            3
loc_1180F608:
  ; XREF IN: 0x1180F5E0(Code_Near_Jump)
  1180F608  6E0C                      NOP
  1180F60A  67EA                [!B0] MVK     .L2    1, B4
  1180F60C  20811420          ||[B0]  BNOP    .S1    loc_1180F628, 4  ; XREF OUT: 0x1180F628:loc_1180F628
  1180F610  7E4E0032            [!B0] STW     .D2    B4, *B14(138h)  ; XREF OUT: 0x1182D640:dword_1182D640
  1180F614  10B8E10F                  B       .S1    sub_118003C0  ; XREF OUT: 0x118003C0:sub_118003C0
  1180F618  28E83102                  MVK     .S1    63D0h, A4
  1180F61C  200080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  1180F620  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x118163D0:unk_118163D0
  1180F624  62418201                  ADDKPC  .S2    loc_1180F628, B3, 2  ; XREF OUT: 0x1180F628:loc_1180F628
loc_1180F628:
  ; XREF IN: 0x1180F60C(Code_Near_Jump), 0x1180F624(Code_Near_Jump)
  1180F628  EC340000                  LDW     .D2    *B15(0D0h), A0
  1180F62C  2BC0B1C2            [A0]  MVK     .S2    6380h, B5
  1180F630  285CB1C1          ||[A0]  MVK     .S1    62B8h, A3
  1180F634  2B9831C2            [A0]  MVK     .S2    6330h, B4
  1180F638  E8C088C1          ||[A0]  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x118162B8:unk_118162B8
  1180F63C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  1180F640  2141B2D4            [!A0] BNOP    .S1    loc_11810908, 2  ; XREF OUT: 0x11810908:loc_11810908
  1180F644  EAC088C2          ||[A0]  MVKH    .S2    11810000h, B5  ; XREF OUT: 0x11816380:unk_11816380
  1180F648  EAC008C2            [A0]  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11816330:unk_11816330
  1180F64C  D81F14C7            [A0]  MV      .L1X   B5, A14
  1180F650  D81F90C5            [A0]  MV      .L1X   B4, A11
  1180F654  2E400100                  LDB     .D2    *B14(140h), B0  ; XREF OUT: 0x1182D648:byte_1182D648
  1180F658  00600000                  NOP            4
  1180F65C  20A13430            [!B0] BNOP    .S1    loc_1180F710, 5  ; XREF OUT: 0x1180F710:loc_1180F710
  1180F660  5AA30002                  MVK     .L2    0, B4
  1180F664  3E400102                  STB     .D2    B4, *B14(140h)  ; XREF OUT: 0x1182D648:byte_1182D648
  1180F668  10CFE10F                  B       .S1    sub_118004D8  ; XREF OUT: 0x118004D8:sub_118004D8
  1180F66C  2A163102                  MVK     .S2    622Ch, B4
  1180F670  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x1181622C:off_1181622C
  1180F674  62218701                  ADDKPC  .S2    loc_1180F67C, B3, 1  ; XREF OUT: 0x1180F67C:loc_1180F67C
  1180F678  D80F0C02                  MV      .L1    A3, A4
loc_1180F67C:
  ; XREF IN: 0x1180F674(Code_Near_Jump)
  1180F67C  2A223102                  MVK     .S2    6244h, B4
  1180F680  EBC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11816244:off_11816244
  1180F684  28703102          ||      MVK     .S1    62E0h, A4
  1180F688  13CBE11F                  CALLP   .S2    sub_118004D8, B3  ; XREF OUT: 0x118004D8:sub_118004D8
  1180F68C  DB0F1005          ||      MV      .L2    B4, B10
  1180F690  E8C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x118162E0:unk_118162E0
  1180F694  28843102                  MVK     .S1    6308h, A4
  1180F698  13CBE11F                  CALLP   .S2    sub_118004D8, B3  ; XREF OUT: 0x118004D8:sub_118004D8
  1180F69C  E9C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11816308:unk_11816308
  1180F6A0  DA0F2802          ||      MV      .L2    B10, B4
  1180F6A4  13C7E11F                  CALLP   .S2    sub_118004D8, B3  ; XREF OUT: 0x118004D8:sub_118004D8
  1180F6A8  0785              ||      MV      .L2    B10, B4
  1180F6AA  8685              ||      MV      .L1    A11, A4
  1180F6AC  28E83102                  MVK     .S1    63D0h, A4
  1180F6B0  13C7E11F                  CALLP   .S2    sub_118004D8, B3  ; XREF OUT: 0x118004D8:sub_118004D8
  1180F6B4  E9C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x118163D0:unk_118163D0
  1180F6B8  DA0F2802          ||      MV      .L2    B10, B4
  1180F6BC  100080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  1180F6C0  28283105                  MVK     .S1    6250h, A10
  1180F6C4  E8C00805                  MVKH    .S1    11810000h, A10  ; XREF OUT: 0x11816250:off_11816250
  1180F6C8  28AC3102                  MVK     .S1    6358h, A4
  1180F6CC  13C3E11F                  CALLP   .S2    sub_118004D8, B3  ; XREF OUT: 0x118004D8:sub_118004D8
  1180F6D0  DB1F2802          ||      MV      .L2X   A10, B4
  1180F6D4  E9C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11816358:unk_11816358
  1180F6D8  01000000          ||      NOP
  1180F6DC  00000000          ||      NOP
  1180F6E0  13BFE11F                  CALLP   .S2    sub_118004D8, B3  ; XREF OUT: 0x118004D8:sub_118004D8
  1180F6E4  0795              ||      MV      .L2X   A10, B4
  1180F6E6  0687              ||      MV      .L1    A14, A4
  1180F6E8  28D43102                  MVK     .S1    63A8h, A4
  1180F6EC  13BFE11F                  CALLP   .S2    sub_118004D8, B3  ; XREF OUT: 0x118004D8:sub_118004D8
  1180F6F0  E9C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x118163A8:unk_118163A8
  1180F6F4  0795              ||      MV      .L2X   A10, B4
  1180F6F6  A606                      MVK     .L1    0, A5
  1180F6F8  1202              ||      MVK     .S1    0, A4
  1180F6FA  2706                      MVK     .L2    0, B4
  1180F6FC  040840EC          .fphead n, l, W, BU, nobr, nosat, 1100010b
  1180F700  6FDA                      MVC     .S2    B4, ILC
  1180F702  670C                      SPLOOPD        1
  1180F704  5810BD01          ||      ADD     .L1X   8, B15, A3
  1180F708  44370C02                  STDW    .D1    A5:A4, *A3++(8)
  1180F70C  00400308                  SPKERNEL        1,0
loc_1180F710:
  ; XREF IN: 0x1180F65C(Code_Near_Jump)
  1180F710  6E4F0000                  LDW     .D2    *B14(13Ch), B0  ; XREF OUT: 0x1182D644:dword_1182D644
  1180F714  2726                      MVK     .L2    1, B4
  1180F716  6E4C                      NOP            3
  1180F718  7E4F0032            [!B0] STW     .D2    B4, *B14(13Ch)  ; XREF OUT: 0x1182D644:dword_1182D644
  1180F71C  020020E4          .fphead n, l, W, BU, nobr, nosat, 0100001b
  1180F720  2B04B232            [!B0] MVK     .S2    6408h, B5
  1180F724  5AA30032          ||[!B0] MVK     .L2    0, B4
  1180F728  EAC08832            [!B0] MVKH    .S2    11810000h, B5  ; XREF OUT: 0x11816408:unk_11816408
  1180F72C  F6021432            [!B0] STW     .D2    B4, *B5
  1180F730  28203005                  MVK     .S1    6040h, A10
  1180F734  E8C00805                  MVKH    .S1    11810000h, A10  ; XREF OUT: 0x11816040:unk_11816040
  1180F738  6402A801                  LDW     .D1    *A10, A3
  1180F73C  1E410102                  LDBU    .D2    *B14(141h), B4  ; XREF OUT: 0x1182D649:byte_1182D649
  1180F740  00400000                  NOP            3
  1180F744  08188E01                  EXTU    .S1    A3, 16, 24, A3
  1180F748  787A1000                  CMPEQ   .L1X   A3, B4, A0
  1180F74C  3C4181D1            [!A0] STB     .D2    A3, *B14(141h)  ; XREF OUT: 0x1182D649:byte_1182D649
  1180F750  08188FD1            [!A0] EXTU    .S1    A3, 24, 24, A3
  1180F754  38098CD1            [!A0] INTSPU  .L1    A3, A3
  1180F758  AA4040D2            [!A0] MVK     .S2    0FFFF8081h, B4
  1180F75C  6AC01DD2            [!A0] MVKH    .S2    3B800000h, B4
  1180F760  2A04B2D2            [!A0] MVK     .S2    6408h, B5
  1180F764  EAC088D2            [!A0] MVKH    .S2    11810000h, B5  ; XREF OUT: 0x11816408:unk_11816408
  1180F768  029E0CD2            [!A0] MPYSP   .M2X   B4, A3, B4
  1180F76C  00400000                  NOP            3
  1180F770  F60214D2            [!A0] STW     .D2    B4, *B5
  1180F774  7E5100D2            [!A0] STW     .D2    B4, *B14(144h)  ; XREF OUT: 0x1182D64C:dword_1182D64C
  1180F778  1099F70F                  B       .S1    sub_1180B428  ; XREF OUT: 0x1180B428:sub_1180B428
  1180F77C  6C650102                  LDW     .D2    *B14(594h), A4  ; XREF OUT: 0x1182DA9C:dword_1182DA9C
  1180F780  62618101                  ADDKPC  .S2    loc_1180F784, B3, 3  ; XREF OUT: 0x1180F784:loc_1180F784
loc_1180F784:
  ; XREF IN: 0x1180F780(Code_Near_Jump)
  1180F784  EC340006                  LDW     .D2    *B15(0D0h), A12
  1180F788  6E6C                      NOP            4
  1180F78A  0686                      MV      .L1    A12, A4
  1180F78C  1268FC1F          ||      CALLP   .S2    sub_1180DAC0, B3  ; XREF OUT: 0x1180DAC0:sub_1180DAC0
  1180F790  DA1F1005                  MV      .L2X   A4, B10
  1180F794  6E650102                  LDW     .D2    *B14(594h), B4  ; XREF OUT: 0x1182DA9C:dword_1182DA9C
  1180F798  A706                      MVK     .L2    0, B5
  1180F79A  6E4C                      NOP            3
  1180F79C  200080E8          .fphead n, l, W, BU, nobr, nosat, 1000100b
  1180F7A0  55D2                      STB     .D2    B5, *B4(6)
  1180F7A2  0686                      MV      .L1    A12, A4
  1180F7A4  1322FE1F          ||      CALLP   .S2    sub_1180E8B0, B3  ; XREF OUT: 0x1180E8B0:sub_1180E8B0
  1180F7A8  DA0F2802          ||      MV      .L2    B10, B4
  1180F7AC  2A4A0102                  MVK     .S2    294h, B4
  1180F7B0  28800102                  MVK     .S1    300h, A4
  1180F7B4  7890110A                  ADD     .L1X   A12, B4, A20
  1180F7B8  79909106                  ADD     .L1X   A12, B4, A13
  1180F7BC  020020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  1180F7C0  E181B009          ||      ADD     .S1    A4, A12, A19
  1180F7C4  5AA38005          ||      MVK     .L2    0, B11
  1180F7C8  2933B308                  MVK     .S1    6666h, A17
  1180F7CC  FC0A0019          ||      ADDAW   .D1X   B15, 0Ah, A18
  1180F7D0  69739F08                  MVKH    .S1    3EE60000h, A17
  1180F7D4  59A3A000          ||      MVK     .L1    8, A1
  1180F7D8  C11D2A06          ||      SUBAW   .D1    A10, 10h, A12
  1180F7DC  00000000          ||      NOP
loc_1180F7E0:
  ; XREF IN: 0x1180F918(Code_Near_Jump)
  1180F7E0  65023002                  LDW     .D1    *A12, A4
  1180F7E4  6E660002          ||      LDW     .D2    *B14(198h), B4  ; XREF OUT: 0x1182D6A0:dword_1182D6A0
  1180F7E8  28008201                  MVK     .S1    400h, A3
  1180F7EC  6E678002                  LDW     .D2    *B14(19Ch), B5  ; XREF OUT: 0x1182D6A4:dword_1182D6A4
  1180F7F0  6E2C                      NOP            2
  1180F7F2  4706                      MV      .L2    B4, B8
  1180F7F4  786F1000          ||      AND     .L1    A3, A4, A0
  1180F7F8  2ADBB4D3            [!A0] MVK     .S2    69B6h, B7
  1180F7FC  000200E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  1180F800  AA9552D3            [!A0] MVK     .S2    0FFFFA52Bh, B6
  1180F804  6AF59FD3            [!A0] MVKH    .S2    3FEA0000h, B7
  1180F808  6ADB04D3            [!A0] MVKH    .S2    9B60000h, B6
  1180F80C  B20519D3            [!A0] MPYSPDP .M2    B8, B7:B6, B7:B6
  1180F810  00A00000                  NOP            6
  1180F814  3AC11CD4            [!A0] DPSP    .L2    B7:B6, B8
  1180F818  A89552D2            [!A0] MVK     .S1    0FFFFA52Bh, A4
  1180F81C  28DBB4D2            [!A0] MVK     .S1    69B6h, A5
  1180F820  68DB04D2            [!A0] MVKH    .S1    9B60000h, A4
  1180F824  68F59FD2            [!A0] MVKH    .S1    3FEA0000h, A5
  1180F828  2A719BD9            [!A0] MVK     .S2    36E2h, B19
  1180F82C  B29510D3            [!A0] MPYSPDP .M2X   B4, A5:A4, B7:B6
  1180F830  AA9621D9            [!A0] MVK     .S2    432Dh, B18
  1180F834  6A8D9FD9            [!A0] MVKH    .S2    3F1A0000h, B19
  1180F838  6A8E75D9            [!A0] MVKH    .S2    0EB1C0000h, B18
  1180F83C  5AA304C0            [A0]  MVK     .L2    1, B0
  1180F840  00200000                  NOP            2
  1180F844  3AC19CD3            [!A0] DPSP    .L2    B7:B6, B7
  1180F848  00400000                  NOP            3
  1180F84C  A2001CD8            [!A0] SPDP    .S2    B7, B17:B16
  1180F850  00000000                  NOP
  1180F854  A20A4AD0            [!A0] CMPLTDP .S2    B17:B16, B19:B18, B0
  1180F858  00000000                  NOP
  1180F85C  7E668033            [!B0] STW     .D2    B7, *B14(198h)  ; XREF OUT: 0x1182D6A0:dword_1182D6A0
  1180F860  DA0F2CC0            [A0]  MV      .L2    B11, B0
  1180F864  7E668025            [B0]  STW     .D2    B11, *B14(198h)  ; XREF OUT: 0x1182D6A0:dword_1182D6A0
  1180F868  D81FAC21            [B0]  MV      .L1X   B11, A3
  1180F86C  7C678021            [B0]  STW     .D2    A3, *B14(19Ch)  ; XREF OUT: 0x1182D6A4:dword_1182D6A4
  1180F870  DA0F2C24            [B0]  MV      .L2    B11, B8
  1180F874  2A1E0002                  MVK     .S2    3Ch, B4
  1180F878  FAAA10C0            [A0]  CMPLT   .L2    B5, B4, B0
  1180F87C  5AA304D0            [!A0] MVK     .L2    1, B0
  1180F880  7E670032            [!B0] STW     .D2    B4, *B14(19Ch)  ; XREF OUT: 0x1182D6A4:dword_1182D6A4
  1180F884  28A75932            [!B0] MVK     .S1    0FFFFB34Eh, A4
  1180F888  A88CAB32            [!B0] MVK     .S1    5719h, A5
  1180F88C  E8702632            [!B0] MVKH    .S1    4CE10000h, A4
  1180F890  E8F79F32            [!B0] MVKH    .S1    3FEF0000h, A5
  1180F894  2A6B8E38            [!B0] MVK     .S2    1CD6h, B17
  1180F898  B2151139            [!B0] MPYSPDP .M2X   B8, A5:A4, B19:B18
  1180F89C  2A204B38            [!B0] MVK     .S2    0FFFF9640h, B16
  1180F8A0  EACA9F38            [!B0] MVKH    .S2    3F950000h, B17
  1180F8A4  EAE42D38            [!B0] MVKH    .S2    5BC90000h, B16
  1180F8A8  00400000                  NOP            3
  1180F8AC  1A034A38            [!B0] ADDDP   .L2    B17:B16, B19:B18, B17:B16
  1180F8B0  00A00000                  NOP            6
  1180F8B4  3A014634            [!B0] DPSP    .L2    B17:B16, B8
  1180F8B8  00400000                  NOP            3
  1180F8BC  7E660034            [!B0] STW     .D2    B8, *B14(198h)  ; XREF OUT: 0x1182D6A0:dword_1182D6A0
  1180F8C0  DA0F2CD0            [!A0] MV      .L2    B11, B0
  1180F8C4  5A201422            [B0]  ADD     .L2    1, B5, B4
  1180F8C8  7E670022            [B0]  STW     .D2    B4, *B14(19Ch)  ; XREF OUT: 0x1182D6A4:dword_1182D6A4
  1180F8CC  7F668025            [B0]  STW     .D2    B11, *B14(198h)  ; XREF OUT: 0x1182D6A0:dword_1182D6A0
  1180F8D0  DA0F2C24          ||[B0]  MV      .L2    B11, B8
  1180F8D4  90EDE10F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  1180F8D8  0785                      MV      .L2    B10, B4
  1180F8DA  8685                      MV      .L1    A11, A4
  1180F8DC  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  1180F8E0  62418101                  ADDKPC  .S2    loc_1180F8E4, B3, 2  ; XREF OUT: 0x1180F8E4:loc_1180F8E4
loc_1180F8E4:
  ; XREF IN: 0x1180F8E0(Code_Near_Jump)
  1180F8E4  6402CC01                  LDW     .D1    *A19, A3
  1180F8E8  18629001                  ADDSP   .L1    A3, A4, A3
  1180F8EC  00400000                  NOP            3
  1180F8F0  007EA001                  MPYSP   .M1X   A3, B8, A3
  1180F8F4  00400000                  NOP            3
  1180F8F8  002E8E01                  MPYSP   .M1    A17, A3, A3
  1180F8FC  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  1180F900  00400000                  NOP            3
  1180F904  7436C801                  STW     .D1    A3, *A18++(4)
  1180F908  7436D001                  STW     .D1    A3, *A20++(4)
  1180F90C  D81FAC01                  MV      .L1X   B11, A3
  1180F910  7436CC01                  STW     .D1    A3, *A19++(4)
  1180F914  58E08700                  SUB     .L1    A1, 1, A1
  1180F918  20A1B88F            [A1]  BNOP    .S1    loc_1180F7E0, 5  ; XREF OUT: 0x1180F7E0:loc_1180F7E0
  1180F91C  5AA30402                  MVK     .L2    1, B4
  1180F920  BE480002                  STB     .D2    B4, *B15(48h)
  1180F924  6E560002                  LDW     .D2    *B14(158h), B4  ; XREF OUT: 0x1182D660:dword_1182D660
  1180F928  00600000                  NOP            4
  1180F92C  DA481000                  CMPGT   .L2    2, B4, B0
  1180F930  21819C30            [!B0] BNOP    .S1    loc_1180FB90, 4  ; XREF OUT: 0x1180FB90:loc_1180FB90
  1180F934  ED348031          ||[!B0] LDW     .D2    *B15(0D0h), A3
  1180F938  2A5C8132          ||[!B0] MVK     .S2    2B8h, B5
  1180F93C  7AB00C36            [!B0] ADD     .L2X   B5, A3, B12
  1180F940  11A6FE0F                  B       .S1    sub_1180EE70  ; XREF OUT: 0x1180EE70:sub_1180EE70
  1180F944  2A00B202          ||      MVK     .S2    6400h, B5
  1180F948  EAC08802                  MVKH    .S2    11810000h, B5  ; XREF OUT: 0x11816400:unk_11816400
  1180F94C  4672                      MV      .L1X   B4, A3
  1180F94E  C692                      MV      .L1X   B5, A4
  1180F950  407C1002                  ADDAW   .D1    A4, A3, A4
  1180F954  62018601                  ADDKPC  .S2    loc_1180F958, B3, 0  ; XREF OUT: 0x1180F958:loc_1180F958
loc_1180F958:
  ; XREF IN: 0x1180F954(Code_Near_Jump)
  1180F958  5AA30002                  MVK     .L2    0, B4
  1180F95C  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  1180F960  6A401F02                  MVKH    .S2    3E800000h, B4
  1180F964  029E1003                  MPYSP   .M2X   B4, A4, B6
  1180F968  6C658102                  LDW     .D2    *B14(594h), A5  ; XREF OUT: 0x1182DA9C:dword_1182DA9C
  1180F96C  C682                      MV      .L1    A5, A4
  1180F96E  0C42                      LDHU    .D1    *A4(4), A0
  1180F970  20A1C6D0            [!A0] BNOP    .S1    loc_1180FAEC, 5  ; XREF OUT: 0x1180FAEC:loc_1180FAEC
  1180F974  3C48                      LDW     .D1    *A4(28h), A3
  1180F976  A651                      CMPGT   .L1    0, A3, A0
  1180F978  20A1C0C0            [A0]  BNOP    .S1    loc_1180FAE0, 5  ; XREF OUT: 0x1180FAE0:loc_1180FAE0
  1180F97C  000012E5          .fphead p, l, W, BU, nobr, nosat, 0101000b
  1180F980  64021003                  LDW     .D1    *A4, A6
  1180F984  580F8F01                  AND     .L1    -8, A3, A3
  1180F988  6E4C                      NOP            3
  1180F98A  3063                      ADD     .L1    A3, A6, A3
  1180F98C  6C40                      LDW     .D1    *A4(8), A6
  1180F98E  4CB0                      LDW     .D1    *A4(14h), B4
  1180F990  00400000                  NOP            3
  1180F994  786A1803                  CMPEQ   .L1    A3, A6, A6
  1180F998  797A9003                  CMPEQ   .L1X   A3, B4, A7
  1180F99C  000080E1          .fphead n, l, W, BU, nobr, nosat, 0001100b
  1180F9A0  6EFB              ||      XOR     .S1    A6, 1, A6
  1180F9A2  88C7                      AND     .L1    A6, A7, A0
  1180F9A4  281000C3            [A0]  MVK     .S1    20h, A6
  1180F9A8  24CB10C3            [A0]  LDNDW   .D1    *A4[A6], A7:A6
  1180F9AC  746390C3            [A0]  STNDW   .D1    A7:A6, *A4(18h)
  1180F9B0  64A210C3            [A0]  LDW     .D1    *A4(14h), A6
  1180F9B4  744210C3            [A0]  STW     .D1    A6, *A4(8)
  1180F9B8  4C50                      LDW     .D1    *A4(8), B4
  1180F9BA  E995                      CMPEQ   .L2X   B4, A3, B0
  1180F9BC  000030E8          .fphead p, l, W, BU, nobr, nosat, 1000001b
  1180F9C0  75829031            [!B0] STW     .D1    A3, *A4(10h)
  1180F9C4  DA0FAC32          ||[!B0] MV      .L2    B11, B5
  1180F9C8  64429121            [B0]  LDW     .D1    *A4(28h), A3
  1180F9CC  00600000                  NOP            4
  1180F9D0  58EF8C21            [B0]  AND     .L1    7, A3, A3
  1180F9D4  78808C21            [B0]  ADD     .L1    A4, A3, A3
  1180F9D8  16028F22            [B0]  LDBU    .D1    *A3(18h), B5
  1180F9DC  04429021            [B0]  LDHU    .D1    *A4(4), A3
  1180F9E0  D81F2C30            [!B0] MV      .L1X   B11, A0
  1180F9E4  00400000                  NOP            3
  1180F9E8  D8CB0D20            [B0]  CMPLTU  .L1    0Eh, A3, A0
  1180F9EC  21810C00                  BNOP    .S1    loc_1180F9F8, 4  ; XREF OUT: 0x1180F9F8:loc_1180F9F8
  1180F9F0  5A0011C2          ||[A0]  ADD     .L2    8, B4, B4
  1180F9F4  768210C2            [A0]  STW     .D1    B4, *A4(10h)
loc_1180F9F8:
  ; XREF IN: 0x1180F9EC(Code_Near_Jump)
  1180F9F8  3C42                      LDHU    .D1    *A4(4), A3
  1180F9FA  6E6C                      NOP            4
  1180F9FC  000002E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  1180FA00  582F0C00                  AND     .L1    1, A3, A0
  1180FA04  5AEF15D2            [!A0] AND     .L2    15, B5, B4
  1180FA08  0A1893D2            [!A0] EXTU    .S2    B4, 24, 24, B5
  1180FA0C  0A9896C2            [A0]  EXTU    .S2    B5, 20, 24, B5
  1180FA10  644291C1            [A0]  LDW     .D1    *A4(28h), A3
  1180FA14  58208CC1            [A0]  ADD     .L1    1, A3, A3
  1180FA18  744291C1            [A0]  STW     .D1    A3, *A4(28h)
  1180FA1C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  1180FA20  3C42                      LDHU    .D1    *A4(4), A3
  1180FA22  6E6C                      NOP            4
  1180FA24  B0ED                      ADD     .L1    -1, A3, A3
  1180FA26  3442                      STH     .D1    A3, *A4(4)
  1180FA28  5AEF1502                  AND     .L2    15, B5, B4
  1180FA2C  0A181302                  EXTU    .S2    B4, 24, 24, B4
  1180FA30  282E4503                  MVK     .S1    0FFFF8A5Ch, A6
  1180FA34  E8C00803                  MVKH    .S1    11810000h, A6  ; XREF OUT: 0x11818A5C:unk_11818A5C
  1180FA38  64021802                  LDW     .D1    *A6, A4
  1180FA3C  000062E0          .fphead n, l, W, BU, nobr, nosat, 0000011b
  1180FA40  280C8B01                  MVK     .S1    1618h, A3
  1180FA44  68C18801                  MVKH    .S1    11820000h, A3  ; XREF OUT: 0x11821618:flt_11821618
  1180FA48  5AA30404                  MVK     .L2    1, B8
  1180FA4C  5AEF9403                  AND     .L2    7, B5, B7
  1180FA50  048A8C01                  LDHU    .D1    *A3[A4], A3
  1180FA54  42FAA003                  ADDAH   .D2    B8, B7, B7
  1180FA58  00400000                  NOP            3
  1180FA5C  807E9C01                  MPYUS   .M1X   A3, B7, A3
  1180FA60  6E0C                      NOP
  1180FA62  B025                      ADD     .L1    1, A3, A3
  1180FA64  A0698C01                  SHRU    .S1    A3, 3, A3
  1180FA68  581F1500                  AND     .L1X   8, B5, A0
  1180FA6C  58809BD3            [!A0] SUB     .L1    A6, 4, A7
  1180FA70  64029CD3            [!A0] LDW     .D1    *A7, A7
  1180FA74  78609CD1            [!A0] ADD     .L1    A3, A7, A3
  1180FA78  5A909BC2            [A0]  SUB     .L2X   B6, 4, B5
  1180FA7C  000030E0          .fphead p, l, W, BU, nobr, nosat, 0000001b
  1180FA80  E60294C2            [A0]  LDW     .D2    *B5, B5
  1180FA84  F8B28CC1            [A0]  SUB     .L1X   B5, A3, A3
  1180FA88  2A00C002                  MVK     .S2    0FFFF8000h, B5
  1180FA8C  6E0C                      NOP
  1180FA8E  887E                      CMPLT   .L1X   A3, B5, A0
  1180FA90  2800C0C1            [A0]  MVK     .S1    0FFFF8000h, A3
  1180FA94  A706                      MVK     .L2    0, B5
  1180FA96  A3EA                      SET     .S2    B5, 15, 15, B5
  1180FA98  FAB80C00                  CMPGT   .L2X   B5, A3, B0
  1180FA9C  000010E5          .fphead p, l, W, BU, nobr, nosat, 0101000b
  1180FAA0  A8FFBF31            [!B0] MVK     .S1    7FFFh, A3
  1180FAA4  708F                      ADD     .L1    -4, A6, A7
  1180FAA6  B401                      STW     .D1    A3, *A7
  1180FAA8  2A649702                  MVK     .S2    2EC8h, B5
  1180FAAC  6AC18802                  MVKH    .S2    11820000h, B5  ; XREF OUT: 0x11822EC8:flt_11822EC8
  1180FAB0  4DB6                      LDB     .D2    *B4[B5], B4
  1180FAB2  6E6C                      NOP            4
  1180FAB4  4092                      ADD     .L1X   A4, B4, A4
  1180FAB6  6E0C                      NOP
  1180FAB8  DA181000                  CMPGT   .L2X   0, A4, B0
  1180FABC  000041E6          .fphead n, l, W, HU, nobr, nosat, 0110010b
  1180FAC0  D81F2C22            [B0]  MV      .L1X   B11, A4
  1180FAC4  292C8033            [!B0] MVK     .S1    58h, A7
  1180FAC8  D81F2C20          ||[B0]  MV      .L1X   B11, A0
  1180FACC  F8881C30            [!B0] CMPGT   .L1    A4, A7, A0
  1180FAD0  292C00C2            [A0]  MVK     .S1    58h, A4
  1180FAD4  CBA2              ||      BNOP    .S2    loc_1180FAD6, 5  ; XREF OUT: 0x1180FAD6:loc_1180FAD6
loc_1180FAD6:
  ; XREF IN: 0x1180FAD4(Code_Near_Jump)
  1180FAD6  4401                      STW     .D1    A4, *A6
  1180FAD8  4BA8                      BNOP    .S2    loc_1180FB02, 5  ; XREF OUT: 0x1180FB02:loc_1180FB02
  1180FADA  E261              ||      EXT     .S1    A3, 16, 16, A3
  1180FADC  009000EC          .fphead n, l, W, BU, br, nosat, 1100000b
loc_1180FAE0:
  ; XREF IN: 0x1180F978(Code_Near_Jump)
  1180FAE0  3C48                      LDW     .D1    *A4(28h), A3
  1180FAE2  6E6C                      NOP            4
  1180FAE4  B025                      ADD     .L1    1, A3, A3
  1180FAE6  3448                      STW     .D1    A3, *A4(28h)
  1180FAE8  4AA4                      BNOP    .S1    loc_1180FB02, 5  ; XREF OUT: 0x1180FB02:loc_1180FB02
  1180FAEA  8675              ||      MV      .L1X   B11, A3
loc_1180FAEC:
  ; XREF IN: 0x1180F970(Code_Near_Jump)
  1180FAEC  8675                      MV      .L1X   B11, A3
  1180FAEE  3442                      STH     .D1    A3, *A4(4)
  1180FAF0  282C4502                  MVK     .S1    0FFFF8A58h, A4
  1180FAF4  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11818A58:unk_11818A58
  1180FAF8  3400                      STW     .D1    A3, *A4
  1180FAFA  4086                      ADD     .L1    4, A4, A4
  1180FAFC  1080E2E9          .fphead n, l, W, BU, br, nosat, 1001111b
  1180FB00  3400                      STW     .D1    A3, *A4
loc_1180FB02:
  ; XREF IN: 0x1180FAD8(Code_Near_Jump), 0x1180FAE8(Code_Near_Jump)
  1180FB02  328B                      MVK     .S1    44, A6
  1180FB04  04421402          ||      LDHU    .D1    *A5(4), A4
  1180FB08  25CA9402                  LDB     .D1    *A5[A6], A5
  1180FB0C  A83CB003          ||      MVK     .S1    6079h, A7
  1180FB10  E8C08803                  MVKH    .S1    11810000h, A7  ; XREF OUT: 0x11816079:unk_11816079
  1180FB14  EC03                      LDBU    .D1    *A7, A6
  1180FB16  C6EF                      MV      .L1    A7, A31
  1180FB18  00000000                  NOP
  1180FB1C  020020E4          .fphead n, l, W, BU, nobr, nosat, 0100001b
  1180FB20  F8AF1002                  OR      .L1    A5, A4, A4
  1180FB24  580A1002                  CMPEQ   .L1    0, A4, A4
  1180FB28  D92D1002                  XOR     .L1    1, A4, A4
  1180FB2C  A0C79B02          ||      AND     .S1    -2, A6, A5
  1180FB30  F88F1402                  OR      .L1    A4, A5, A4
  1180FB34  34027C02                  STB     .D1    A4, *A31
  1180FB38  58098C01                  INTSP   .L1    A3, A3
  1180FB3C  2A3E3102                  MVK     .S2    627Ch, B4
  1180FB40  58A30002                  MVK     .L1    0, A4
  1180FB44  887D1302                  SET     .S1    A4, 27, 29, A4
  1180FB48  008E8C01                  MPYSP   .M1    A4, A3, A3
  1180FB4C  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x1181627C:unk_1181627C
  1180FB50  E6021002                  LDW     .D2    *B4, B4
  1180FB54  2A1D9F02                  MVK     .S2    3E3Ah, B5
  1180FB58  6AAD9E02                  MVKH    .S2    3D5A0000h, B5
  1180FB5C  02BE8C02                  MPYSP   .M2X   B5, A3, B5
  1180FB60  6E56800F                  LDW     .D2    *B14(158h), B31  ; XREF OUT: 0x1182D660:dword_1182D660
  1180FB64  2AFC310F                  MVK     .S2    63F8h, B30
  1180FB68  EAC0080F                  MVKH    .S2    11810000h, B30  ; XREF OUT: 0x118163F8:unk_118163F8
  1180FB6C  028E1402                  MPYSP   .M2    B4, B5, B4
  1180FB70  2A5C8102                  MVK     .S2    2B8h, B5
  1180FB74  00200000                  NOP            2
  1180FB78  1AC21002                  ADDSP   .L2    B6, B4, B4
  1180FB7C  00400000                  NOP            3
  1180FB80  F6EA7B02                  STW     .D2    B4, *B30[B31]
  1180FB84  EC348001                  LDW     .D2    *B15(0D0h), A3
  1180FB88  00600000                  NOP            4
  1180FB8C  7AB00C06                  ADD     .L2X   B5, A3, B12
loc_1180FB90:
  ; XREF IN: 0x1180F930(Code_Near_Jump)
  1180FB90  7AB08C06                  ADD     .L2X   B5, A3, B13
  1180FB94  5AA32002                  MVK     .L2    8, B4
  1180FB98  FE350002                  STW     .D2    B4, *B15(0D4h)
loc_1180FB9C:
  ; XREF IN: 0x11810118(Code_Near_Jump)
  1180FB9C  64022802                  LDW     .D1    *A10, A4
  1180FBA0  6E570002                  LDW     .D2    *B14(15Ch), B4  ; XREF OUT: 0x1182D664:dword_1182D664
  1180FBA4  A605                      MVK     .L1    0, A3
  1180FBA6  A2F1                      SET     .S1    A3, 23, 23, A3
  1180FBA8  6E0C                      NOP
  1180FBAA  0866                      AND     .L1    A3, A4, A0
  1180FBAC  20A134C0            [A0]  BNOP    .S1    loc_1180FC08, 5  ; XREF OUT: 0x1180FC08:loc_1180FC08
  1180FBB0  9091E10F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  1180FBB4  6E580002                  LDW     .D2    *B14(160h), B4  ; XREF OUT: 0x1182D668:dword_1182D668
  1180FBB8  62418901                  ADDKPC  .S2    loc_1180FBC4, B3, 2  ; XREF OUT: 0x1180FBC4:loc_1180FBC4
  1180FBBC  0000C0E0          .fphead n, l, W, BU, nobr, nosat, 0000110b
  1180FBC0  D80F3802                  MV      .L1    A14, A4
loc_1180FBC4:
  ; XREF IN: 0x1180FBB8(Code_Near_Jump)
  1180FBC4  EC348002                  LDW     .D2    *B15(0D0h), A5
  1180FBC8  286C8101                  MVK     .S1    2D8h, A3
  1180FBCC  6E4C                      NOP            3
  1180FBCE  B062                      ADD     .L1    A3, A5, A3
  1180FBD0  76028C05                  STW     .D1    B11, *A3
  1180FBD4  6E510002                  LDW     .D2    *B14(144h), B4  ; XREF OUT: 0x1182D64C:dword_1182D64C
  1180FBD8  A87EA50F                  MVK     .S1    4AFDh, A31
  1180FBDC  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  1180FBE0  E8939F0F                  MVKH    .S1    3F270000h, A31
  1180FBE4  00200000                  NOP            2
  1180FBE8  009E9001                  MPYSP   .M1X   A4, B4, A3
  1180FBEC  00400000                  NOP            3
  1180FBF0  00EE0F02                  MPYSP   .M1    A31, A3, A4
  1180FBF4  00400000                  NOP            3
  1180FBF8  F4023002                  STW     .D2    A4, *B12
  1180FBFC  227E0D00                  CMPEQSP .S2X   B11, A3, B0
  1180FC00  8A89                      BNOP    .S1    loc_1180FC4C, 4  ; XREF OUT: 0x1180FC4C:loc_1180FC4C
  1180FC02  E6C9              ||[!B0] MVK     .L1    0, A3
  1180FC04  BC488031            [!B0] STB     .D2    A3, *B15(48h)
loc_1180FC08:
  ; XREF IN: 0x1180FBAC(Code_Near_Jump)
  1180FC08  9085E10F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  1180FC0C  62618501                  ADDKPC  .S2    loc_1180FC14, B3, 3  ; XREF OUT: 0x1180FC14:loc_1180FC14
  1180FC10  D80F3802                  MV      .L1    A14, A4
loc_1180FC14:
  ; XREF IN: 0x1180FC0C(Code_Near_Jump)
  1180FC14  6E510002                  LDW     .D2    *B14(144h), B4  ; XREF OUT: 0x1182D64C:dword_1182D64C
  1180FC18  A85F9601                  MVK     .S1    2CBFh, A3
  1180FC1C  018020E0          .fphead n, l, W, BU, br, nosat, 0000001b
  1180FC20  EC34800F                  LDW     .D2    *B15(0D0h), A31
  1180FC24  E87E9F01                  MVKH    .S1    3EFD0000h, A3
  1180FC28  286C8102                  MVK     .S1    2D8h, A5
  1180FC2C  009E1002                  MPYSP   .M1X   A4, B4, A4
  1180FC30  00400000                  NOP            3
  1180FC34  006E1002                  MPYSP   .M1    A3, A4, A4
  1180FC38  78A0FC01                  ADD     .L1    A5, A31, A3
  1180FC3C  00200000                  NOP            2
  1180FC40  74020C02                  STW     .D1    A4, *A3
  1180FC44  58A38001                  MVK     .L1    0, A3
  1180FC48  F402B001                  STW     .D2    A3, *B12
loc_1180FC4C:
  ; XREF IN: 0x1180FC00(Code_Near_Jump)
  1180FC4C  EC348001                  LDW     .D2    *B15(0D0h), A3
  1180FC50  6402A802                  LDW     .D1    *A10, A5
  1180FC54  285A0102                  MVK     .S1    2B4h, A4
  1180FC58  6402B40F                  LDW     .D1    *A13, A31
  1180FC5C  2851770F                  MVK     .S1    0FFFFEEA2h, A30
  1180FC60  78800C02                  ADD     .L1    A4, A3, A4
  1180FC64  085F1503                  EXTU    .S1    A5, 10, 31, A6
  1180FC68  39091802                  INTSPU  .L1    A6, A4
  1180FC6C  093F1503          ||      EXTU    .S1    A5, 9, 31, A6
  1180FC70  64029002          ||      LDW     .D1    *A4, A5
  1180FC74  38091803                  INTSPU  .L1    A6, A6
  1180FC78  A8C2F50E                  MVK     .S1    0FFFFEB85h, A29
  1180FC7C  E827200F                  MVKH    .S1    404F0000h, A30
  1180FC80  008E7C02                  MPYSP   .M1    A4, A31, A4
  1180FC84  00CE9402                  MPYSP   .M1    A6, A5, A5
  1180FC88  E8A4A00E                  MVKH    .S1    41490000h, A29
  1180FC8C  00000000                  NOP
  1180FC90  00CE1302                  MPYSP   .M1    A30, A4, A4
  1180FC94  00AE9701                  MPYSP   .M1    A29, A5, A3
  1180FC98  00400000                  NOP            3
  1180FC9C  18629001                  ADDSP   .L1    A3, A4, A3
  1180FCA0  9071E10F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  1180FCA4  28D43102                  MVK     .S1    63A8h, A4
  1180FCA8  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x118163A8:unk_118163A8
  1180FCAC  62018501                  ADDKPC  .S2    loc_1180FCB4, B3, 0  ; XREF OUT: 0x1180FCB4:loc_1180FCB4
  1180FCB0  C791                      MV      .L2X   A3, B4
  1180FCB2  6E0C                      NOP
loc_1180FCB4:
  ; XREF IN: 0x1180FCAC(Code_Near_Jump)
  1180FCB4  D80F9005                  MV      .L1    A4, A11
  1180FCB8  6E520002                  LDW     .D2    *B14(148h), B4  ; XREF OUT: 0x1182D650:dword_1182D650
  1180FCBC  000010E2          .fphead p, l, W, BU, nobr, nosat, 0010000b
  1180FCC0  5A201002                  ADD     .L2    1, B4, B4
  1180FCC4  7E520002                  STW     .D2    B4, *B14(148h)  ; XREF OUT: 0x1182D650:dword_1182D650
  1180FCC8  13680B10                  CALLP   .S2    sub_11815800, B3  ; XREF OUT: 0x11815800:sub_11815800
  1180FCCC  6D520002          ||      LDW     .D2    *B14(148h), A4  ; XREF OUT: 0x1182D650:dword_1182D650
  1180FCD0  5AA33002          ||      MVK     .L2    12, B4
  1180FCD4  7C520002                  STW     .D2    A4, *B14(148h)  ; XREF OUT: 0x1182D650:dword_1182D650
  1180FCD8  6E520000                  LDW     .D2    *B14(148h), B0  ; XREF OUT: 0x1182D650:dword_1182D650
  1180FCDC  00600000                  NOP            4
  1180FCE0  20A10821            [B0]  BNOP    .S1    loc_11810100, 5  ; XREF OUT: 0x11810100:loc_11810100
  1180FCE4  EC348001                  LDW     .D2    *B15(0D0h), A3
  1180FCE8  6C530002                  LDW     .D2    *B14(14Ch), A4  ; XREF OUT: 0x1182D654:dword_1182D654
  1180FCEC  5AA30002                  MVK     .L2    0, B4
  1180FCF0  8A7D1302                  SET     .S2    B4, 27, 29, B4
  1180FCF4  00200000                  NOP            2
  1180FCF8  409A0C02                  ADDAH   .D1    A3, A4, A4
  1180FCFC  50400002                  ADDK    .S1    128, A4
  1180FD00  44021002                  LDH     .D1    *A4, A4
  1180FD04  C01E8E07                  ADDAD   .D1    A3, 10h, A15
  1180FD08  00400000                  NOP            3
  1180FD0C  58091002                  INTSP   .L1    A4, A4
  1180FD10  00600000                  NOP            4
  1180FD14  029E1005                  MPYSP   .M2X   B4, A4, B10
  1180FD18  00400000                  NOP            3
  1180FD1C  7E570005                  STW     .D2    B10, *B14(15Ch)  ; XREF OUT: 0x1182D664:dword_1182D664
  1180FD20  2808B301                  MVK     .S1    6610h, A3
  1180FD24  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816610:unk_11816610
  1180FD28  D81FA804                  MV      .L1X   B10, A9
  1180FD2C  DA1F0C08                  MV      .L2X   A3, B16
  1180FD30  2E640100                  LDB     .D2    *B14(164h), B0  ; XREF OUT: 0x1182D66C:byte_1182D66C
  1180FD34  21A15230            [!B0] BNOP    .S1    loc_1180FDC4, 5  ; XREF OUT: 0x1180FDC4:loc_1180FDC4
  1180FD38  6E0C              ||      NOP
  1180FD3A  6E0C              ||      NOP
  1180FD3C  001010E8          .fphead p, l, W, BU, nobr, nosat, 1000000b
  1180FD40  29083208                  MVK     .S1    6410h, A16
  1180FD44  87A5              ||      MV      .L2    B11, B5
  1180FD46  1302              ||      MVK     .S2    0, B4
  1180FD48  E9C00808                  MVKH    .S1    11810000h, A16  ; XREF OUT: 0x11816410:unk_11816410
  1180FD4C  3F640102          ||      STB     .D2    B4, *B14(164h)  ; XREF OUT: 0x1182D66C:byte_1182D66C
  1180FD50  8785              ||      MV      .L2    B11, B4
  1180FD52  C6B2                      MV      .L1X   B5, A5
  1180FD54  AB078008          ||      MVK     .S2    0Fh, B17
  1180FD58  5B100D04          ||      ADD     .L2X   8, A3, B8
  1180FD5C  040240E2          .fphead n, l, W, BU, nobr, nosat, 0010010b
  1180FD60  41094203          ||      ADD     .D1    A16, 10h, A6
  1180FD64  A0064002          ||      MV      .S1    A16, A4
  1180FD68  40090E04                  ADD     .D1    A3, 10h, A8
  1180FD6C  41098F03                  ADD     .D1    A3, 18h, A7
  1180FD70  6E0C              ||      NOP
  1180FD72  6E0C              ||      NOP
  1180FD74  6E0C              ||      NOP
  1180FD76  6E0C              ||      NOP
  1180FD78  6E0C              ||      NOP
  1180FD7A  6E0C              ||      NOP
  1180FD7C  001F00EE          .fphead n, l, W, BU, nobr, nosat, 1110000b
  1180FD80  E70D                      SPLOOPD        4
  1180FD82  C7F1              ||      MV      .L2X   A3, B7
  1180FD84  A303C406          ||      MVC     .S2    B17, ILC
  1180FD88  41099301          ||      ADD     .D1    A4, 18h, A3
  1180FD8C  4692              ||      MV      .L1X   B4, A4
  1180FD8E  E62C                      SPMASK         2
  1180FD90  45972002          ||      STDW    .D1    A5:A4, *A8++(20h)
  1180FD94  C7971C02          ||      STDW    .D2    B5:B4, *B7++(20h)
  1180FD98  DA1F4003          ||      MV      .L2X   A16, B6
  1180FD9C  830020E1          .fphead n, l, W, BU, nobr, nosat, 0001001b
  1180FDA0  C7971802                  STDW    .D2    B5:B4, *B6++(20h)
  1180FDA4  44971802          ||      STDW    .D1    A5:A4, *A6++(20h)
  1180FDA8  01000B00                  SPMASK         L2
  1180FDAC  5B10C104          ||      ADD     .L2X   8, A16, B9
  1180FDB0  C7972002          ||      STDW    .D2    B5:B4, *B8++(20h)
  1180FDB4  44971C02          ||      STDW    .D1    A5:A4, *A7++(20h)
  1180FDB8  C7972402                  STDW    .D2    B5:B4, *B9++(20h)
  1180FDBC  44970C02          ||      STDW    .D1    A5:A4, *A3++(20h)
  1180FDC0  00404300                  SPKERNEL        32,0
loc_1180FDC4:
  ; XREF IN: 0x1180FD34(Code_Near_Jump)
  1180FDC4  627E2500                  CMPGTSP .S2X   B11, A9, B0
  1180FDC8  58A38021            [B0]  MVK     .L1    0, A3
  1180FDCC  88FF8F21            [B0]  SET     .S1    A3, 31, 31, A3
  1180FDD0  F82D8D24            [B0]  XOR     .L1    A9, A3, A9
  1180FDD4  6E5A8002                  LDW     .D2    *B14(168h), B5  ; XREF OUT: 0x1182D670:dword_1182D670
  1180FDD8  6E6C                      NOP            4
  1180FDDA  C146                      ADD     .L2    2, B5, B4
  1180FDDC  002000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  1180FDE0  F4AAC004          ||      STW     .D2    A9, *B16[B5]
  1180FDE4  0A391302                  EXTU    .S2    B4, 25, 25, B4
  1180FDE8  7E5A0002                  STW     .D2    B4, *B14(168h)  ; XREF OUT: 0x1182D670:dword_1182D670
  1180FDEC  06B8                      MV      .L1X   B16, A5
  1180FDEE  8695                      MV      .L1X   B11, A4
  1180FDF0  1306                      MVK     .S2    128, B4
  1180FDF2  41CE                      ADD     .L2    -2, B4, B4
  1180FDF4  E70C                      SPLOOPD        2
  1180FDF6  6FDA              ||      MVC     .S2    B4, ILC
  1180FDF8  BC0C                      LDW     .D1    *A5++(4), A3
  1180FDFA  6E6C                      NOP            4
  1180FDFC  000400EF          .fphead n, l, W, BU, nobr, nosat, 1111000b
  1180FE00  A08E0C00                  CMPLTSP .S1    A4, A3, A0
  1180FE04  01404304                  SPKERNEL        2,1
  1180FE08  D80F0CC2          ||[A0]  MV      .L1    A3, A4
  1180FE0C  28A6E101                  MVK     .S1    0FFFFC34Ch, A3
  1180FE10  68089F01                  MVKH    .S1    3E100000h, A3
  1180FE14  608E0C00                  CMPGTSP .S1    A4, A3, A0
  1180FE18  21A10ED0            [!A0] BNOP    .S1    loc_1180FE38, 5  ; XREF OUT: 0x1180FE38:loc_1180FE38
  1180FE1C  7E5800D5          ||[!A0] STW     .D2    B10, *B14(160h)  ; XREF OUT: 0x1182D668:dword_1182D668
  1180FE20  10F80B00                  B       .S1    sub_11815DE0  ; XREF OUT: 0x11815DE0:sub_11815DE0
  1180FE24  62618301                  ADDKPC  .S2    loc_1180FE2C, B3, 3  ; XREF OUT: 0x1180FE2C:loc_1180FE2C
  1180FE28  4792                      MV      .L2X   A4, B4
  1180FE2A  C681              ||      MV      .L1    A3, A4
loc_1180FE2C:
  ; XREF IN: 0x1180FE24(Code_Near_Jump)
  1180FE2C  025E1102                  MPYSP   .M2X   B10, A4, B4
  1180FE30  00400000                  NOP            3
  1180FE34  7E580002                  STW     .D2    B4, *B14(160h)  ; XREF OUT: 0x1182D668:dword_1182D668
loc_1180FE38:
  ; XREF IN: 0x1180FE18(Code_Near_Jump)
  1180FE38  D80FA801                  MV      .L1    A10, A3
  1180FE3C  100080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  1180FE40  64020C02                  LDW     .D1    *A3, A4
  1180FE44  58A3800F                  MVK     .L1    0, A31
  1180FE48  2E6C0102                  LDB     .D2    *B14(16Ch), B4  ; XREF OUT: 0x1182D674:byte_1182D674
  1180FE4C  88D6FE01                  SET     .S1    A31, 22, 22, A3
  1180FE50  6E0C                      NOP
  1180FE52  0866                      AND     .L1    A3, A4, A0
  1180FE54  2A00B2C2            [A0]  MVK     .S2    6400h, B5
  1180FE58  EAC088C2            [A0]  MVKH    .S2    11810000h, B5  ; XREF OUT: 0x11816400:unk_11816400
  1180FE5C  000000E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  1180FE60  E68A94C2            [A0]  LDW     .D2    *B5[B4], B5
  1180FE64  28C58FC1            [A0]  MVK     .S1    1F8Ah, A3
  1180FE68  E8C59FC1            [A0]  MVKH    .S1    3F8B0000h, A3
  1180FE6C  00200000                  NOP            2
  1180FE70  007E94C1            [A0]  MPYSP   .M1X   A3, B5, A3
  1180FE74  00400000                  NOP            3
  1180FE78  1862ACC5            [A0]  ADDSP   .L1    A3, A11, A11
  1180FE7C  58A38401                  MVK     .L1    1, A3
  1180FE80  987F9001                  ANDN    .L1X   A3, B4, A3
  1180FE84  3C6C8101                  STB     .D2    A3, *B14(16Ch)  ; XREF OUT: 0x1182D674:byte_1182D674
  1180FE88  8665                      MV      .L1    A11, A3
  1180FE8A  6E0C                      NOP
  1180FE8C  627E0D00                  CMPGTSP .S2X   B11, A3, B0
  1180FE90  5AA30022            [B0]  MVK     .L2    0, B4
  1180FE94  8AFF1322            [B0]  SET     .S2    B4, 31, 31, B4
  1180FE98  00000000                  NOP
  1180FE9C  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  1180FEA0  F87D9021            [B0]  XOR     .L1X   A3, B4, A3
  1180FEA4  6E5C8002                  LDW     .D2    *B14(170h), B5  ; XREF OUT: 0x1182D678:dword_1182D678
  1180FEA8  2A083202                  MVK     .S2    6410h, B4
  1180FEAC  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11816410:unk_11816410
  1180FEB0  6E2C                      NOP            2
  1180FEB2  35A4                      STW     .D2    A3, *B4[B5]
  1180FEB4  5A201402                  ADD     .L2    1, B5, B4
  1180FEB8  0A391302                  EXTU    .S2    B4, 25, 25, B4
  1180FEBC  000000E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  1180FEC0  7E5C0002                  STW     .D2    B4, *B14(170h)  ; XREF OUT: 0x1182D678:dword_1182D678
  1180FEC4  2908B202                  MVK     .S1    6410h, A5
  1180FEC8  D81F2C02          ||      MV      .L1X   B11, A4
  1180FECC  E8C08802                  MVKH    .S1    11810000h, A5  ; XREF OUT: 0x11816410:unk_11816410
  1180FED0  1306                      MVK     .S2    128, B4
  1180FED2  41CE                      ADD     .L2    -2, B4, B4
  1180FED4  E70C                      SPLOOPD        2
  1180FED6  6FDA              ||      MVC     .S2    B4, ILC
  1180FED8  BC0C                      LDW     .D1    *A5++(4), A3
  1180FEDA  6E6C                      NOP            4
  1180FEDC  000400EE          .fphead n, l, W, BU, nobr, nosat, 1110000b
  1180FEE0  A08E0C00                  CMPLTSP .S1    A4, A3, A0
  1180FEE4  01404304                  SPKERNEL        2,1
  1180FEE8  D80F0CC2          ||[A0]  MV      .L1    A3, A4
  1180FEEC  58A38001                  MVK     .L1    0, A3
  1180FEF0  88FD8E01                  SET     .S1    A3, 23, 29, A3
  1180FEF4  608E0C00                  CMPGTSP .S1    A4, A3, A0
  1180FEF8  20A10CD0            [!A0] BNOP    .S1    loc_1180FF10, 5  ; XREF OUT: 0x1180FF10:loc_1180FF10
  1180FEFC  10E00B00                  B       .S1    sub_11815DE0  ; XREF OUT: 0x11815DE0:sub_11815DE0
  1180FF00  62618201                  ADDKPC  .S2    loc_1180FF08, B3, 3  ; XREF OUT: 0x1180FF08:loc_1180FF08
  1180FF04  4792                      MV      .L2X   A4, B4
  1180FF06  C681              ||      MV      .L1    A3, A4
loc_1180FF08:
  ; XREF IN: 0x1180FF00(Code_Near_Jump)
  1180FF08  008EAC05                  MPYSP   .M1    A4, A11, A11
  1180FF0C  00000000                  NOP
loc_1180FF10:
  ; XREF IN: 0x1180FEF8(Code_Near_Jump)
  1180FF10  2900FF01                  MVK     .S1    0FFFFFE00h, A3
  1180FF14  6E538002          ||      LDW     .D2    *B14(14Ch), B5  ; XREF OUT: 0x1182D654:dword_1182D654
  1180FF18  E87FA301                  MVKH    .S1    46FF0000h, A3
  1180FF1C  040040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  1180FF20  006E8D01                  MPYSP   .M1    A11, A3, A3
  1180FF24  EC34800F                  LDW     .D2    *B15(0D0h), A31
  1180FF28  2AF00002                  MVK     .S2    1E0h, B4
  1180FF2C  42BA1002                  ADDAH   .D2    B4, B5, B4
  1180FF30  78010C02                  SPTRUNC .L1    A3, A4
  1180FF34  00200000                  NOP            2
  1180FF38  E0F19301                  ADD     .S1X   A31, B4, A3
  1180FF3C  54020C02                  STH     .D1    A4, *A3
  1180FF40  6E530002                  LDW     .D2    *B14(14Ch), B4  ; XREF OUT: 0x1182D654:dword_1182D654
  1180FF44  6E6C                      NOP            4
  1180FF46  4126                      ADD     .L2    1, B4, B4
  1180FF48  7E530002                  STW     .D2    B4, *B14(14Ch)  ; XREF OUT: 0x1182D654:dword_1182D654
  1180FF4C  10180B00                  B       .S1    sub_11815800  ; XREF OUT: 0x11815800:sub_11815800
  1180FF50  6C530002                  LDW     .D2    *B14(14Ch), A4  ; XREF OUT: 0x1182D654:dword_1182D654
  1180FF54  2A280002                  MVK     .S2    50h, B4
  1180FF58  62418801                  ADDKPC  .S2    loc_1180FF60, B3, 2  ; XREF OUT: 0x1180FF60:loc_1180FF60
  1180FF5C  000040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
loc_1180FF60:
  ; XREF IN: 0x1180FF58(Code_Near_Jump)
  1180FF60  7C530002                  STW     .D2    A4, *B14(14Ch)  ; XREF OUT: 0x1182D654:dword_1182D654
  1180FF64  2A208008                  MVK     .S2    40h, B17
  1180FF68  6E530000                  LDW     .D2    *B14(14Ch), B0  ; XREF OUT: 0x1182D654:dword_1182D654
  1180FF6C  EC348001                  LDW     .D2    *B15(0D0h), A3
  1180FF70  6E4C                      NOP            3
  1180FF72  66CA                [!B0] MVK     .L1    0, A4
  1180FF74  2BF08032          ||[!B0] MVK     .S2    1E0h, B5
  1180FF78  29586438          ||[!B0] MVK     .S1    0FFFFC8B0h, A16
  1180FF7C  000200E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  1180FF80  41000039          ||[!B0] MVK     .D1    0, A18
  1180FF84  DA1FBC33          ||[!B0] MV      .L2X   A15, B7
  1180FF88  93300020            [B0]  B       .S2    loc_11810104  ; XREF OUT: 0x11810104:loc_11810104
  1180FF8C  5B401432          ||[!B0] ADD     .L2    2, B5, B4
  1180FF90  E9C00838          ||[!B0] MVKH    .S1    11810000h, A16  ; XREF OUT: 0x1181C8B0:unk_1181C8B0
  1180FF94  18801034          ||[!B0] PACK2   .L1    A4, A4, A8
  1180FF98  D072                      ADD     .L1X   A3, B5, A5
  1180FF9A  9346              ||      MVK     .S2    130, B5
  1180FF9C  003000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  1180FFA0  F108C03F          ||[!B0] MV      .D1    A16, A31
  1180FFA4  68A00039          ||[!B0] MVKH    .S1    1400000h, A18
  1180FFA8  7BB00C03                  ADD     .L2X   B5, A3, B6
  1180FFAC  78709034          ||[!B0] ADD     .L1X   A3, B4, A9
  1180FFB0  AAFF7F38            [!B0] MVK     .S2    0FFFFFFFFh, B16
  1180FFB4  EADF7F38            [!B0] MVKH    .S2    0FFBF0000h, B16
  1180FFB8  5B30C034            [!B0] ADD     .L2X   1, A16, B9
  1180FFBC  00000000          ||      NOP
  1180FFC0  29B8E308                  MVK     .S1    0FFFFC770h, A17
  1180FFC4  330A              ||      MVK     .S2    40, B4
  1180FFC6  41EE                      ADD     .L2    -1, B4, B4
  1180FFC8  E8C08808          ||      MVKH    .S1    11810000h, A17  ; XREF OUT: 0x1181C770:unk_1181C770
  1180FFCC  670E                      SPLOOPD        5
  1180FFCE  6FDA              ||      MVC     .S2    B4, ILC
  1180FFD0  DA1F4404          ||      MV      .L2X   A17, B8
  1180FFD4  C6562002                  LDH     .D2    *B8++(4), B4
  1180FFD8  01000B00                  SPMASK         L2
  1180FFDC  C80040E1          .fphead n, l, W, BU, nobr, nosat, 0001010b
  1180FFE0  5A50C402          ||      ADD     .L2X   2, A17, B5
  1180FFE4  CD3E                      LDH     .D2    *B5++(4), B4
  1180FFE6  6E4C                      NOP            3
  1180FFE8  672C                      SPMASK         1
  1180FFEA  C53F              ||      STH     .D2    B4, *B7++(4)
  1180FFEC  5880FF01          ||      SUB     .L1    A31, 4, A3
  1180FFF0  672D                      SPMASK         5
  1180FFF2  C085              ||      ADD     .L1    4, A3, A4
  1180FFF4  A1C10C03          ||      ADD     .S1    6, A3, A6
  1180FFF8  BC2E              ||      LDH     .D1    *A5++(4), A3
  1180FFFA  453F                      STH     .D2    B4, *B6++(4)
  1180FFFC  3003C3EA          .fphead n, l, W, HU, nobr, nosat, 1010110b
  11810000  4456A401                  LDH     .D1    *A9++(4), A3
  11810004  672C                      SPMASK         1
  11810006  86E8              ||      MV      .L1    A17, A7
  11810008  74361C04                  STW     .D1    A8, *A7++(4)
  1181000C  6E0C                      NOP
  1181000E  342E                      STH     .D1    A3, *A4++(4)
  11810010  6E0C                      NOP
  11810012  E69C                      SPKERNEL        34,0
  11810014  54569801          ||      STH     .D1    A3, *A6++(4)
  11810018  4402C001                  LDH     .D1    *A16, A3
  1181001C  040242E3          .fphead n, l, W, BU, nobr, nosat, 0011010b
  11810020  6C550102                  LDW     .D2    *B14(554h), A4  ; XREF OUT: 0x1182DA5C:pI2C1_REGS
  11810024  6E4C                      NOP            3
  11810026  E279                      EXTU    .S1    A3, 24, 24, A3
  11810028  74029101                  STW     .D1    A3, *A4(20h)
  1181002C  6E560102                  LDW     .D2    *B14(558h), B4  ; XREF OUT: 0x1182DA60:pEDMA3CC_REGS
  11810030  28B2A101                  MVK     .S1    4364h, A3
  11810034  6E4C                      NOP            3
  11810036  3072                      ADD     .L1X   A3, B4, A3
  11810038  76028C04                  STW     .D1    B9, *A3
  1181003C  000040E4          .fphead n, l, W, BU, nobr, nosat, 0100010b
  11810040  6E568102                  LDW     .D2    *B14(558h), B5  ; XREF OUT: 0x1182DA60:pEDMA3CC_REGS
  11810044  6C568101                  LDW     .D2    *B14(558h), A3  ; XREF OUT: 0x1182DA60:pEDMA3CC_REGS
  11810048  2AB42102                  MVK     .S2    4368h, B4
  1181004C  00400000                  NOP            3
  11810050  50B4A101                  ADDK    .S1    17256, A3
  11810054  64028C01                  LDW     .D1    *A3, A3
  11810058  C182                      ADD     .L2    B4, B5, B4
  1181005A  6E4C                      NOP            3
  1181005C  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  11810060  08108E01                  EXTU    .S1    A3, 16, 16, A3
  11810064  F84F8E01                  OR      .L1    A18, A3, A3
  11810068  F4029001                  STW     .D2    A3, *B4
  1181006C  6E560102                  LDW     .D2    *B14(558h), B4  ; XREF OUT: 0x1182DA60:pEDMA3CC_REGS
  11810070  2886A101                  MVK     .S1    430Ch, A3
  11810074  6E4C                      NOP            3
  11810076  3072                      ADD     .L1X   A3, B4, A3
  11810078  74028C08                  STW     .D1    A17, *A3
  1181007C  000000E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  11810080  6E560102                  LDW     .D2    *B14(558h), B4  ; XREF OUT: 0x1182DA60:pEDMA3CC_REGS
  11810084  6C568101                  LDW     .D2    *B14(558h), A3  ; XREF OUT: 0x1182DA60:pEDMA3CC_REGS
  11810088  2884A10F                  MVK     .S1    4308h, A31
  1181008C  00400000                  NOP            3
  11810090  5084A101                  ADDK    .S1    17160, A3
  11810094  64028C01                  LDW     .D1    *A3, A3
  11810098  78F01302                  ADD     .L1X   A31, B4, A4
  1181009C  00400000                  NOP            3
  118100A0  08108E01                  EXTU    .S1    A3, 16, 16, A3
  118100A4  F84F8E01                  OR      .L1    A18, A3, A3
  118100A8  74029001                  STW     .D1    A3, *A4
  118100AC  6E520102                  LDW     .D2    *B14(548h), B4  ; XREF OUT: 0x1182DA50:pGPIO_REGS
  118100B0  6E528102                  LDW     .D2    *B14(548h), B5  ; XREF OUT: 0x1182DA50:pGPIO_REGS
  118100B4  2A46800F                  MVK     .S2    8Ch, B31
  118100B8  00200000                  NOP            2
  118100BC  7AE01303                  ADD     .L2    B31, B4, B6
  118100C0  52468002                  ADDK    .S2    140, B5
  118100C4  E6021402                  LDW     .D2    *B5, B4
  118100C8  1E548102                  LDBU    .D2    *B14(154h), B5  ; XREF OUT: 0x1182D65C:byte_1182D65C
  118100CC  00400000                  NOP            3
  118100D0  7A0F1202                  AND     .L2    B16, B4, B4
  118100D4  A2CC9602                  SHL     .S2    B5, 16h, B5
  118100D8  FAAF1002                  OR      .L2    B5, B4, B4
  118100DC  F6021802                  STW     .D2    B4, *B6
  118100E0  1E540102                  LDBU    .D2    *B14(154h), B4  ; XREF OUT: 0x1182D65C:byte_1182D65C
  118100E4  6E6C                      NOP            4
  118100E6  4126                      ADD     .L2    1, B4, B4
  118100E8  3E540102                  STB     .D2    B4, *B14(154h)  ; XREF OUT: 0x1182D65C:byte_1182D65C
  118100EC  1E540102                  LDBU    .D2    *B14(154h), B4  ; XREF OUT: 0x1182D65C:byte_1182D65C
  118100F0  20611200                  BNOP    .S1    loc_11810104, 3  ; XREF OUT: 0x11810104:loc_11810104
  118100F4  5A2F1002                  AND     .L2    1, B4, B4
  118100F8  3E540102                  STB     .D2    B4, *B14(154h)  ; XREF OUT: 0x1182D65C:byte_1182D65C
  118100FC  000040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
loc_11810100:
  ; XREF IN: 0x1180FCE0(Code_Near_Jump)
  11810100  2A208008                  MVK     .S2    40h, B17
loc_11810104:
  ; XREF IN: 0x1180FF88(Code_Near_Jump), 0x118100F0(Code_Near_Jump)
  11810104  EE350002                  LDW     .D2    *B15(0D4h), B4
  11810108  5A803006                  ADD     .L2    4, B12, B12
  1181010C  5880B406                  ADD     .L1    4, A13, A13
  11810110  6E2C                      NOP            2
  11810112  00FE                      ADD     .L1X   -1, B4, A0
  11810114  5AE01302          ||      SUB     .L2    B4, 1, B4
  11810118  21A14ECD            [A0]  BNOP    .S1    loc_1180FB9C, 5  ; XREF OUT: 0x1180FB9C:loc_1180FB9C
  1181011C  000200E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  11810120  FE350002          ||      STW     .D2    B4, *B15(0D4h)
  11810124  B74F                      ADDAW   .D2    B15, 3, B7
  11810126  CD1D                      LDW     .D2    *B7++(4), B4
  11810128  E636B402                  LDW     .D2    *B13++(4), B5
  1181012C  28400109                  MVK     .S1    280h, A18
  11810130  FC148018                  ADDAW   .D1X   B15, 14h, A17
  11810134  A70C                      MVK     .L2    8, B1
  11810136  6E0C                      NOP
loc_11810138:
  ; XREF IN: 0x11810184(Code_Near_Jump)
  11810138  1AA21002                  ADDSP   .L2    B5, B4, B4
  1181013C  000040E4          .fphead n, l, W, BU, nobr, nosat, 0100010b
  11810140  00400000                  NOP            3
  11810144  76024402                  STW     .D1    B4, *A17
  11810148  EC348001                  LDW     .D2    *B15(0D0h), A3
  1181014C  00600000                  NOP            4
  11810150  78408E01                  ADD     .L1    A18, A3, A3
  11810154  64028C01                  LDW     .D1    *A3, A3
  11810158  90DDE00F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  1181015C  28E83102                  MVK     .S1    63D0h, A4
  11810160  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x118163D0:unk_118163D0
  11810164  62018301                  ADDKPC  .S2    loc_1181016C, B3, 0  ; XREF OUT: 0x1181016C:loc_1181016C
  11810168  C791                      MV      .L2X   A3, B4
  1181016A  6E0C                      NOP
loc_1181016C:
  ; XREF IN: 0x11810164(Code_Near_Jump)
  1181016C  6402C401                  LDW     .D1    *A17, A3
  11810170  18828C01                  ADDSP   .L1    A4, A3, A3
  11810174  00400000                  NOP            3
  11810178  7436C401                  STW     .D1    A3, *A17++(4)
  1181017C  000090E0          .fphead p, l, W, BU, nobr, nosat, 0000100b
  11810180  5AE08700                  SUB     .L2    B1, 1, B1
  11810184  11F7FF4F            [B1]  B       .S1    loc_11810138  ; XREF OUT: 0x11810138:loc_11810138
  11810188  E6361C42          ||[B1]  LDW     .D2    *B7++(4), B4
  1181018C  E636B442            [B1]  LDW     .D2    *B13++(4), B5
  11810190  EC348051            [!B1] LDW     .D2    *B15(0D0h), A3
  11810194  5A904852            [!B1] ADD     .L2X   4, A18, B4
  11810198  6E2C                      NOP            2
  1181019A  6E0C                      NOP
  1181019C  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  118101A0  E191                      ADD     .L2X   B4, A3, B6
  118101A2  2746                      MVK     .L2    2, B4
  118101A4  670D                      SPLOOPD        3
  118101A6  4707              ||      MV      .L2    B6, B8
  118101A8  3656              ||      ADDAW   .D1X   B15, 2, A4
  118101AA  6FDA              ||      MVC     .S2    B4, ILC
  118101AC  672C                      SPMASK         1
  118101AE  6006              ||      ADD     .L1    8, A4, A6
  118101B0  E6362002          ||      LDW     .D2    *B8++(4), B4
  118101B4  E72C                      SPMASK         3
  118101B6  7116              ||      ADD     .L2X   8, A4, B7
  118101B8  59809101          ||      ADD     .L1    0Ch, A4, A3
  118101BC  DC0CE0E5          .fphead n, l, W, BU, nobr, nosat, 0101111b
  118101C0  64371802          ||      LDDW    .D1    *A6++(8), A5:A4
  118101C4  4D1D                      LDW     .D2    *B6++(4), B4
  118101C6  6E4C                      NOP            3
  118101C8  1A929002                  ADDSP   .L2X   B4, A4, B5
  118101CC  18B21002                  ADDSP   .L1X   A5, B4, A4
  118101D0  6E2C                      NOP            2
  118101D2  D53D                      STW     .D2    B5, *B7++(8)
  118101D4  0140030C                  SPKERNEL        3,0
  118101D8  74560C02          ||      STW     .D1    A4, *A3++(8)
  118101DC  000040E2          .fphead n, l, W, BU, nobr, nosat, 0010010b
  118101E0  6F568002                  LDW     .D2    *B14(158h), B5  ; XREF OUT: 0x1182D660:dword_1182D660
  118101E4  58A38001          ||      MVK     .L1    0, A3
  118101E8  68409F01                  MVKH    .S1    3E800000h, A3
  118101EC  D80F0C0A                  MV      .L1    A3, A20
  118101F0  28FCB101                  MVK     .S1    63F8h, A3
  118101F4  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x118163F8:unk_118163F8
  118101F8  CF02                      MV      .S2    B5, B0
  118101FA  A72A              ||      CMPEQ   .L2    1, B5, B1
  118101FC  001000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  11810200  21811930            [!B0] BNOP    .S1    loc_11810264, 4  ; XREF OUT: 0x11810264:loc_11810264
  11810204  64020C32          ||[!B0] LDW     .D1    *A3, A4
  11810208  D80F9002                  MV      .L1    A4, A5
  1181020C  13070040            [B1]  B       .S2    loc_11810238  ; XREF OUT: 0x11810238:loc_11810238
  11810210  28FEB151          ||[!B1] MVK     .S1    63FCh, A3
  11810214  E8C08851            [!B1] MVKH    .S1    11810000h, A3  ; XREF OUT: 0x118163FC:unk_118163FC
  11810218  64020C52            [!B1] LDW     .D1    *A3, A4
  1181021C  00400000                  NOP            3
  11810220  6E0C                      NOP
  11810222  46A2                      MV      .L1    A4, A5
  11810224  2706                      MVK     .L2    0, B4
  11810226  6FDA                      MVC     .S2    B4, ILC
  11810228  670C                      SPLOOPD        1
  1181022A  B69D              ||      ADDAW   .D1X   B15, 5, A3
  1181022C  44370C02                  STDW    .D1    A5:A4, *A3++(8)
  11810230  671C                      SPKERNEL        1,0
  11810232  D1AE                      ADD     .L2    -3, B5, B5
  11810234  20A12900                  BNOP    .S1    loc_11810272, 5  ; XREF OUT: 0x11810272:loc_11810272
loc_11810238:
  ; XREF IN: 0x1181020C(Code_Near_Jump)
  11810238  28FCB101                  MVK     .S1    63F8h, A3
  1181023C  1000E0E2          .fphead n, l, W, BU, nobr, nosat, 0010111b
  11810240  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x118163F8:unk_118163F8
  11810244  64030C03                  LDDW    .D1    *A3, A7:A6
  11810248  4683                      MV      .L1    A6, A4
  1181024A  4EA3              ||      MV      .S1    A6, A5
  1181024C  C4C33D02                  STDW    .D2    A5:A4, *B15(70h)
  11810250  C4E33D02                  STDW    .D2    A5:A4, *B15(78h)
  11810254  4A66                      BNOP    .S1    loc_11810272, 3  ; XREF OUT: 0x11810272:loc_11810272
  11810256  C6C3              ||      MV      .L1    A7, A6
  11810258  C4033E03                  STDW    .D2    A7:A6, *B15(80h)
  1181025C  108490E4          .fphead p, l, W, BU, br, nosat, 0100100b
  11810260  C4233E03                  STDW    .D2    A7:A6, *B15(88h)
loc_11810264:
  ; XREF IN: 0x11810200(Code_Near_Jump)
  11810264  2706                      MVK     .L2    0, B4
  11810266  6FDA                      MVC     .S2    B4, ILC
  11810268  670C                      SPLOOPD        1
  1181026A  B69D              ||      ADDAW   .D1X   B15, 5, A3
  1181026C  44370C02                  STDW    .D1    A5:A4, *A3++(8)
  11810270  671C                      SPKERNEL        1,0
loc_11810272:
  ; XREF IN: 0x11810234(Code_Near_Jump), 0x11810254(Code_Near_Jump)
  11810272  C126                      ADD     .L2    1, B5, B4
  11810274  7E560002                  STW     .D2    B4, *B14(158h)  ; XREF OUT: 0x1182D660:dword_1182D660
  11810278  29FAFE08                  MVK     .S1    0FFFFFDF4h, A17
  1181027C  1000C0E2          .fphead n, l, W, BU, nobr, nosat, 0010110b
  11810280  B79F              ||      ADDAW   .D2    B15, 5, B7
  11810282  A70C              ||      MVK     .L2    8, B1
  11810284  FC148019          ||      ADDAW   .D1X   B15, 14h, A19
  11810288  699A9F08                  MVKH    .S1    3F340000h, A17
  1181028C  58103D09          ||      ADD     .L1X   8, B15, A18
loc_11810290:
  ; XREF IN: 0x118102CC(Code_Near_Jump)
  11810290  90B5E00F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  11810294  E6361C02                  LDW     .D2    *B7++(4), B4
  11810298  28AC3102                  MVK     .S1    6358h, A4
  1181029C  030020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  118102A0  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11816358:unk_11816358
  118102A4  62218201                  ADDKPC  .S2    loc_118102A8, B3, 1  ; XREF OUT: 0x118102A8:loc_118102A8
loc_118102A8:
  ; XREF IN: 0x118102A4(Code_Near_Jump)
  118102A8  6436CC01                  LDW     .D1    *A19++(4), A3
  118102AC  002E1202                  MPYSP   .M1    A17, A4, A4
  118102B0  00400000                  NOP            3
  118102B4  008E8E01                  MPYSP   .M1    A20, A3, A3
  118102B8  00400000                  NOP            3
  118102BC  18828C01                  ADDSP   .L1    A4, A3, A3
  118102C0  00400000                  NOP            3
  118102C4  7436C801                  STW     .D1    A3, *A18++(4)
  118102C8  5AE08700                  SUB     .L2    B1, 1, B1
  118102CC  20A1E84F            [B1]  BNOP    .S1    loc_11810290, 5  ; XREF OUT: 0x11810290:loc_11810290
  118102D0  283CB001                  MVK     .S1    6078h, A3
  118102D4  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816078:unk_11816078
  118102D8  14620C02                  LDBU    .D1    *A3(3), A4
  118102DC  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  118102E0  584F1000                  AND     .L1    2, A4, A0
  118102E4  218157C0            [A0]  BNOP    .S1    loc_1181043C, 4  ; XREF OUT: 0x1181043C:loc_1181043C
  118102E8  14020CD2          ||[!A0] LDBU    .D1    *A3, A4
  118102EC  7A3F1200                  AND     .L2X   B17, A4, B0
  118102F0  21815720            [B0]  BNOP    .S1    loc_1181043C, 4  ; XREF OUT: 0x1181043C:loc_1181043C
  118102F4  14228C31          ||[!B0] LDBU    .D1    *A3(1), A3
  118102F8  582F0C00                  AND     .L1    1, A3, A0
  118102FC  21A157C0            [A0]  BNOP    .S1    loc_1181043C, 5  ; XREF OUT: 0x1181043C:loc_1181043C
  11810300  AE4800D0          ||[!A0] LDB     .D2    *B15(48h), B0
  11810304  C13EB101                  ADDAD   .D1    A12, 9, A3
  11810308  90270030          ||[!B0] B       .S1    loc_1181043C  ; XREF OUT: 0x1181043C:loc_1181043C
  1181030C  64028C21            [B0]  LDW     .D1    *A3, A3
  11810310  6E6C                      NOP            4
  11810312  E219                      EXTU    .S1    A3, 24, 24, A3
  11810314  20A19EC0            [A0]  BNOP    .S1    loc_1181043C, 5  ; XREF OUT: 0x1181043C:loc_1181043C
  11810318  6F660002                  LDW     .D2    *B14(198h), B4  ; XREF OUT: 0x1182D6A0:dword_1182D6A0
  1181031C  000000E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  11810320  64023002          ||      LDW     .D1    *A12, A4
  11810324  28008201                  MVK     .S1    400h, A3
  11810328  6E678002                  LDW     .D2    *B14(19Ch), B5  ; XREF OUT: 0x1182D6A4:dword_1182D6A4
  1181032C  6E2C                      NOP            2
  1181032E  0866                      AND     .L1    A3, A4, A0
  11810330  4E72              ||      MV      .S1X   B4, A3
  11810332  6AAF                [A0]  BNOP    .S1    loc_1181039A, 5  ; XREF OUT: 0x1181039A:loc_1181039A
  11810334  A8955202                  MVK     .S1    0FFFFA52Bh, A4
  11810338  28DBB402                  MVK     .S1    69B6h, A5
  1181033C  808000E3          .fphead n, l, W, BU, br, nosat, 0011000b
  11810340  68DB0402                  MVKH    .S1    9B60000h, A4
  11810344  68F59F02                  MVKH    .S1    3FEA0000h, A5
  11810348  B0651003                  MPYSPDP .M1    A3, A5:A4, A7:A6
  1181034C  00A00000                  NOP            6
  11810350  38C19C01                  DPSP    .L1    A7:A6, A3
  11810354  B2951002                  MPYSPDP .M2X   B4, A5:A4, B5:B4
  11810358  AA962103                  MVK     .S2    432Dh, B6
  1181035C  2A719B03                  MVK     .S2    36E2h, B7
  11810360  6A8E7503                  MVKH    .S2    0EB1C0000h, B6
  11810364  6A8D9F03                  MVKH    .S2    3F1A0000h, B7
  11810368  00200000                  NOP            2
  1181036C  3A811402                  DPSP    .L2    B5:B4, B4
  11810370  00400000                  NOP            3
  11810374  A2001004                  SPDP    .S2    B4, B9:B8
  11810378  00000000                  NOP
  1181037C  A20A1900                  CMPLTDP .S2    B9:B8, B7:B6, B0
  11810380  00000000                  NOP
  11810384  7E660032            [!B0] STW     .D2    B4, *B14(198h)  ; XREF OUT: 0x1182D6A0:dword_1182D6A0
  11810388  7E668025            [B0]  STW     .D2    B11, *B14(198h)  ; XREF OUT: 0x1182D6A0:dword_1182D6A0
  1181038C  5AA30022            [B0]  MVK     .L2    0, B4
  11810390  7E670022            [B0]  STW     .D2    B4, *B14(19Ch)  ; XREF OUT: 0x1182D6A4:dword_1182D6A4
  11810394  D81FAC21            [B0]  MV      .L1X   B11, A3
  11810398  0AD0                      BNOP    .S1    loc_11810400, 5  ; XREF OUT: 0x11810400:loc_11810400
loc_1181039A:
  ; XREF IN: 0x11810332(Code_Near_Jump)
  1181039A  339A                      MVK     .S2    60, B4
  1181039C  008000E8          .fphead n, l, W, BU, br, nosat, 1000000b
  118103A0  FAAA1000                  CMPLT   .L2    B5, B4, B0
  118103A4  20A11320            [B0]  BNOP    .S1    loc_118103EC, 5  ; XREF OUT: 0x118103EC:loc_118103EC
  118103A8  7E670002                  STW     .D2    B4, *B14(19Ch)  ; XREF OUT: 0x1182D6A4:dword_1182D6A4
  118103AC  28A75902                  MVK     .S1    0FFFFB34Eh, A4
  118103B0  A88CAB02                  MVK     .S1    5719h, A5
  118103B4  E8702602                  MVKH    .S1    4CE10000h, A4
  118103B8  E8F79F02                  MVKH    .S1    3FEF0000h, A5
  118103BC  B0651002                  MPYSPDP .M1    A3, A5:A4, A5:A4
  118103C0  2A204B02                  MVK     .S2    0FFFF9640h, B4
  118103C4  2A6B8E02                  MVK     .S2    1CD6h, B5
  118103C8  EAE42D02                  MVKH    .S2    5BC90000h, B4
  118103CC  EACA9F02                  MVKH    .S2    3F950000h, B5
  118103D0  00200000                  NOP            2
  118103D4  18931002                  ADDDP   .L1X   A5:A4, B5:B4, A5:A4
  118103D8  6E8C                      NOP            5
  118103DA  0A08                      BNOP    .S1    loc_11810400, 0  ; XREF OUT: 0x11810400:loc_11810400
  118103DC  008000E8          .fphead n, l, W, BU, br, nosat, 1000000b
  118103E0  38819401                  DPSP    .L1    A5:A4, A3
  118103E4  00400000                  NOP            3
  118103E8  7C668001                  STW     .D2    A3, *B14(198h)  ; XREF OUT: 0x1182D6A0:dword_1182D6A0
loc_118103EC:
  ; XREF IN: 0x118103A4(Code_Near_Jump)
  118103EC  5A201402                  ADD     .L2    1, B5, B4
  118103F0  7E670002                  STW     .D2    B4, *B14(19Ch)  ; XREF OUT: 0x1182D6A4:dword_1182D6A4
  118103F4  7F668005                  STW     .D2    B11, *B14(198h)  ; XREF OUT: 0x1182D6A0:dword_1182D6A0
  118103F8  D91FAC01          ||      MV      .L1X   B11, A3
  118103FC  00000000          ||      NOP
loc_11810400:
  ; XREF IN: 0x11810398(Code_Near_Jump), 0x118103DA(Code_Near_Jump)
  11810400  A1000C02                  SPDP    .S1    A3, A5:A4
  11810404  5BA30002          ||      MVK     .L2    0, B4
  11810408  AA7BE302          ||      MVK     .S2    0FFFFC6F7h, B5
  1181040C  6A005002                  MVKH    .S2    0A0000000h, B4
  11810410  218B1402                  ABSDP   .S1    A5:A4, A5:A4
  11810414  6A589F02          ||      MVKH    .S2    3EB00000h, B5
  11810418  00000000                  NOP
  1181041C  609A1000                  CMPGTDP .S1X   A5:A4, B5:B4, A0
  11810420  58A38400                  MVK     .L1    1, A1
  11810424  ED3480D1            [!A0] LDW     .D2    *B15(0D0h), A3
  11810428  2BC000D2          ||[!A0] MVK     .S2    180h, B4
  1181042C  28ACFFD9          ||[!A0] MVK     .S1    0FFFFFF58h, A19
  11810430  238110D0            [!A0] BNOP    .S2    loc_11810460, 4  ; XREF OUT: 0x11810460:loc_11810460
  11810434  E8BF9FD9          ||[!A0] MVKH    .S1    3F7F0000h, A19
  11810438  787090DA            [!A0] ADD     .L1X   A3, B4, A21
loc_1181043C:
  ; XREF IN: 0x118102E4(Code_Near_Jump), 0x118102F0(Code_Near_Jump), 0x118102FC(Code_Near_Jump), 0x11810308(Code_Near_Jump), 0x11810314(Code_Near_Jump)
  1181043C  EC348001                  LDW     .D2    *B15(0D0h), A3
  11810440  58A38000                  MVK     .L1    0, A1
  11810444  28ACFF09                  MVK     .S1    0FFFFFF58h, A19
  11810448  2AC00002                  MVK     .S2    180h, B4
  1181044C  E8BF9F09                  MVKH    .S1    3F7F0000h, A19
  11810450  7970900A                  ADD     .L1X   A3, B4, A21
  11810454  01000000          ||      NOP
  11810458  01000000          ||      NOP
  1181045C  00000000          ||      NOP
loc_11810460:
  ; XREF IN: 0x11810430(Code_Near_Jump)
  11810460  2B52B802                  MVK     .S2    70A4h, B5
  11810464  59A3000A          ||      MVK     .L1    0, A20
  11810468  A9463D09          ||      MVK     .S1    7A8Dh, A18
  1181046C  5B80BC03          ||      ADD     .L2    4, B15, B7
  11810470  42008100          ||      MVK     .D2    8, B1
  11810474  AB463D02                  MVK     .S2    7A8Dh, B4
  11810478  6878210A          ||      MVKH    .S1    42F00000h, A20
  1181047C  6B045E02                  MVKH    .S2    0BC080000h, B4
  11810480  68041E09          ||      MVKH    .S1    3C080000h, A18
  11810484  EA7EA702                  MVKH    .S2    4EFD0000h, B5
  11810488  463A                      MV      .L1X   B4, A17
  1181048A  C656                      MV      .L1X   B5, A10
loc_1181048C:
  ; XREF IN: 0x1181066C(Code_Near_Jump)
  1181048C  9075E00F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  11810490  E6321C02                  LDW     .D2    *++B7(4), B4
  11810494  285C3102                  MVK     .S1    62B8h, A4
  11810498  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x118162B8:unk_118162B8
  1181049C  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  118104A0  62218101                  ADDKPC  .S2    loc_118104A4, B3, 1  ; XREF OUT: 0x118104A4:loc_118104A4
loc_118104A4:
  ; XREF IN: 0x118104A0(Code_Near_Jump)
  118104A4  D80F1003                  MV      .L1    A4, A6
  118104A8  20A12A90            [!A1] BNOP    .S1    loc_11810548, 5  ; XREF OUT: 0x11810548:loc_11810548
  118104AC  6C5E8001                  LDW     .D2    *B14(178h), A3  ; XREF OUT: 0x1182D680:dword_1182D680
  118104B0  28D72302                  MVK     .S1    47AEh, A4
  118104B4  280AD702                  MVK     .S1    0FFFFAE14h, A5
  118104B8  E8703D02                  MVKH    .S1    7AE10000h, A4
  118104BC  E8F79F02                  MVKH    .S1    3FEF0000h, A5
  118104C0  B0651002                  MPYSPDP .M1    A3, A5:A4, A5:A4
  118104C4  00A00000                  NOP            6
  118104C8  38819403                  DPSP    .L1    A5:A4, A7
  118104CC  2AFE5402                  MVK     .S2    0FFFFA9FCh, B4
  118104D0  AA26B102                  MVK     .S2    624Dh, B5
  118104D4  EA786902                  MVKH    .S2    0D2F10000h, B4
  118104D8  A0001C02                  SPDP    .S1    A7, A5:A4
  118104DC  6AA89F02                  MVKH    .S2    3F500000h, B5
  118104E0  00000000                  NOP
  118104E4  629A1000                  CMPGTDP .S2X   B5:B4, A5:A4, B0
  118104E8  00000000                  NOP
  118104EC  7C5E8033            [!B0] STW     .D2    A7, *B14(178h)  ; XREF OUT: 0x1182D680:dword_1182D680
  118104F0  7F5E8025            [B0]  STW     .D2    B11, *B14(178h)  ; XREF OUT: 0x1182D680:dword_1182D680
  118104F4  D81FAC23          ||[B0]  MV      .L1X   B11, A7
  118104F8  2E7C0122            [B0]  LDB     .D2    *B14(17Ch), B4  ; XREF OUT: 0x1182D684:byte_1182D684
  118104FC  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  11810500  5B2A1020            [B0]  CMPEQ   .L2    1, B4, B0
  11810504  AA000030          ||[!B0] MVK     .S2    1, B0
  11810508  20A12C20            [B0]  BNOP    .S1    loc_11810558, 5  ; XREF OUT: 0x11810558:loc_11810558
  1181050C  285CB101                  MVK     .S1    62B8h, A3
  11810510  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x118162B8:unk_118162B8
  11810514  C681                      MV      .L1    A3, A4
  11810516  3C02                      LDH     .D1    *A4, A3
  11810518  A611                      CMPLT   .L1    0, A3, A0
  1181051A  3A28                [!A0] BNOP    .S1    loc_11810540, 1  ; XREF OUT: 0x11810540:loc_11810540
  1181051C  00A013EC          .fphead p, l, W, HU, br, nosat, 1100000b
  11810520  413D11C2          ||[A0]  ADDAW   .D1    A4, 9, A4
  11810524  A2138CC6          ||[A0]  MVC     .S2    A3, ILC
  11810528  640290C1            [A0]  LDW     .D1    *A4, A3
  1181052C  6E4C                      NOP            3
  1181052E  660C                      SPLOOP         1
  11810530  C6A3              ||      MV      .L1    A7, A5
  11810532  CE83              ||      MV      .S1    A7, A4
  11810534  74378C02                  STNDW   .D1    A5:A4, *A3++(8)
  11810538  671C                      SPKERNEL        1,0
  1181053A  6E0C              ||      NOP
  1181053C  801100EB          .fphead n, l, W, BU, nobr, nosat, 1011000b
loc_11810540:
  ; XREF IN: 0x1181051A(Code_Near_Jump)
  11810540  0A83                      BNOP    .S1    loc_11810558, 4  ; XREF OUT: 0x11810558:loc_11810558
  11810542  2726              ||      MVK     .L2    1, B4
  11810544  3E7C0102                  STB     .D2    B4, *B14(17Ch)  ; XREF OUT: 0x1182D684:byte_1182D684
loc_11810548:
  ; XREF IN: 0x118104A8(Code_Near_Jump)
  11810548  7C5E8009                  STW     .D2    A19, *B14(178h)  ; XREF OUT: 0x1182D680:dword_1182D680
  1181054C  5AA30002                  MVK     .L2    0, B4
  11810550  3E7C0102                  STB     .D2    B4, *B14(17Ch)  ; XREF OUT: 0x1182D684:byte_1182D684
  11810554  D80FCC03                  MV      .L1    A19, A7
loc_11810558:
  ; XREF IN: 0x11810508(Code_Near_Jump), 0x11810540(Code_Near_Jump)
  11810558  00EE1804                  MPYSP   .M1    A7, A6, A8
  1181055C  018020E0          .fphead n, l, W, BU, br, nosat, 0000001b
  11810560  407DB101                  ADDAW   .D1    A12, 0Bh, A3
  11810564  64028C01                  LDW     .D1    *A3, A3
  11810568  6E630002                  LDW     .D2    *B14(18Ch), B4  ; XREF OUT: 0x1182D694:dword_1182D694
  1181056C  6E4C                      NOP            3
  1181056E  E2B9                      EXTU    .S1    A3, 24, 24, A3
  11810570  6E0C                      NOP
  11810572  E996                      CMPEQ   .L2X   B4, A5, B0
  11810574  21A15020            [B0]  BNOP    .S1    loc_11810600, 5  ; XREF OUT: 0x11810600:loc_11810600
  11810578  6C650022          ||[B0]  LDW     .D2    *B14(194h), A4  ; XREF OUT: 0x1182D69C:dword_1182D69C
  1181057C  000000E3          .fphead n, l, W, BU, nobr, nosat, 0011000b
  11810580  DB591400                  CMPGTU  .L2X   2, A5, B0
  11810584  C662              ||      MV      .L1    A5, A3
  11810586  E689                [B0]  MVK     .L1    0, A3
  11810588  38098C01                  INTSPU  .L1    A3, A3
  1181058C  58A30002                  MVK     .L1    0, A4
  11810590  68C01D02                  MVKH    .S1    3B800000h, A4
  11810594  00000000                  NOP
  11810598  008E0C02                  MPYSP   .M1    A4, A3, A4
  1181059C  000040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  118105A0  AA666602                  MVK     .S2    0FFFFCCCDh, B4
  118105A4  2A66E602                  MVK     .S2    0FFFFCCCCh, B5
  118105A8  6A666602                  MVKH    .S2    0CCCC0000h, B4
  118105AC  6AFE9F02                  MVKH    .S2    3FFC0000h, B5
  118105B0  285C0F0B                  MVK     .S1    1EB8h, A22
  118105B4  B0951003                  MPYSPDP .M1X   A4, B5:B4, A7:A6
  118105B8  A828DC0B                  MVK     .S1    0FFFFB851h, A23
  118105BC  E8C2750B                  MVKH    .S1    0EB850000h, A22
  118105C0  68CF9F0B                  MVKH    .S1    3F9E0000h, A23
  118105C4  00400000                  NOP            3
  118105C8  B0851803                  MPYSPDP .M1    A4, A7:A6, A7:A6
  118105CC  00A00000                  NOP            6
  118105D0  B0851803                  MPYSPDP .M1    A4, A7:A6, A7:A6
  118105D4  00400000                  NOP            3
  118105D8  B085580B                  MPYSPDP .M1    A4, A23:A22, A23:A22
  118105DC  00A00000                  NOP            6
  118105E0  18C31A03                  ADDDP   .L1    A23:A22, A7:A6, A7:A6
  118105E4  00A00000                  NOP            6
  118105E8  38C19C01                  DPSP    .L1    A7:A6, A3
  118105EC  00400000                  NOP            3
  118105F0  608E0C00                  CMPGTSP .S1    A4, A3, A0
  118105F4  D80F0CC2            [A0]  MV      .L1    A3, A4
  118105F8  7C650002                  STW     .D2    A4, *B14(194h)  ; XREF OUT: 0x1182D69C:dword_1182D69C
  118105FC  7C638002                  STW     .D2    A5, *B14(18Ch)  ; XREF OUT: 0x1182D694:dword_1182D694
loc_11810600:
  ; XREF IN: 0x11810574(Code_Near_Jump)
  11810600  6F640003                  LDW     .D2    *B14(190h), B6  ; XREF OUT: 0x1182D698:dword_1182D698
  11810604  2B0AD702          ||      MVK     .S2    0FFFFAE14h, B5
  11810608  A870BD03          ||      MVK     .S1    7AE1h, A7
  1181060C  2BD72302                  MVK     .S2    47AEh, B4
  11810610  A83D0A03          ||      MVK     .S1    147Bh, A6
  11810614  EBF79F02                  MVKH    .S2    3FEF0000h, B5
  11810618  68C29F03          ||      MVKH    .S1    3F840000h, A7
  1181061C  68D72303                  MVKH    .S1    47AE0000h, A6
  11810620  EA703D02                  MVKH    .S2    7AE10000h, B4
  11810624  B2C51002                  MPYSPDP .M2    B6, B5:B4, B5:B4
  11810628  B0851802                  MPYSPDP .M1    A4, A7:A6, A5:A4
  1181062C  00A00000                  NOP            6
  11810630  18931002                  ADDDP   .L1X   A5:A4, B5:B4, A5:A4
  11810634  00A00000                  NOP            6
  11810638  38819401                  DPSP    .L1    A5:A4, A3
  1181063C  00400000                  NOP            3
  11810640  7C648001                  STW     .D2    A3, *B14(190h)  ; XREF OUT: 0x1182D698:dword_1182D698
  11810644  006EA001                  MPYSP   .M1    A3, A8, A3
  11810648  00400000                  NOP            3
  1181064C  606E4800                  CMPGTSP .S1    A3, A18, A0
  11810650  D80FC8C1            [A0]  MV      .L1    A18, A3
  11810654  A06E4400                  CMPLTSP .S1    A3, A17, A0
  11810658  D80FC4C1            [A0]  MV      .L1    A17, A3
  1181065C  008E0E02                  MPYSP   .M1    A20, A3, A4
  11810660  91EC                      ADD     .L2    -1, B1, B1
  11810662  6E2C                      NOP            2
  11810664  004E1102                  MPYSP   .M1    A10, A4, A4
  11810668  00200000                  NOP            2
  1181066C  90C5FF4F            [B1]  B       .S1    loc_1181048C  ; XREF OUT: 0x1181048C:loc_1181048C
  11810670  78011002                  SPTRUNC .L1    A4, A4
  11810674  00400000                  NOP            3
  11810678  74365402                  STW     .D1    A4, *A21++(4)
  1181067C  000020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  11810680  AB666602                  MVK     .S2    0FFFFCCCDh, B4
  11810684  1014F20F          ||      B       .S1    sub_11809720  ; XREF OUT: 0x11809720:sub_11809720
  11810688  6B562102                  MVKH    .S2    42AC0000h, B4
  1181068C  EC340002          ||      LDW     .D2    *B15(0D0h), A4
  11810690  029E0C02                  MPYSP   .M2X   B4, A3, B4
  11810694  62218701                  ADDKPC  .S2    loc_1181069C, B3, 1  ; XREF OUT: 0x1181069C:loc_1181069C
  11810698  FC240013                  ADDAW   .D1X   B15, 24h, A6 ; '$'
loc_1181069C:
  ; XREF IN: 0x11810694(Code_Near_Jump)
  1181069C  6482B002                  LDW     .D1    *A12(10h), A5
  118106A0  66023003                  LDW     .D1    *A12, B6
  118106A4  1212                      MVK     .S1    16, A4
  118106A6  6E2C                      NOP            2
  118106A8  08189501                  EXTU    .S1    A5, 8, 24, A3
  118106AC  796A9001                  CMPEQ   .L1    A3, A4, A3
  118106B0  030B              ||      EXTU    .S2    B6, 8, 31, B0
  118106B2  E6F9                      XOR     .L1    A3, 1, A3
  118106B4  DA2D0002                  XOR     .L2    1, B0, B4
  118106B8  FA9F8C00                  OR      .L2X   B4, A3, B1
  118106BC  000040E2          .fphead n, l, W, BU, nobr, nosat, 0010010b
  118106C0  23811250            [!B1] BNOP    .S2    loc_118106E4, 4  ; XREF OUT: 0x118106E4:loc_118106E4
  118106C4  ED340042          ||[B1]  LDW     .D2    *B15(0D0h), A4
  118106C8  28E08041          ||[B1]  MVK     .S1    1C0h, A3
  118106CC  79601042            [B1]  ADD     .L1    A3, A4, A4
  118106D0  28008041          ||[B1]  MVK     .S1    0, A3
  118106D4  2786                      MVK     .L2    4, B4
  118106D6  6FDA                      MVC     .S2    B4, ILC
  118106D8  670C                      SPLOOPD        1
  118106DA  340C                      STW     .D1    A3, *A4++(4)
  118106DC  000000EC          .fphead n, l, W, BU, nobr, nosat, 1100000b
  118106E0  00400308                  SPKERNEL        1,0
loc_118106E4:
  ; XREF IN: 0x118106C0(Code_Near_Jump)
  118106E4  09189602                  EXTU    .S1    A5, 16, 24, A5
  118106E8  1312              ||      MVK     .S2    16, B4
  118106EA  A726              ||      MVK     .L2    1, B5
  118106EC  598A9501                  CMPEQ   .L1    12, A5, A3
  118106F0  A2C99A0F          ||      SHRU    .S2    B6, 16h, B31
  118106F4  7A9A1402                  CMPEQ   .L2X   B4, A5, B4
  118106F8  586A1502                  CMPEQ   .L1    11, A5, A4
  118106FC  100080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  11810700  F87F9001                  OR      .L1X   A3, B4, A3
  11810704  F86F9001                  OR      .L1    A3, A4, A3
  11810708  D82D8C01                  XOR     .L1    1, A3, A3
  1181070C  9AAF7C02                  ANDN    .L2    B5, B31, B4
  11810710  FA9F8C00                  OR      .L2X   B4, A3, B1
  11810714  23810D50            [!B1] BNOP    .S2    loc_11810734, 4  ; XREF OUT: 0x11810734:loc_11810734
  11810718  ED340042          ||[B1]  LDW     .D2    *B15(0D0h), A4
  1181071C  28D08041          ||[B1]  MVK     .S1    1A0h, A3
  11810720  79601042            [B1]  ADD     .L1    A3, A4, A4
  11810724  28008041          ||[B1]  MVK     .S1    0, A3
  11810728  2786                      MVK     .L2    4, B4
  1181072A  6FDA                      MVC     .S2    B4, ILC
  1181072C  670C                      SPLOOPD        1
  1181072E  340C                      STW     .D1    A3, *A4++(4)
  11810730  00400308                  SPKERNEL        1,0
loc_11810734:
  ; XREF IN: 0x11810714(Code_Near_Jump)
  11810734  20A19420            [B0]  BNOP    .S1    loc_11810848, 5  ; XREF OUT: 0x11810848:loc_11810848
  11810738  0A9F1A00                  EXTU    .S2    B6, 20, 31, B0
  1181073C  000080E1          .fphead n, l, W, BU, nobr, nosat, 0001100b
  11810740  20A15620            [B0]  BNOP    .S1    loc_118107EC, 5  ; XREF OUT: 0x118107EC:loc_118107EC
  11810744  5B7A1502                  CMPEQ   .L2X   11, A5, B4
  11810748  588A9501          ||      CMPEQ   .L1    12, A5, A3
  1181074C  58AA1502                  CMPEQ   .L1    13, A5, A4
  11810750  F87F9001                  OR      .L1X   A3, B4, A3
  11810754  A885                      OR      .L1    A4, A3, A0
  11810756  2A6C                [A0]  BNOP    .S1    loc_118107A0, 3  ; XREF OUT: 0x118107A0:loc_118107A0
  11810758  ED3480C1          ||[A0]  LDW     .D2    *B15(0D0h), A3
  1181075C  008800E4          .fphead n, l, W, BU, br, nosat, 0100000b
  11810760  2B6E01C2          ||[A0]  MVK     .S2    2DCh, B4
  11810764  D81FACD2          ||[!A0] MV      .L1X   B11, A5
  11810768  D81F2CD2            [!A0] MV      .L1X   B11, A4
  1181076C  7A908CC3            [A0]  ADD     .L2X   B4, A3, B7
  11810770  2706                      MVK     .L2    0, B4
  11810772  6FDA                      MVC     .S2    B4, ILC
  11810774  01A00300                  SPLOOPD        1
  11810778  FC2C8011          ||      ADDAW   .D1X   B15, 2Ch, A3 ; ','
  1181077C  000000E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  11810780  44370C02                  STDW    .D1    A5:A4, *A3++(8)
  11810784  661C                      SPKERNEL        0,0
  11810786  8BDD                      BNOP    .S2    loc_1181086C, 5  ; XREF OUT: 0x1181086C:loc_1181086C
