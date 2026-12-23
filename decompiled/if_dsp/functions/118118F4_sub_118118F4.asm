; ============================================================================
; Function: sub_118118F4
; Address:  0x118118F4 - 0x11811930 (size=60 bytes, chunks=1)
; Callees (1):
;   -> 0x118158C0 (sub_118158C0) [Code_Near_Call]
; ============================================================================

sub_118118F4:
  118118F4  F731                      STW     .D2    B3, *B15--(8)
  118118F6  4602                      MV      .L1    A4, A0
  118118F8  100600C0            [A0]  B       .S1    loc_11811910  ; XREF OUT: 0x11811910:loc_11811910
  118118FC  000000E5          .fphead n, l, W, BU, nobr, nosat, 0101000b
  11811900  10F807D0            [!A0] B       .S1    sub_118158C0  ; XREF OUT: 0x118158C0:sub_118158C0
  11811904  3282                      MVK     .S1    36, A4
  11811906  6E4C                      NOP            3
  11811908  62018301                  ADDKPC  .S2    loc_1181190C, B3, 0  ; XREF OUT: 0x1181190C:loc_1181190C
loc_1181190C:
  ; XREF IN: 0x11811908(Code_Near_Jump)
  1181190C  4602                      MV      .L1    A4, A0
  1181190E  3AA5                [!A0] BNOP    .S1    loc_11811928, 5  ; XREF OUT: 0x11811928:loc_11811928
loc_11811910:
  ; XREF IN: 0x118118F8(Code_Near_Jump)
  11811910  58A38001                  MVK     .L1    0, A3
  11811914  74028001                  STW     .D1    A3, *A0
  11811918  74228001                  STW     .D1    A3, *A0(4)
  1181191C  008040E1          .fphead n, l, W, BU, br, nosat, 0001010b
  11811920  34828101                  STB     .D1    A3, *A0(0Ch)
  11811924  74828001                  STW     .D1    A3, *A0(10h)
loc_11811928:
  ; XREF IN: 0x1181190E(Code_Near_Jump)
  11811928  F771                      LDW     .D2    *++B15(8), B3
  1181192A  4680              ||      MV      .L1    A0, A4
  1181192C  6E6C                      NOP            4
  1181192E  EFA1                      BNOP    .S2    B3, 5
