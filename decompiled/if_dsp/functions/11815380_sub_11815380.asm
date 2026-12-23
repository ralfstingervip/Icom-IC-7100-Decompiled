; ============================================================================
; Function: sub_11815380
; Address:  0x11815380 - 0x11815480 (size=256 bytes, chunks=1)
; Callees (1):
;   -> 0x118154C4 (_auto_init) [Code_Near_Jump]
; ============================================================================

sub_11815380:
  ; XREF IN: 0x11815E58(Data_Offset)
  11815380  2B546602                  MVK     .S2    0FFFFCCA8h, B4
  11815384  F454BC05          ||      STW     .D2    A11, *B15--(8)
  11815388  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x1181CCA8:dword_1181CCA8
  1181538C  E4021000                  LDW     .D2    *B4, A0
  11815390  2880E501                  MVK     .S1    0FFFFCB00h, A3
  11815394  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x1181CB00:dword_1181CB00
  11815398  F4223C05                  STW     .D2    A10, *B15(4)
  1181539C  D80F0C05                  MV      .L1    A3, A10
  118153A0  212131D0            [!A0] BNOP    .S1    loc_11815464, 1  ; XREF OUT: 0x11815464:loc_11815464
  118153A4  642280C0          ||[A0]  LDW     .D1    *A0(4), A1
  118153A8  640280C1            [A0]  LDW     .D1    *A0, A3
  118153AC  D81F8C05                  MV      .L1X   B3, A11
  118153B0  285466C2            [A0]  MVK     .S1    0FFFFCCA8h, A4
  118153B4  00000000                  NOP
  118153B8  E9C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x1181CCA8:dword_1181CCA8
  118153BC  792A2801          ||      CMPEQ   .L1    A1, A10, A2
  118153C0  920C0090          ||[!A1] B       .S2    loc_11815424  ; XREF OUT: 0x11815424:loc_11815424
  118153C4  59A30091            [!A1] MVK     .L1    0, A2
  118153C8  74029001          ||      STW     .D1    A3, *A4
  118153CC  216111A0            [A2]  BNOP    .S1    loc_11815404, 3  ; XREF OUT: 0x11815404:loc_11815404
  118153D0  64428091          ||[!A1] LDW     .D1    *A0(8), A3
  118153D4  644280B1            [!A2] LDW     .D1    *A0(8), A3
  118153D8  644280A1            [A2]  LDW     .D1    *A0(8), A3
  118153DC  5AA30802                  MVK     .L2    2, B4
  118153E0  C680                      MV      .L1    A1, A4
  118153E2  6E0C                      NOP
  118153E4  62130C00                  B       .S2X   A3
  118153E8  62818301                  ADDKPC  .S2    loc_118153EC, B3, 4  ; XREF OUT: 0x118153EC:loc_118153EC
loc_118153EC:
  ; XREF IN: 0x118153E8(Code_Near_Jump)
  118153EC  130C0000                  B       .S2    loc_11815440  ; XREF OUT: 0x11815440:loc_11815440
  118153F0  2854E601          ||      MVK     .S1    0FFFFCCA8h, A3
  118153F4  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x1181CCA8:dword_1181CCA8
  118153F8  64020C00                  LDW     .D1    *A3, A0
  118153FC  000020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  11815400  00400000                  NOP            3
loc_11815404:
  ; XREF IN: 0x118153CC(Code_Near_Jump)
  11815404  00600000                  NOP            4
  11815408  62130C00                  B       .S2X   A3
  1181540C  62818401                  ADDKPC  .S2    loc_11815410, B3, 4  ; XREF OUT: 0x11815410:loc_11815410
loc_11815410:
  ; XREF IN: 0x1181540C(Code_Near_Jump)
  11815410  13080000                  B       .S2    loc_11815440  ; XREF OUT: 0x11815440:loc_11815440
  11815414  2854E601          ||      MVK     .S1    0FFFFCCA8h, A3
  11815418  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x1181CCA8:dword_1181CCA8
  1181541C  64020C00                  LDW     .D1    *A3, A0
  11815420  00400000                  NOP            3
loc_11815424:
  ; XREF IN: 0x118153C0(Code_Near_Jump), 0x11815458(Code_Near_Jump)
  11815424  00000000                  NOP
  11815428  62130C00                  B       .S2X   A3
  1181542C  62818401                  ADDKPC  .S2    loc_11815430, B3, 4  ; XREF OUT: 0x11815430:loc_11815430
loc_11815430:
  ; XREF IN: 0x1181542C(Code_Near_Jump)
  11815430  2854E601                  MVK     .S1    0FFFFCCA8h, A3
  11815434  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x1181CCA8:dword_1181CCA8
  11815438  64020C00                  LDW     .D1    *A3, A0
  1181543C  00400000                  NOP            3
loc_11815440:
  ; XREF IN: 0x118153EC(Code_Near_Jump), 0x11815410(Code_Near_Jump)
  11815440  6E0C                      NOP
  11815442  AA10                [A0]  BNOP    .S1    loc_118154C4, 0  ; XREF OUT: 0x118154C4:loc_118154C4
  11815444  642280C0          ||[A0]  LDW     .D1    *A0(4), A1
  11815448  640280C1            [A0]  LDW     .D1    *A0, A3
  1181544C  285466C2            [A0]  MVK     .S1    0FFFFCCA8h, A4
  11815450  58A384D0            [!A0] MVK     .L1    1, A1
  11815454  E8C008C2            [A0]  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x1181CCA8:dword_1181CCA8
  11815458  91FCFF9F            [!A1] B       .S1    loc_11815424  ; XREF OUT: 0x11815424:loc_11815424
  1181545C  028020E0          .fphead n, l, W, BU, br, nosat, 0000001b
  11815460  782A2801          ||      CMPEQ   .L1    A1, A10, A2
loc_11815464:
  ; XREF IN: 0x118153A0(Code_Near_Jump)
  11815464  DA1FAC01                  MV      .L2X   A11, B3
  11815468  63030C00                  B       .S2    B3
  1181546C  E4223C05          ||      LDW     .D2    *B15(4), A10
  11815470  E452BC05                  LDW     .D2    *++B15(8), A11
  11815474  00600000                  NOP            4
  11815478  00000000                  NOP
  1181547C  00000000                  NOP
