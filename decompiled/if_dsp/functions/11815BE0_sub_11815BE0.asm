; ============================================================================
; Function: sub_11815BE0
; Address:  0x11815BE0 - 0x11815C80 (size=160 bytes, chunks=1)
; Callers (3):
;   <- 0x11802800 (sub_11802590) [Code_Near_Call]
;   <- 0x1180AB38 (sub_11809720) [Code_Near_Call]
;   <- 0x1180CD84 (sub_1180CAB4) [Code_Near_Call]
; ============================================================================

sub_11815BE0:
  ; XREF IN: 0x11802800(Code_Near_Call), 0x1180AB38(Code_Near_Call), 0x1180CD84(Code_Near_Call)
  11815BE0  A9008002                  MVK     .S1    1, A5
  11815BE4  2A526603          ||      MVK     .S2    0FFFFCCA4h, B6
  11815BE8  091F1001                  EXTU    .S1    A4, 0, 31, A2
  11815BEC  EAC00803          ||      MVKH    .S2    11810000h, B6  ; XREF OUT: 0x1181CCA4:dword_1181CCA4
  11815BF0  09389000                  EXTU    .S1    A4, 1, 24, A1
  11815BF4  FA040002          ||      SUB     .L2    B0, B0, B5:B4
  11815BF8  C9FF1302                  CLR     .S1    A4, 31, 31, A4
  11815BFC  8AF71202          ||      SET     .S2    B4, 23, 23, B4
  11815C00  A10F1000                  RSQRSP  .S1    A4, A0
  11815C04  F40298A2          ||[A2]  STW     .D2    A5, *B6
  11815C08  018E8081            [A1]  MPYSP   .M1    A4, A0, A3
  11815C0C  62030C90          ||[!A1] B       .S2    B3
  11815C10  C0080092            [!A1] ZERO    .D1    A4
  11815C14  FA121003                  SUB     .L2X   A0, B4, B6
  11815C18  8ADD9602                  SET     .S2    B5, 22, 29, B5
  11815C1C  007E9882            [A1]  MPYSP   .M1X   A3, B6, A5
  11815C20  00000000                  NOP
  11815C24  00200000                  NOP            2
  11815C28  B8B21401                  SUBSP   .L1X   B5, A5, A2
  11815C2C  00400000                  NOP            3
  11815C30  000E0800                  MPYSP   .M1    A0, A2, A0
  11815C34  00400000                  NOP            3
  11815C38  008E8001                  MPYSP   .M1    A4, A0, A3
  11815C3C  FA121003                  SUB     .L2X   A0, B4, B6
  11815C40  00200000                  NOP            2
  11815C44  007E9802                  MPYSP   .M1X   A3, B6, A5
  11815C48  00400000                  NOP            3
  11815C4C  B8B21401                  SUBSP   .L1X   B5, A5, A2
  11815C50  00400000                  NOP            3
  11815C54  000E0800                  MPYSP   .M1    A0, A2, A0
  11815C58  00000000                  NOP
  11815C5C  62030C00                  B       .S2    B3
  11815C60  00000000                  NOP
  11815C64  000E1002                  MPYSP   .M1    A0, A4, A4
  11815C68  00400000                  NOP            3
  11815C6C  00000000                  NOP
  11815C70  00000000                  NOP
  11815C74  00000000                  NOP
  11815C78  00000000                  NOP
  11815C7C  00000000                  NOP
