; ============================================================================
; Function: sub_11815DE0
; Address:  0x11815DE0 - 0x11815E40 (size=96 bytes, chunks=1)
; Callers (18):
;   <- 0x11801344 (sub_118011E4) [Code_Near_Call]
;   <- 0x11801948 (sub_118016EC) [Code_Near_Call]
;   <- 0x11801FC0 (sub_11801DEC) [Code_Near_Call]
;   <- 0x11801FF4 (sub_11801DEC) [Code_Near_Call]
;   <- 0x11802028 (sub_11801DEC) [Code_Near_Call]
;   <- 0x11802518 (sub_118023CC) [Code_Near_Call]
;   <- 0x11803290 (sub_11802B88) [Code_Near_Call]
;   <- 0x118034E8 (sub_11802B88) [Code_Near_Call]
;   <- 0x11803E88 (sub_11802B88) [Code_Near_Call]
;   <- 0x1180630C (sub_11806290) [Code_Near_Call]
;   <- 0x1180674C (sub_11806628) [Code_Near_Call]
;   <- 0x1180AB8C (sub_11809720) [Code_Near_Call]
;   <- 0x1180BB98 (sub_1180B804) [Code_Near_Call]
;   <- 0x1180CDC8 (sub_1180CAB4) [Code_Near_Call]
;   <- 0x1180EF50 (sub_1180EE70) [Code_Near_Call]
;   <- 0x1180FE20 (sub_1180F498) [Code_Near_Call]
;   <- 0x1180FEFC (sub_1180F498) [Code_Near_Call]
;   <- 0x118110C0 (isr_INT7) [Code_Near_Call]
; ============================================================================

sub_11815DE0:
  ; XREF IN: 0x11801344(Code_Near_Call), 0x11801948(Code_Near_Call), 0x11801FC0(Code_Near_Call), 0x11801FF4(Code_Near_Call), 0x11802028(Code_Near_Call), 0x11802518(Code_Near_Call), 0x11803290(Code_Near_Call), 0x118034E8(Code_Near_Call), ... (+10)
  11815DE0  620F9002                  RCPSP   .S2    B4, B5
  11815DE4  F8008001                  ZERO    .L1    A3
  11815DE8  028E1403                  MPYSP   .M2    B4, B5, B6
  11815DEC  0A381000                  EXTU    .S2    B4, 1, 24, B0
  11815DF0  88DE8F01                  SET     .S1    A3, 30, 30, A3
  11815DF4  00000000                  NOP
  11815DF8  BA721803                  SUBSP   .L2X   A3, B6, B6
  11815DFC  00400000                  NOP            3
  11815E00  02AE9802                  MPYSP   .M2    B5, B6, B5
  11815E04  00400000                  NOP            3
  11815E08  028E1403                  MPYSP   .M2    B4, B5, B6
  11815E0C  00400000                  NOP            3
  11815E10  BA721803                  SUBSP   .L2X   A3, B6, B6
  11815E14  00400000                  NOP            3
  11815E18  02AE9802                  MPYSP   .M2    B5, B6, B5
  11815E1C  00000000                  NOP
  11815E20  62030C00                  B       .S2    B3
  11815E24  00000000                  NOP
  11815E28  019E1422            [B0]  MPYSP   .M1X   A4, B5, A4
  11815E2C  881E1032          ||[!B0] SET     .S1    A4, 0, 30, A4
  11815E30  00400000                  NOP            3
  11815E34  00000000                  NOP
  11815E38  00000000                  NOP
  11815E3C  00000000                  NOP
