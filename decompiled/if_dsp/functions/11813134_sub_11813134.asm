; ============================================================================
; Function: sub_11813134
; Address:  0x11813134 - 0x118132B4 (size=384 bytes, chunks=1)
; Callers (1):
;   <- 0x1181306C (sub_11812F24) [Code_Near_Call]
; Callees (1):
;   -> 0x118135A4 (sub_118135A4) [Code_Near_Call]
; ============================================================================

sub_11813134:
  ; XREF IN: 0x1181306C(Code_Near_Call)
  11813134  F694BE01                  STW     .D2    B3, *B15--(50h)
  11813138  F4623E05                  STW     .D2    A10, *B15(4Ch)
  1181313C  058070E0          .fphead p, l, W, BU, br, nosat, 0000011b
  11813140  F4E23C05                  STW     .D2    A10, *B15(1Ch)
  11813144  F6C23C04                  STW     .D2    B8, *B15(18h)
  11813148  F4A23C04                  STW     .D2    A8, *B15(14h)
  1181314C  E59C                      STW     .D2    A10, *-B15(10h)
  1181314E  65EC                      STW     .D2    A10, *-B15(0Ch)
  11813150  45DC                      STW     .D2    A8, *-B15(8)
  11813152  45AC                      STW     .D2    A8, *-B15(4)
  11813154  DA1F1000                  MV      .L2X   A4, B0
  11813158  2081B430            [!B0] BNOP    .S1    loc_118132A8, 4  ; XREF OUT: 0x118132A8:loc_118132A8
  1181315C  000000E3          .fphead n, l, W, BU, nobr, nosat, 0011000b
  11813160  DA1F9800                  MV      .L2X   A6, B1
  11813164  20815250            [!B1] BNOP    .S1    loc_118132A8, 4  ; XREF OUT: 0x118132A8:loc_118132A8
  11813168  DA0F1000                  MV      .L2    B4, B0
  1181316C  20815230            [!B0] BNOP    .S1    loc_118132A8, 4  ; XREF OUT: 0x118132A8:loc_118132A8
  11813170  DA0F9800                  MV      .L2    B6, B1
  11813174  20815250            [!B1] BNOP    .S1    loc_118132A8, 4  ; XREF OUT: 0x118132A8:loc_118132A8
  11813178  DA1F2000                  MV      .L2X   A8, B0
  1181317C  20A10920            [B0]  BNOP    .S1    loc_11813184, 5  ; XREF OUT: 0x11813184:loc_11813184
  11813180  20A19400                  BNOP    .S1    loc_118132A8, 5  ; XREF OUT: 0x118132A8:loc_118132A8
loc_11813184:
  ; XREF IN: 0x1181317C(Code_Near_Jump)
  11813184  4DBC                      LDW     .D2    *-B15(4), A8
  11813186  5DFC                      LDW     .D2    *-B15(0Ch), A9
  11813188  6E6C                      NOP            4
  1181318A  09AE                      CMPLT   .L2    B5, B4, B0
  1181318C  20A11020            [B0]  BNOP    .S1    loc_118131A0, 5  ; XREF OUT: 0x118131A0:loc_118131A0
  11813190  FAA01002                  SUB     .L2    B5, B4, B4
  11813194  DE200002                  STH     .D2    B4, *B15(40h)
  11813198  8AA6                      BNOP    .S1    loc_118131B4, 5  ; XREF OUT: 0x118131B4:loc_118131B4
  1181319A  6E0C              ||      NOP
  1181319C  0090C0E8          .fphead n, l, W, BU, br, nosat, 1000110b
loc_118131A0:
  ; XREF IN: 0x1181318C(Code_Near_Jump)
  118131A0  C782                      MV      .L2    B5, B4
  118131A2  5DBC              ||      LDW     .D2    *-B15(4), A9
  118131A4  6E6C                      NOP            4
  118131A6  41AA                      SUB     .L2    B5, B4, B4
  118131A8  4126                      ADD     .L2    1, B4, B4
  118131AA  6392                      EXTU    .S2    B4, 16, 16, B4
  118131AC  DAED1302                  NOT     .L2    B4, B4
  118131B0  DE200002                  STH     .D2    B4, *B15(40h)
loc_118131B4:
  ; XREF IN: 0x11813198(Code_Near_Jump)
  118131B4  4DDC                      LDW     .D2    *-B15(8), A8
  118131B6  DD9C                      LDW     .D2    *-B15(10h), A9
  118131B8  6E6C                      NOP            4
  118131BA  09AE                      CMPLT   .L2    B5, B4, B0
  118131BC  0100E0EC          .fphead n, l, W, BU, nobr, nosat, 1100111b
  118131C0  20A10720            [B0]  BNOP    .S1    loc_118131CE, 5  ; XREF OUT: 0x118131CE:loc_118131CE
  118131C4  FAA01002                  SUB     .L2    B5, B4, B4
  118131C8  DE210002                  STH     .D2    B4, *B15(42h)
  118131CC  8AA4                      BNOP    .S1    loc_118131E4, 5  ; XREF OUT: 0x118131E4:loc_118131E4
loc_118131CE:
  ; XREF IN: 0x118131C0(Code_Near_Jump)
  118131CE  C782                      MV      .L2    B5, B4
  118131D0  5DDC              ||      LDW     .D2    *-B15(8), A9
  118131D2  41AA                      SUB     .L2    B5, B4, B4
  118131D4  4126                      ADD     .L2    1, B4, B4
  118131D6  6392                      EXTU    .S2    B4, 16, 16, B4
  118131D8  DAED1302                  NOT     .L2    B4, B4
  118131DC  808010E7          .fphead p, l, W, BU, br, nosat, 0111000b
  118131E0  DE210002                  STH     .D2    B4, *B15(42h)
