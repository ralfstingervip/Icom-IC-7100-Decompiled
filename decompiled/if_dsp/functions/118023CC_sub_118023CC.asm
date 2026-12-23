; ============================================================================
; Function: sub_118023CC
; Address:  0x118023CC - 0x11802590 (size=452 bytes, chunks=1)
; Callees (4):
;   -> 0x118003C0 (sub_118003C0) [Code_Near_Call]
;   -> 0x118004D8 (sub_118004D8) [Code_Near_Call]
;   -> 0x11815DE0 (sub_11815DE0) [Code_Near_Call]
;   -> 0x1180082C (sub_1180082C) [Code_Near_Call]
; ============================================================================

sub_118023CC:
  ; XREF IN: 0x118070A0(Data_Offset), 0x118070E8(Data_Offset)
  118023CC  F731                      STW     .D2    B3, *B15--(8)
  118023CE  7726                      STW     .D2    A12, *B15--(8)
  118023D0  C4353C05                  STDW    .D2    A11:A10, *B15--(8)
  118023D4  6EE30000                  LDW     .D2    *B14(38Ch), B0  ; XREF OUT: 0x1182D894:dword_1182D894
  118023D8  4666                      MV      .L1    A4, A11
  118023DA  6E4C                      NOP            3
  118023DC  0000E0E9          .fphead n, l, W, BU, nobr, nosat, 1001111b
  118023E0  91050020            [B0]  B       .S1    loc_1180240C  ; XREF OUT: 0x1180240C:loc_1180240C
  118023E4  5AA30432          ||[!B0] MVK     .L2    1, B4
  118023E8  7EE30032            [!B0] STW     .D2    B4, *B14(38Ch)  ; XREF OUT: 0x1182D894:dword_1182D894
  118023EC  6EE40020            [B0]  LDW     .D2    *B14(390h), B0  ; XREF OUT: 0x1182D898:dword_1182D898
  118023F0  00400000                  NOP            3
  118023F4  10FCFB0F                  B       .S1    sub_118003C0  ; XREF OUT: 0x118003C0:sub_118003C0
  118023F8  28104602                  MVK     .S1    0FFFF8C20h, A4
  118023FC  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11818C20:unk_11818C20
  11802400  62418101                  ADDKPC  .S2    loc_11802404, B3, 2  ; XREF OUT: 0x11802404:loc_11802404
loc_11802404:
  ; XREF IN: 0x11802400(Code_Near_Jump)
  11802404  6EE40000                  LDW     .D2    *B14(390h), B0  ; XREF OUT: 0x1182D898:dword_1182D898
  11802408  00400000                  NOP            3
loc_1180240C:
  ; XREF IN: 0x118023E0(Code_Near_Jump)
  1180240C  6E0C                      NOP
  1180240E  67EA                [!B0] MVK     .L2    1, B4
  11802410  2B244622          ||[B0]  MVK     .S2    0FFFF8C48h, B4
  11802414  900A0020          ||[B0]  B       .S1    loc_11802454  ; XREF OUT: 0x11802454:loc_11802454
  11802418  7EE40032            [!B0] STW     .D2    B4, *B14(390h)  ; XREF OUT: 0x1182D898:dword_1182D898
  1180241C  800000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  11802420  28104625            [B0]  MVK     .S1    0FFFF8C20h, A10
  11802424  EAC00822            [B0]  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11818C48:unk_11818C48
  11802428  E8C00825            [B0]  MVKH    .S1    11810000h, A10  ; XREF OUT: 0x11818C20:unk_11818C20
  1180242C  D81F1026            [B0]  MV      .L1X   B4, A12
  11802430  10F4FB0F                  B       .S1    sub_118003C0  ; XREF OUT: 0x118003C0:sub_118003C0
  11802434  28244602                  MVK     .S1    0FFFF8C48h, A4
  11802438  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11818C48:unk_11818C48
  1180243C  62418801                  ADDKPC  .S2    loc_11802440, B3, 2  ; XREF OUT: 0x11802440:loc_11802440
