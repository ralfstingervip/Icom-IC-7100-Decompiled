; ============================================================================
; Function: sub_11814F80
; Address:  0x11814F80 - 0x11814FA0 (size=32 bytes, chunks=1)
; Callers (7):
;   <- 0x1180203C (sub_11801DEC) [Code_Near_Call]
;   <- 0x11803EF4 (sub_11803EF0) [Code_Near_Call]
;   <- 0x118048B4 (sub_11804824) [Code_Near_Call]
;   <- 0x118049E8 (sub_11804824) [Code_Near_Call]
;   <- 0x11804D80 (sub_11804824) [Code_Near_Call]
;   <- 0x11804E20 (sub_11804824) [Code_Near_Call]
;   <- 0x1180C9C0 (sub_1180C6D8) [Code_Near_Call]
; Callees (1):
;   -> 0x11814FB4 (sub_11814FA0) [Code_Near_Jump]
; ============================================================================

sub_11814F80:
  ; XREF IN: 0x1180203C(Code_Near_Call), 0x11803EF4(Code_Near_Call), 0x118048B4(Code_Near_Call), 0x118049E8(Code_Near_Call), 0x11804D80(Code_Near_Call), 0x11804E20(Code_Near_Call), 0x1180C9C0(Code_Near_Call)
  11814F80  A1001000                  SPDP    .S1    A4, A1:A0
  11814F84  92060000          ||      B       .S2    loc_11814FB4  ; XREF OUT: 0x11814FB4:loc_11814FB4
  11814F88  AABDE500                  MVK     .S2    0FFFFCB7Bh, B1
  11814F8C  EBED9F00                  MVKH    .S2    3FDB0000h, B1
  11814F90  600B0403          ||      RCPDP   .S1    A1:A0, A7:A6
  11814F94  2A877200                  MVK     .S2    0FFFFE50Eh, B0
  11814F98  C8109C03                  CLR     .S1    A7, 0, 16, A7
  11814F9C  6A930A00                  MVKH    .S2    15260000h, B0
