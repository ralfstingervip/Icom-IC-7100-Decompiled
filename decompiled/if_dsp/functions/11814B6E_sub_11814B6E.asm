; ============================================================================
; Function: sub_11814B6E
; Address:  0x11814B6E - 0x11814BE8 (size=122 bytes, chunks=1)
; ============================================================================

sub_11814B6E:
  ; XREF IN: 0x11814BB4(Code_Near_Call), 0x11814BD8(Code_Near_Jump)
  11814B6E  2A0C                [A0]  BNOP    .S1    loc_11814BC0, 0  ; XREF OUT: 0x11814BC0:loc_11814BC0
  11814B70  620330C0            [A0]  B       .S2    B12
  11814B74  620330D0            [!A0] B       .S2    B12
  11814B78  6E4C                      NOP            3
  11814B7A  8E86                      MV      .S1    A13, A4
  11814B7C  00A000E9          .fphead n, l, W, BU, br, nosat, 1001000b
  11814B80  59A30005          ||      MVK     .L1    0, A10
  11814B84  5BA30004          ||      MVK     .L2    0, B8
  11814B88  2A000005          ||      MVK     .S2    0, B10
  11814B8C  59A30004                  MVK     .L1    0, A8
  11814B90  1203              ||      MVK     .S1    0, A6
  11814B92  2706              ||      MVK     .L2    0, B4
  11814B94  63018901          ||      ADDKPC  .S2    loc_11814BA4, B3, 0  ; XREF OUT: 0x11814BA4:loc_11814BA4
  11814B98  41000006          ||      MVK     .D1    0, A12
  11814B9C  000300E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  11814BA0  42000003          ||      MVK     .D2    0, B6
loc_11814BA4:
  ; XREF IN: 0x11814B94(Code_Near_Jump)
  11814BA4  8B08                      BNOP    .S2    loc_11814BE4, 0  ; XREF OUT: 0x11814BE4:loc_11814BE4
  11814BA6  8E05              ||      MV      .S1    A11, A0
  11814BA8  59F03701          ||      SUB     .L1X   A13, 1, A2
  11814BAC  41A8B906          ||      ADD     .D1    A14, A13, A13
  11814BB0  5AE0B706          ||      SUB     .L2    B13, 1, B13
  11814BB4  2181E7AF            [A2]  BNOP    .S1    sub_11814B6E, 4  ; XREF OUT: 0x11814B6E:sub_11814B6E
  11814BB8  78C0ADC5          ||[A0]  ADD     .L1    A14, A11, A11
  11814BBC  0C8040E0          .fphead n, l, W, BU, br, nosat, 0000010b
loc_11814BC0:
  ; XREF IN: 0x11814B6E(Code_Near_Jump)
  11814BC0  8795                      MV      .L2X   A11, B4
  11814BC2  8686              ||      MV      .L1    A13, A4
  11814BC4  62018201          ||      ADDKPC  .S2    loc_11814BC8, B3, 0  ; XREF OUT: 0x11814BC8:loc_11814BC8
loc_11814BC8:
  ; XREF IN: 0x11814BC4(Code_Near_Jump)
  11814BC8  59F03701                  SUB     .L1X   A13, 1, A2
  11814BCC  5BE0B706          ||      SUB     .L2    B13, 1, B13
  11814BD0  41A8B906          ||      ADD     .D1    A14, A13, A13
  11814BD4  A0062C00          ||      MV      .S1    A11, A0
  11814BD8  2181D7AF            [A2]  BNOP    .S1    sub_11814B6E, 4  ; XREF OUT: 0x11814B6E:sub_11814B6E
  11814BDC  030020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  11814BE0  78C0ADC5          ||[A0]  ADD     .L1    A14, A11, A11
loc_11814BE4:
  ; XREF IN: 0x11814BA4(Code_Near_Jump)
  11814BE4  D80F2CA0            [A2]  MV      .L1    A11, A0