loc_11802440:
  ; XREF IN: 0x1180243C(Code_Near_Jump)
  11802440  2B244602                  MVK     .S2    0FFFF8C48h, B4
  11802444  28104605          ||      MVK     .S1    0FFFF8C20h, A10
  11802448  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11818C48:unk_11818C48
  1180244C  E8C00805                  MVKH    .S1    11810000h, A10  ; XREF OUT: 0x11818C20:unk_11818C20
  11802450  D81F1006                  MV      .L1X   B4, A12
loc_11802454:
  ; XREF IN: 0x11802414(Code_Near_Jump)
  11802454  2E980300                  LDB     .D2    *B14(398h), B0  ; XREF OUT: 0x1182D8A0:byte_1182D8A0
  11802458  20A13430            [!B0] BNOP    .S1    loc_118024A8, 5  ; XREF OUT: 0x118024A8:loc_118024A8
  1180245C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  11802460  100FFC0F                  B       .S1    sub_118004D8  ; XREF OUT: 0x118004D8:sub_118004D8
  11802464  2852C501                  MVK     .S1    0FFFF8AA4h, A3
  11802468  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11818AA4:off_11818AA4
  1180246C  62018501                  ADDKPC  .S2    loc_11802474, B3, 0  ; XREF OUT: 0x11802474:loc_11802474
  11802470  C791                      MV      .L2X   A3, B4
  11802472  0685                      MV      .L1    A10, A4
loc_11802474:
  ; XREF IN: 0x1180246C(Code_Near_Jump)
  11802474  2A584502                  MVK     .S2    0FFFF8AB0h, B4
  11802478  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11818AB0:off_11818AB0
  1180247C  000000E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  11802480  130BFC1F                  CALLP   .S2    sub_118004D8, B3  ; XREF OUT: 0x118004D8:sub_118004D8
  11802484  0686              ||      MV      .L1    A12, A4
  11802486  A606                      MVK     .L1    0, A5
  11802488  1202              ||      MVK     .S1    0, A4
  1180248A  2706                      MVK     .L2    0, B4
  1180248C  2938C601                  MVK     .S1    0FFFF8C70h, A3
  11802490  6FDA              ||      MVC     .S2    B4, ILC
  11802492  670C                      SPLOOPD        1
  11802494  E8C08801          ||      MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11818C70:unk_11818C70
  11802498  44370C02                  STDW    .D1    A5:A4, *A3++(8)
  1180249C  0802C0E2          .fphead n, l, W, BU, nobr, nosat, 0010110b
  118024A0  671C                      SPKERNEL        1,0
  118024A2  2706                      MVK     .L2    0, B4
  118024A4  3E980302                  STB     .D2    B4, *B14(398h)  ; XREF OUT: 0x1182D8A0:byte_1182D8A0
