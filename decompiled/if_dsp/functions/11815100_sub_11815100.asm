; ============================================================================
; Function: sub_11815100
; Address:  0x11815100 - 0x11815260 (size=352 bytes, chunks=1)
; Callers (7):
;   <- 0x11806724 (sub_11806628) [Code_Near_Call]
;   <- 0x11809CEC (sub_11809720) [Code_Near_Call]
;   <- 0x1180B7F0 (sub_1180B718) [Code_Near_Call]
;   <- 0x1180C220 (sub_1180C208) [Code_Near_Call]
;   <- 0x1180C6A0 (sub_1180C230) [Code_Near_Call]
;   <- 0x1180E9B8 (sub_1180E8B0) [Code_Near_Call]
;   <- 0x11811C00 (sub_11811BA8) [Code_Near_Call]
; Callees (2):
;   -> 0x11814FA0 (sub_11814FA0) [Code_Near_Jump]
;   -> 0x11814E20 (sub_11814E20) [Code_Near_Jump]
; ============================================================================

sub_11815100:
  ; XREF IN: 0x11806724(Code_Near_Call), 0x11809CEC(Code_Near_Call), 0x1180B7F0(Code_Near_Call), 0x1180C220(Code_Near_Call), 0x1180C6A0(Code_Near_Call), 0x1180E9B8(Code_Near_Call), 0x11811C00(Code_Near_Call)
  11815100  C3080000                  ZERO    .D2    B0
  11815104  09389001          ||      EXTU    .S1    A4, 1, 24, A3
  11815108  2B7F8002          ||      MVK     .S2    0FEh, B5
  1181510C  7B019003          ||      SPTRUNC .L2    B4, B7
  11815110  C1080003          ||      ZERO    .D1    A6
  11815114  D92F8400          ||      OR      .L1    1, A1, A1
  11815118  01000000          ||      NOP
  1181511C  00000000          ||      NOP
  11815120  238E0000                  CMPEQSP .S2    B4, B0, B0
  11815124  091F1001          ||      EXTU    .S1    A4, 0, 31, A2
  11815128  DB2F8400          ||      OR      .L2    1, B1, B1
  1181512C  C2488804          ||      ZERO    .D2    B9
  11815130  F97A9430            [!B0] CMPLT   .L1X   A3, B5, A1
  11815134  DB3A8C30          ||[!B0] CMPLT   .L2X   1, A3, B1
  11815138  69C01F23          ||[B0]  MVKH    .S1    3F800000h, A6
  1181513C  AA000001          ||      MVK     .S2    1, B2
  11815140  69C03F93            [!A1] MVKH    .S1    7F800000h, A6
  11815144  DB2F0090          ||[!A1] OR      .L2    1, B0, B0
  11815148  590A9001          ||      CMPEQ   .L1    0, A4, A3
  1181514C  628EA404          ||      CMPGTSP .S2    B4, B9, B9
  11815150  43290050            [!B1] ADD     .D2    B0, 1, B0
  11815154  5B091C04          ||      INTSP   .L2    B7, B8
  11815158  01000000          ||      NOP
  1181515C  00000000          ||      NOP
  11815160  5B2F1C03                  AND     .L2    1, B7, B6
  11815164  4309A400          ||      MV      .D2    B9, B1
  11815168  2A52E603          ||      MVK     .S2    0FFFFCCA4h, B7
  1181516C  C9FF13A2            [A2]  CLR     .S1    A4, 31, 31, A4
  11815170  AB008004          ||      MVK     .S2    1, B9
  11815174  5B108C50          ||[!B1] MV      .L2X   A3, B1
  11815178  C3088040          ||[B1]  ZERO    .D2    B1
  1181517C  00000000          ||      NOP
  11815180  29D02700                  MVK     .S1    4FA0h, A0
  11815184  EAC08803          ||      MVKH    .S2    11810000h, B7  ; XREF OUT: 0x1181CCA4:dword_1181CCA4
  11815188  238E20A1            [A2]  CMPEQSP .S2    B4, B8, B2
  1181518C  C30800B3          ||[!A2] ZERO    .D2    B6
  11815190  E8C00800          ||      MVKH    .S1    11810000h, A0  ; XREF OUT: 0x11814FA0:sub_11814FA0
  11815194  D9EF1B73            [!B2] OR      .L1    -1, A6, A6
  11815198  A3260070          ||[!B2] OR      .S2    1, B0, B0
  1181519C  FACF8C61          ||[B2]  OR      .L2    B6, B3, B3
  118151A0  F7543C35            [!B0] STW     .D2    B10, *B15--(8)
  118151A4  5B001035          ||[!B0] MV      .L2    B4, B10
  118151A8  62130030          ||[!B0] B       .S2X   A0  ; XREF OUT: 0x11814FA0:sub_11814FA0
  118151AC  F5223C35            [!B0] STW     .D2    A10, *B15(4)
  118151B0  59100C35          ||[!B0] MV      .L1X   B3, A10
  118151B4  2BF0A831          ||[!B0] MVK     .S2    51E0h, B3
  118151B8  DB2D8850          ||[!B1] XOR     .L2    1, B2, B1
  118151BC  00000000          ||      NOP
  118151C0  63030C20            [B0]  B       .S2    B3
  118151C4  F7029C44          ||[B1]  STW     .D2    B9, *B7
  118151C8  40091822          ||[B0]  MV      .D1    A6, A4
  118151CC  EAC08831            [!B0] MVKH    .S2    11810000h, B3  ; XREF OUT: 0x118151E0:loc_118151E0
  118151D0  00200000                  NOP            2
  118151D4  01200000                  NOP            2
  118151D8  01000000          ||      NOP
  118151DC  00000000          ||      NOP
