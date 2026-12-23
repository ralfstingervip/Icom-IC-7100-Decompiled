; ============================================================================
; Function: sub_11815D80
; Address:  0x11815D80 - 0x11815DE0 (size=96 bytes, chunks=1)
; Callers (2):
;   <- 0x118020CC (sub_11802094) [Code_Near_Call]
;   <- 0x11802A18 (sub_118029EC) [Code_Near_Call]
; Callees (1):
;   -> 0x11814A60 (sub_11814A60) [Code_Near_Call]
; ============================================================================

sub_11815D80:
  ; XREF IN: 0x118020CC(Code_Near_Call), 0x11802A18(Code_Near_Call)
  11815D80  7736                      STW     .D2    B12, *B15--(8)
  11815D82  7735                      STW     .D2    B10, *B15--(8)
  11815D84  7785                      STDW    .D2    A11:A10, *B15--(8)
  11815D86  4602                      MV      .L1    A4, A0
  11815D88  F4943C06          ||      STW     .D2    A12, *B15--(10h)
  11815D8C  6F6D81D2            [!A0] LDW     .D2    *B14(5B4h), B5  ; XREF OUT: 0x1182DABC:dword_1182DABC
  11815D90  A706              ||      MVK     .L2    0, B5
  11815D92  4672                      MV      .L1X   B4, A3
  11815D94  2706                      MVK     .L2    0, B4
  11815D96  4707                      MV      .L2    B6, B8
  11815D98  59A30004                  MVK     .L1    0, A8
  11815D9C  080060E6          .fphead n, l, W, BU, nobr, nosat, 0110011b
  11815DA0  5BA30005          ||      MVK     .L2    0, B10
  11815DA4  2B000006          ||      MVK     .S2    0, B12
  11815DA8  45BC              ||      STW     .D2    A8, *-B15(4)
  11815DAA  C675                      MV      .L1X   B3, A11
  11815DAC  1398FD1F          ||      CALLP   .S2    sub_11814A60, B3  ; XREF OUT: 0x11814A60:sub_11814A60
  11815DB0  C791              ||      MV      .L2X   A3, B4
  11815DB2  D7C2              ||      MV      .D2    B5, B6
  11815DB4  41000005          ||      MVK     .D1    0, A10
  11815DB8  28000006          ||      MVK     .S1    0, A12
  11815DBC  200380E2          .fphead n, l, W, BU, nobr, nosat, 0010100b
  11815DC0  E4923C06                  LDW     .D2    *++B15(10h), A12
  11815DC4  DB1FAC01                  MV      .L2X   A11, B3
  11815DC8  E4333C05          ||      LDDW    .D2    *++B15(8), A11:A10
  11815DCC  E7523C05                  LDW     .D2    *++B15(8), B10
  11815DD0  62030C00          ||      B       .S2    B3
  11815DD4  E6523C06                  LDW     .D2    *++B15(8), B12
  11815DD8  00600000                  NOP            4
  11815DDC  00000000                  NOP