loc_118024A8:
  ; XREF IN: 0x11802458(Code_Near_Jump)
  118024A8  7801AC01                  SPTRUNC .L1    A11, A3
  118024AC  6EE50003                  LDW     .D2    *B14(394h), B6  ; XREF OUT: 0x1182D89C:dword_1182D89C
  118024B0  2A38C602                  MVK     .S2    0FFFF8C70h, B5
  118024B4  EAC08802                  MVKH    .S2    11810000h, B5  ; XREF OUT: 0x11818C70:unk_11818C70
  118024B8  58038C01                  ABS     .L1    A3, A3
  118024BC  000020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  118024C0  58098C01                  INTSP   .L1    A3, A3
  118024C4  6E4C                      NOP            3
  118024C6  B5C4                      STW     .D2    A3, *B5[B6]
  118024C8  4127                      ADD     .L2    1, B6, B4
  118024CA  2346                      SHR     .S2    B4, 2, B4
  118024CC  43BE                      SHRU    .S2    B4, 1Dh, B4
  118024CE  41C2                      ADD     .L2    B6, B4, B4
  118024D0  5A201002                  ADD     .L2    1, B4, B4
  118024D4  5A0F1302                  AND     .L2    -8, B4, B4
  118024D8  41CA                      SUB     .L2    B6, B4, B4
  118024DA  4126                      ADD     .L2    1, B4, B4
  118024DC  0000C0E9          .fphead n, l, W, BU, nobr, nosat, 1001110b
  118024E0  7EE50002                  STW     .D2    B4, *B14(394h)  ; XREF OUT: 0x1182D89C:dword_1182D89C
  118024E4  A866E601                  MVK     .S1    0FFFFCCCDh, A3
  118024E8  68269E01                  MVKH    .S1    3C4C0000h, A3
  118024EC  C6C1                      MV      .L1    A3, A6
  118024EE  C791                      MV      .L2X   A3, B4
  118024F0  5AA3980F                  MVK     .L2    6, B31
  118024F4  E70C                      SPLOOPD        2
  118024F6  C692              ||      MV      .L1X   B5, A4
  118024F8  A203FC06          ||      MVC     .S2    B31, ILC
  118024FC  000C00E5          .fphead n, l, W, BU, nobr, nosat, 0101000b
  11802500  3C0C                      LDW     .D1    *A4++(4), A3
  11802502  6E4C                      NOP            3
  11802504  672C                      SPMASK         1
  11802506  46B2              ||      MV      .L1X   B4, A5
  11802508  A0AE0C00                  CMPLTSP .S1    A5, A3, A0
  1180250C  01404304                  SPKERNEL        2,1
  11802510  D80F8CC2          ||[A0]  MV      .L1    A3, A5
  11802514  6E0C                      NOP
  11802516  C792                      MV      .L2X   A5, B4
  11802518  131C2710                  CALLP   .S2    sub_11815DE0, B3  ; XREF OUT: 0x11815DE0:sub_11815DE0
  1180251C  040060E4          .fphead n, l, W, BU, nobr, nosat, 0100011b
  11802520  D80F1802          ||      MV      .L1    A6, A4
  11802524  006E9101                  MPYSP   .M1    A11, A4, A3
  11802528  58A30002                  MVK     .L1    0, A4
  1180252C  68002102                  MVKH    .S1    42000000h, A4
  11802530  00000000                  NOP
  11802534  008E8C08                  MPYSP   .M1    A4, A3, A17
  11802538  0685                      MV      .L1    A10, A4
  1180253A  6E4C                      NOP            3
  1180253C  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  11802540  935DFC1F                  CALLP   .S2    sub_1180082C, B3  ; XREF OUT: 0x1180082C:sub_1180082C
  11802544  DA1F4402          ||      MV      .L2X   A17, B4
  11802548  935DFC1F                  CALLP   .S2    sub_1180082C, B3  ; XREF OUT: 0x1180082C:sub_1180082C
  1180254C  8798              ||      MV      .L2X   A17, B4
  1180254E  462A              ||      MV      .L1    A4, A17
  11802550  A0063002          ||      MV      .S1    A12, A4
  11802554  2A143002                  MVK     .S2    6028h, B4
  11802558  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11816028:unk_11816028
  1180255C  C00000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  11802560  E6021002                  LDW     .D2    *B4, B4
  11802564  18824402                  ADDSP   .L1    A4, A17, A4
  11802568  2ACBA102                  MVK     .S2    4396h, B5
  1180256C  EA059E02                  MVKH    .S2    3C0B0000h, B5
  11802570  A866E601                  MVK     .S1    0FFFFCCCDh, A3
  11802574  0B1F1300                  EXTU    .S2    B4, 24, 31, B0
  11802578  019E1402          ||      MPYSP   .M1X   A4, B5, A4
  1180257C  68469F01          ||      MVKH    .S1    3E8C0000h, A3
  11802580  006E2C32            [!B0] MPYSP   .M1    A3, A11, A4
  11802584  77C5                      LDDW    .D2    *++B15(8), A11:A10
  11802586  7766                      LDW     .D2    *++B15(8), A12
  11802588  F771                      LDW     .D2    *++B15(8), B3
  1180258A  6E6C                      NOP            4
  1180258C  62A38C00                  BNOP    .S2    B3, 5
