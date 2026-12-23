; ============================================================================
; Function: sub_11812148
; Address:  0x11812148 - 0x11812238 (size=240 bytes, chunks=1)
; Callers (5):
;   <- 0x118120D2 (sub_118120D0) [Code_Near_Call]
;   <- 0x118120E0 (sub_118120D0) [Code_Near_Call]
;   <- 0x118120EC (sub_118120D0) [Code_Near_Call]
;   <- 0x11812100 (sub_118120D0) [Code_Near_Call]
;   <- 0x1181210C (sub_118120D0) [Code_Near_Call]
; ============================================================================

sub_11812148:
  ; XREF IN: 0x118120D2(Code_Near_Call), 0x118120E0(Code_Near_Call), 0x118120EC(Code_Near_Call), 0x11812100(Code_Near_Call), 0x1181210C(Code_Near_Call)
  11812148  F78C                      SUBAW   .D2    B15, 4, B15
  1181214A  45DC                      STW     .D2    A8, *-B15(8)
  1181214C  F4223C02                  STW     .D2    A4, *B15(4)
  11812150  6E5D8102                  LDW     .D2    *B14(574h), B5  ; XREF OUT: 0x1182DA7C:pPSC0_REGS
  11812154  4DDC                      LDW     .D2    *-B15(8), A8
  11812156  6E6C                      NOP            4
  11812158  429C1402                  ADDAW   .D2    B5, B4, B4
  1181215C  0000E0E4          .fphead n, l, W, BU, nobr, nosat, 0100111b
  11812160  52000502                  ADDK    .S2    2560, B4
  11812164  6D10                      LDW     .D2    *B4, B6
  11812166  5DDC                      LDW     .D2    *-B15(8), A9
  11812168  6E5D0102                  LDW     .D2    *B14(574h), B4  ; XREF OUT: 0x1182DA7C:pPSC0_REGS
  1181216C  00600000                  NOP            4
  11812170  43BC1002                  ADDAW   .D2    B4, B5, B4
  11812174  CA049802          ||      CLR     .S2    B6, 0, 4, B5
  11812178  53000502                  ADDK    .S2    2560, B4
  1181217C  000040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  11812180  DA6F9402          ||      OR      .L2    3, B5, B5
  11812184  5510                      STW     .D2    B5, *B4
  11812186  4DBC                      LDW     .D2    *-B15(4), A8
  11812188  A726                      MVK     .L2    1, B5
  1181218A  6E4C                      NOP            3
  1181218C  E28C1402                  SHL     .S2    B5, B4, B4
  11812190  F6623C02                  STW     .D2    B4, *B15(0Ch)
  11812194  6C5D8101                  LDW     .D2    *B14(574h), A3  ; XREF OUT: 0x1182DA7C:pPSC0_REGS
  11812198  00600000                  NOP            4
  1181219C  0000C0E0          .fphead n, l, W, BU, nobr, nosat, 0000110b
  118121A0  50908001                  ADDK    .S1    288, A3
  118121A4  76020C02                  STW     .D1    B4, *A3
  118121A8  6C5D8101                  LDW     .D2    *B14(574h), A3  ; XREF OUT: 0x1182DA7C:pPSC0_REGS
  118121AC  4DFC                      LDW     .D2    *-B15(0Ch), A8
  118121AE  6E4C                      NOP            3
  118121B0  50948001                  ADDK    .S1    296, A3
  118121B4  64028C01                  LDW     .D1    *A3, A3
  118121B8  6E6C                      NOP            4
  118121BA  0876                      AND     .L1X   A3, B4, A0
  118121BC  000000E9          .fphead n, l, W, BU, nobr, nosat, 1001000b
  118121C0  20A110D0            [!A0] BNOP    .S1    loc_118121E0, 5  ; XREF OUT: 0x118121E0:loc_118121E0
loc_118121C4:
  ; XREF IN: 0x118121D8(Code_Near_Jump)
  118121C4  6E5D0102                  LDW     .D2    *B14(574h), B4  ; XREF OUT: 0x1182DA7C:pPSC0_REGS
  118121C8  5DFC                      LDW     .D2    *-B15(0Ch), A9
  118121CA  6E4C                      NOP            3
  118121CC  52940002                  ADDK    .S2    296, B4
  118121D0  4D10                      LDW     .D2    *B4, B4
  118121D2  6E6C                      NOP            4
  118121D4  7AAF1000                  AND     .L2    B5, B4, B0
  118121D8  20A10220            [B0]  BNOP    .S1    loc_118121C4, 5  ; XREF OUT: 0x118121C4:loc_118121C4
  118121DC  000080E2          .fphead n, l, W, BU, nobr, nosat, 0010100b
loc_118121E0:
  ; XREF IN: 0x118121C0(Code_Near_Jump)
  118121E0  E6423C02                  LDW     .D2    *B15(8), B4
  118121E4  6E5D8102                  LDW     .D2    *B14(574h), B5  ; XREF OUT: 0x1182DA7C:pPSC0_REGS
  118121E8  00600000                  NOP            4
  118121EC  429C1402                  ADDAW   .D2    B5, B4, B4
  118121F0  52000402                  ADDK    .S2    2048, B4
  118121F4  4D10                      LDW     .D2    *B4, B4
  118121F6  6E6C                      NOP            4
  118121F8  0A7B1302                  EXTU    .S2    B4, 27, 27, B4
  118121FC  000000E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  11812200  5A6A1000                  CMPEQ   .L2    3, B4, B0
  11812204  20A10C20            [B0]  BNOP    .S1    loc_11812230, 5  ; XREF OUT: 0x11812230:loc_11812230
loc_11812208:
  ; XREF IN: 0x1181222C(Code_Near_Jump)
  11812208  E6423C02                  LDW     .D2    *B15(8), B4
  1181220C  6E5D8102                  LDW     .D2    *B14(574h), B5  ; XREF OUT: 0x1182DA7C:pPSC0_REGS
  11812210  00600000                  NOP            4
  11812214  429C1402                  ADDAW   .D2    B5, B4, B4
  11812218  52000402                  ADDK    .S2    2048, B4
  1181221C  E6021002                  LDW     .D2    *B4, B4
  11812220  00600000                  NOP            4
  11812224  0A7B1302                  EXTU    .S2    B4, 27, 27, B4
  11812228  5A6A1000                  CMPEQ   .L2    3, B4, B0
  1181222C  20A1F43F            [!B0] BNOP    .S1    loc_11812208, 5  ; XREF OUT: 0x11812208:loc_11812208
loc_11812230:
  ; XREF IN: 0x11812204(Code_Near_Jump)
  11812230  52088007                  ADDK    .S2    16, B15
  11812234  62A38C00                  BNOP    .S2    B3, 5