loc_118151E0:
  ; XREF IN: 0x118151CC(Data_Offset)
  118151E0  29102700                  MVK     .S1    4E20h, A0
  118151E4  019E2802          ||      MPYSP   .M1X   A4, B10, A4
  118151E8  5A3F2800          ||      AND     .L2X   1, A10, B0
  118151EC  E8C00800                  MVKH    .S1    11810000h, A0  ; XREF OUT: 0x11814E20:sub_11814E20
  118151F0  29285601                  MVK     .S1    0FFFFAC50h, A2
  118151F4  2A9A0701          ||      MVK     .S2    0F34h, B2
  118151F8  69576101                  MVKH    .S1    0C2AE0000h, A2
  118151FC  6A582101          ||      MVKH    .S2    42B00000h, B2
  11815200  A18E8800                  CMPLTSP .S1    A4, A2, A1
  11815204  A25E9000          ||      CMPLTSP .S2X   B2, A4, B1
  11815208  F93F8400                  OR      .L1X   A1, B1, A1
  1181520C  C0080082          ||[A1]  ZERO    .D1    A4
  11815210  63130090            [!A1] B       .S2X   A0  ; XREF OUT: 0x11814E20:sub_11814E20
  11815214  C2080080          ||[A1]  ZERO    .D2    B0
  11815218  63132880            [A1]  B       .S2X   A10
  1181521C  E4223C35          ||[!B0] LDW     .D2    *B15(4), A10
  11815220  C1080042            [B1]  ZERO    .D1    A4
  11815224  E7523C35          ||[!B0] LDW     .D2    *++B15(8), B10
  11815228  5A10A831          ||[!B0] MV      .L2X   A10, B3
  1181522C  68C03F42            [B1]  MVKH    .S1    7F800000h, A4
  11815230  2A20A921            [B0]  MVK     .S2    5240h, B3
  11815234  EAC08821            [B0]  MVKH    .S2    11810000h, B3  ; XREF OUT: 0x11815240:loc_11815240
  11815238  01000000                  NOP
  1181523C  00000000          ||      NOP
loc_11815240:
  ; XREF IN: 0x11815234(Data_Offset)
  11815240  E5223C05                  LDW     .D2    *B15(4), A10
  11815244  62132800          ||      B       .S2X   A10
  11815248  E6523C05                  LDW     .D2    *++B15(8), B10
  1181524C  E0058002                  ZERO    .S1    A5
  11815250  88FF9702                  SET     .S1    A5, 31, 31, A5
  11815254  F8AD1002                  XOR     .L1    A5, A4, A4
  11815258  00000000                  NOP
  1181525C  00000000                  NOP
