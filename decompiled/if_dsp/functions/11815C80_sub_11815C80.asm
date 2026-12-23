; ============================================================================
; Function: sub_11815C80
; Address:  0x11815C80 - 0x11815D00 (size=128 bytes, chunks=1)
; Callers (1):
;   <- 0x1180C7D0 (sub_1180C6D8) [Code_Near_Call]
; ============================================================================

sub_11815C80:
  ; XREF IN: 0x1180C7D0(Code_Near_Call)
  11815C80  4662                      MV      .L1    A4, A3
  11815C82  12DE              ||      MVK     .S1    158, A4
  11815C84  08388C00                  EXTU    .S1    A3, 1, 24, A1
  11815C88  A3F90F80            [A1]  SHRU    .S2X   A3, 1Fh, B0
  11815C8C  09210C03          ||      EXTU    .S1    A3, 1, 1, A6
  11815C90  D088              ||      SUB     .L1    A4, A1, A5
  11815C92  A652                      CMPGT   .L1    0, A5, A0
  11815C94  910C0090          ||[!A1] B       .S1    loc_11815CE4  ; XREF OUT: 0x11815CE4:loc_11815CE4
  11815C98  2A100082          ||[A1]  MVK     .S2    20h, B4
  11815C9C  010220E2          .fphead n, l, W, BU, nobr, nosat, 0010001b
  11815CA0  E60B                [A0]  MVK     .L1    0, A7
  11815CA2  6F68              ||[!A0] MVK     .S2    1, B0
  11815CA4  FA989480          ||[A1]  CMPGT   .L2X   B4, A5, B1
  11815CA8  6800C0C3            [A0]  MVKH    .S1    80000000h, A7
  11815CAC  58A3FC33            [!B0] MVK     .L1    -1, A7
  11815CB0  D90F1CC2            [A0]  MV      .L1    A7, A4
  11815CB4  28000090          ||[!A1] MVK     .S1    0, A0
  11815CB8  2A0B                [A0]  BNOP    .S1    loc_11815CF8, 0  ; XREF OUT: 0x11815CF8:loc_11815CF8
  11815CBA  E708                [A0]  MVK     .L2    0, B1
  11815CBC  03A020E8          .fphead n, l, W, BU, br, nosat, 1000001b
  11815CC0  59A380D3          ||[!A0] MVK     .L1    0, A7
  11815CC4  092119D2          ||[!A0] EXTU    .S1    A6, 9, 1, A4
  11815CC8  A2F90FD0          ||[!A0] SHRU    .S2X   A3, 1Fh, B0
  11815CCC  23210B40            [B1]  BNOP    .S2    loc_11815CEC, 1  ; XREF OUT: 0x11815CEC:loc_11815CEC
  11815CD0  6800C0D3          ||[!A0] MVKH    .S1    80000000h, A7
  11815CD4  78E010D2            [!A0] ADD     .L1    A7, A4, A4
  11815CD8  E0A910D2            [!A0] SHRU    .S1    A4, A5, A4
  11815CDC  D8081040            [B1]  CMPGT   .L1    0, A4, A0
  11815CE0  58A30030            [!B0] MVK     .L1    0, A0
loc_11815CE4:
  ; XREF IN: 0x11815C94(Code_Near_Jump)
  11815CE4  62838C00                  BNOP    .S2    B3, 4
  11815CE8  58A30002                  MVK     .L1    0, A4
loc_11815CEC:
  ; XREF IN: 0x11815CCC(Code_Near_Jump)
  11815CEC  D90F1CC2            [A0]  MV      .L1    A7, A4
  11815CF0  A8000030          ||[!B0] MVK     .S1    1, A0
  11815CF4  D80010D2            [!A0] NEG     .L1    A4, A4
loc_11815CF8:
  ; XREF IN: 0x11815CB8(Code_Near_Jump)
  11815CF8  62A38C00                  BNOP    .S2    B3, 5
  11815CFC  00000000                  NOP
