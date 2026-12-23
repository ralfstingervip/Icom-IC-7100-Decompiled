; ============================================================================
; Function: sub_11811B40
; Address:  0x11811B40 - 0x11811BA8 (size=104 bytes, chunks=1)
; Callers (1):
;   <- 0x11811FE4 (dsp_init) [Code_Near_Call]
; Callees (1):
;   -> 0x118158C0 (sub_118158C0) [Code_Near_Call]
; ============================================================================

sub_11811B40:
  ; XREF IN: 0x11811FE4(Code_Near_Call)
  11811B40  F731                      STW     .D2    B3, *B15--(8)
  11811B42  4602                      MV      .L1    A4, A0
  11811B44  100300C0            [A0]  B       .S1    loc_11811B58  ; XREF OUT: 0x11811B58:loc_11811B58
  11811B48  10B007D0            [!A0] B       .S1    sub_118158C0  ; XREF OUT: 0x118158C0:sub_118158C0
  11811B4C  3212                      MVK     .S1    48, A4
  11811B4E  6E4C                      NOP            3
  11811B50  62018501                  ADDKPC  .S2    loc_11811B54, B3, 0  ; XREF OUT: 0x11811B54:loc_11811B54
loc_11811B54:
  ; XREF IN: 0x11811B50(Code_Near_Jump)
  11811B54  4602                      MV      .L1    A4, A0
  11811B56  3AAC                [!A0] BNOP    .S1    loc_11811BA0, 5  ; XREF OUT: 0x11811BA0:loc_11811BA0
loc_11811B58:
  ; XREF IN: 0x11811B44(Code_Near_Jump)
  11811B58  5AA30002                  MVK     .L2    0, B4
  11811B5C  008020E5          .fphead n, l, W, BU, br, nosat, 0101001b
  11811B60  76020002                  STW     .D1    B4, *A0
  11811B64  DA0F9002                  MV      .L2    B4, B5
  11811B68  56428002                  STH     .D1    B5, *A0(4)
  11811B6C  76420102                  STW     .D1    B4, *A0(28h)
  11811B70  76420002                  STW     .D1    B4, *A0(8)
  11811B74  76620002                  STW     .D1    B4, *A0(0Ch)
  11811B78  76820002                  STW     .D1    B4, *A0(10h)
  11811B7C  76A20002                  STW     .D1    B4, *A0(14h)
  11811B80  46B2                      MV      .L1X   B4, A5
  11811B82  4692                      MV      .L1X   B4, A4
  11811B84  74638002                  STNDW   .D1    A5:A4, *A0(18h)
  11811B88  28108001                  MVK     .S1    20h, A3
  11811B8C  746B0002                  STNDW   .D1    A5:A4, *A0[A3]
  11811B90  C662                      MV      .L1    A5, A3
  11811B92  328A              ||      MVK     .S1    44, A4
  11811B94  348A8001                  STB     .D1    A3, *A0[A4]
  11811B98  34C28001                  STB     .D1    A3, *A0(6)
  11811B9C  000120E2          .fphead n, l, W, BU, nobr, nosat, 0010001b
loc_11811BA0:
  ; XREF IN: 0x11811B56(Code_Near_Jump)
  11811BA0  F771                      LDW     .D2    *++B15(8), B3
  11811BA2  4680              ||      MV      .L1    A0, A4
  11811BA4  6E6C                      NOP            4
  11811BA6  EFA1                      BNOP    .S2    B3, 5