loc_118131E4:
  ; XREF IN: 0x118131CC(Code_Near_Jump)
  118131E4  8E200002                  LDHU    .D2    *B15(40h), B4
  118131E8  07A4                      MV      .L2    B8, B5
  118131EA  6E4C                      NOP            3
  118131EC  DAED1302                  NOT     .L2    B4, B4
  118131F0  7A001102                  ADD     .L2    B8, B4, B4
  118131F4  5A201002                  ADD     .L2    1, B4, B4
  118131F8  DE220002                  STH     .D2    B4, *B15(44h)
  118131FC  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  11813200  8E210002                  LDHU    .D2    *B15(42h), B4
  11813204  DAED1302                  NOT     .L2    B4, B4
  11813208  41A2                      ADD     .L2    B5, B4, B4
  1181320A  4126                      ADD     .L2    1, B4, B4
  1181320C  DE230002                  STH     .D2    B4, *B15(46h)
  11813210  8E220002                  LDHU    .D2    *B15(44h), B4
  11813214  DE220002                  STH     .D2    B4, *B15(44h)
  11813218  8E230002                  LDHU    .D2    *B15(46h), B4
  1181321C  000090E0          .fphead p, l, W, BU, nobr, nosat, 0000100b
  11813220  DE230002                  STH     .D2    B4, *B15(46h)
  11813224  28009801                  MVK     .S1    3000h, A3
  11813228  68088001                  MVKH    .S1    100000h, A3
  1181322C  358D                      STW     .D2    A7, *-B15(20h)
  1181322E  4792                      MV      .L2X   A4, B4
  11813230  45BD                      STW     .D2    A8, *-B15(24h)
  11813232  C782                      MV      .L2    B5, B4
  11813234  2332                      SET     .S2    B4, 17, 17, B4
  11813236  45DD                      STW     .D2    A8, *-B15(28h)
  11813238  0794                      MV      .L2X   A8, B4
  1181323A  45FD                      STW     .D2    A8, *-B15(2Ch)
  1181323C  000000EF          .fphead n, l, W, BU, nobr, nosat, 1111000b
  11813240  8E200002                  LDHU    .D2    *B15(40h), B4
  11813244  F6823D02                  STW     .D2    B4, *B15(30h)
  11813248  2A100202                  MVK     .S2    420h, B4
  1181324C  6A010002                  MVKH    .S2    20000h, B4
  11813250  F6A23D02                  STW     .D2    B4, *B15(34h)
  11813254  8E220002                  LDHU    .D2    *B15(44h), B4
  11813258  C5DD                      STW     .D2    A8, *-B15(38h)
  1181325A  0795                      MV      .L2X   A10, B4
  1181325C  000010E8          .fphead p, l, W, BU, nobr, nosat, 1000000b
  11813260  C5FD                      STW     .D2    A8, *-B15(3Ch)
  11813262  5B34                      CALLP   .S2    sub_118135A4, B3  ; XREF OUT: 0x118135A4:sub_118135A4
  11813264  2626              ||      MVK     .L1    1, A4
  11813266  370E              ||      ADDAW   .D2    B15, 1, B4
  11813268  5B34                      CALLP   .S2    sub_118135A4, B3  ; XREF OUT: 0x118135A4:sub_118135A4
  1181326A  3202              ||      MVK     .S1    32, A4
  1181326C  FE080012          ||      ADDAW   .D2    B15, 8, B4
  11813270  2800A001                  MVK     .S1    4000h, A3
  11813274  68088001                  MVKH    .S1    100000h, A3
  11813278  F402BD01                  STW     .D2    A3, *B15(20h)
  1181327C  3680E0E0          .fphead n, l, W, BU, br, nosat, 0000111b
  11813280  8E210002                  LDHU    .D2    *B15(42h), B4
  11813284  F6823D02                  STW     .D2    B4, *B15(30h)
  11813288  2A000202                  MVK     .S2    400h, B4
  1181328C  6A010002                  MVKH    .S2    20000h, B4
  11813290  F6A23D02                  STW     .D2    B4, *B15(34h)
  11813294  8E230002                  LDHU    .D2    *B15(46h), B4
  11813298  C5DD                      STW     .D2    A8, *-B15(38h)
  1181329A  4DDC                      LDW     .D2    *-B15(8), A8
  1181329C  000010E8          .fphead p, l, W, BU, nobr, nosat, 1000000b
  118132A0  45BD                      STW     .D2    A8, *-B15(24h)
  118132A2  5B30                      CALLP   .S2    sub_118135A4, B3  ; XREF OUT: 0x118135A4:sub_118135A4
  118132A4  3222              ||      MVK     .S1    33, A4
  118132A6  370E              ||      ADDAW   .D2    B15, 1, B4
loc_118132A8:
  ; XREF IN: 0x11813158(Code_Near_Jump), 0x11813164(Code_Near_Jump), 0x1181316C(Code_Near_Jump), 0x11813174(Code_Near_Jump), 0x11813180(Code_Near_Jump)
  118132A8  E4623E05                  LDW     .D2    *B15(4Ch), A10
  118132AC  E692BE01                  LDW     .D2    *++B15(50h), B3
  118132B0  62A38C00                  BNOP    .S2    B3, 5
