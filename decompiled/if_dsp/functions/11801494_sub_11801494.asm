; ============================================================================
; Function: sub_11801494
; Address:  0x11801494 - 0x118016EC (size=600 bytes, chunks=1)
; Callees (2):
;   -> 0x118004D8 (sub_118004D8) [Code_Near_Call]
;   -> 0x1180082C (sub_1180082C) [Code_Near_Call]
; ============================================================================

sub_11801494:
  ; XREF IN: 0x118072C4(Data_Offset)
  11801494  F731                      STW     .D2    B3, *B15--(8)
  11801496  7785                      STDW    .D2    A11:A10, *B15--(8)
  11801498  F7CC                      SUBAW   .D2    B15, 6, B15
  1180149A  4667                      MV      .L1    A6, A11
  1180149C  0020E0ED          .fphead n, l, W, BU, nobr, nosat, 1101111b
  118014A0  4E56              ||      MV      .S1X   B4, A10
  118014A2  4713              ||      MV      .L2X   A6, B0
  118014A4  A605                      MVK     .L1    0, A3
  118014A6  1202              ||      MVK     .S1    0, A4
  118014A8  5612              ||      MV      .D1X   B4, A0
  118014AA  E6E9                [!B0] MVK     .L1    1, A3
  118014AC  6E6A              ||[!A0] MVK     .S1    1, A4
  118014AE  2866                      OR      .L1    A3, A4, A0
  118014B0  20A120C1            [A0]  BNOP    .S1    loc_118016E0, 5  ; XREF OUT: 0x118016E0:loc_118016E0
  118014B4  28A49601                  MVK     .S1    2D48h, A3
  118014B8  68C18801                  MVKH    .S1    11820000h, A3  ; XREF OUT: 0x11822D48:flt_11822D48
  118014BC  2D00E0E1          .fphead n, l, W, BU, nobr, nosat, 0001111b
  118014C0  64230C02                  LDDW    .D1    *A3(8), A5:A4
  118014C4  64030C03                  LDDW    .D1    *A3, A7:A6
  118014C8  5A003D02                  ADD     .L2    8, B15, B4
  118014CC  6E2C                      NOP            2
  118014CE  4520                      STDW    .D2    A5:A4, *B4(8)
  118014D0  C4031003                  STDW    .D2    A7:A6, *B4
  118014D4  2E780402                  LDB     .D2    *B14(478h), B4  ; XREF OUT: 0x1182D980:byte_1182D980
  118014D8  6E6C                      NOP            4
  118014DA  29C6                      OR      .L2    B6, B4, B0
  118014DC  000004E9          .fphead n, l, DW/NDW, W, nobr, nosat, 1001000b
  118014E0  13150030            [!B0] B       .S2    loc_11801588  ; XREF OUT: 0x11801588:loc_11801588
  118014E4  28C8CB31          ||[!B0] MVK     .S1    0FFFF9790h, A3
  118014E8  28F0CB32            [!B0] MVK     .S1    0FFFF97E0h, A5
  118014EC  28DC4B32            [!B0] MVK     .S1    0FFFF97B8h, A4
  118014F0  E8C08831            [!B0] MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11819790:unk_11819790
  118014F4  D90F8C3C            [!B0] MV      .L1    A3, A25
  118014F8  E8C08832          ||[!B0] MVKH    .S1    11810000h, A5  ; XREF OUT: 0x118197E0:unk_118197E0
  118014FC  E8C00832            [!B0] MVKH    .S1    11810000h, A4  ; XREF OUT: 0x118197B8:unk_118197B8
  11801500  AAB32002                  MVK     .S2    4167h, B4
  11801504  EAFA2002                  MVKH    .S2    41F50000h, B4
  11801508  7E1D0102                  STW     .D2    B4, *B14(474h)  ; XREF OUT: 0x1182D97C:dword_1182D97C
  1180150C  10FBFD0F                  B       .S1    sub_118004D8  ; XREF OUT: 0x118004D8:sub_118004D8
  11801510  2A223102                  MVK     .S2    6244h, B4
  11801514  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11816244:off_11816244
  11801518  28B44B02                  MVK     .S1    0FFFF9768h, A4
  1180151C  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11819768:unk_11819768
  11801520  62018101                  ADDKPC  .S2    loc_11801524, B3, 0  ; XREF OUT: 0x11801524:loc_11801524
loc_11801524:
  ; XREF IN: 0x11801520(Code_Near_Jump)
  11801524  2AA04B02                  MVK     .S2    0FFFF9740h, B4
  11801528  29C84B02                  MVK     .S1    0FFFF9790h, A4
  1180152C  EAC00802          ||      MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11819740:off_11819740
  11801530  13F7FD1F                  CALLP   .S2    sub_118004D8, B3  ; XREF OUT: 0x118004D8:sub_118004D8
  11801534  E8C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11819790:unk_11819790
  11801538  2AA64B02                  MVK     .S2    0FFFF974Ch, B4
  1180153C  29DC4B02                  MVK     .S1    0FFFF97B8h, A4
  11801540  EAC00802          ||      MVKH    .S2    11810000h, B4  ; XREF OUT: 0x1181974C:off_1181974C
  11801544  13F3FD1F                  CALLP   .S2    sub_118004D8, B3  ; XREF OUT: 0x118004D8:sub_118004D8
  11801548  E8C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x118197B8:unk_118197B8
  1180154C  2AAC4B02                  MVK     .S2    0FFFF9758h, B4
  11801550  29F04B02                  MVK     .S1    0FFFF97E0h, A4
  11801554  EAC00802          ||      MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11819758:off_11819758
  11801558  13F3FD1F                  CALLP   .S2    sub_118004D8, B3  ; XREF OUT: 0x118004D8:sub_118004D8
  1180155C  E8C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x118197E0:unk_118197E0
  11801560  5AA30002                  MVK     .L2    0, B4
  11801564  7E1C0102                  STW     .D2    B4, *B14(470h)  ; XREF OUT: 0x1182D978:dword_1182D978
  11801568  28C8CB01                  MVK     .S1    0FFFF9790h, A3
  1180156C  28DC4B02                  MVK     .S1    0FFFF97B8h, A4
  11801570  28F0CB02                  MVK     .S1    0FFFF97E0h, A5
  11801574  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11819790:unk_11819790
  11801578  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x118197B8:unk_118197B8
  1180157C  D90F8C0C                  MV      .L1    A3, A25
  11801580  3F780402          ||      STB     .D2    B4, *B14(478h)  ; XREF OUT: 0x1182D980:byte_1182D980
  11801584  E8C08802          ||      MVKH    .S1    11810000h, A5  ; XREF OUT: 0x118197E0:unk_118197E0
loc_11801588:
  ; XREF IN: 0x118014E0(Code_Near_Jump)
  11801588  466E                      MV      .L1    A4, A27
  1180158A  CE4E              ||      MV      .S1    A5, A26
  1180158C  9212                      MVK     .S1    16, A5
  1180158E  0795              ||      MV      .L2X   A10, B4
  11801590  F1082C0A          ||      MV      .D1    A11, A20
  11801594  AB991904          ||      MVK     .S2    3333h, B8
  11801598  D90FA808          ||      MV      .L1    A10, A17
  1180159C  D00080E1          .fphead n, l, W, BU, nobr, nosat, 0001100b
  118015A0  42000003          ||      MVK     .D2    0, B6
  118015A4  FB90AC02                  SUB     .L2X   B4, A11, B5
  118015A8  8B1D1B03          ||      SET     .S2    B6, 24, 29, B6
  118015AC  A9B20C0B          ||      MVK     .S1    1965h, A22
  118015B0  43808000          ||      MVK     .D2    4, B1
  118015B4  8665              ||      MV      .L1    A11, A3
  118015B6  1645              ||      MV      .D1    A10, A2
  118015B8  DB1FAC03                  MV      .L2X   A11, B7
  118015BC  000408E4          .fphead n, h, W, BU, nobr, nosat, 0100000b
  118015C0  EBD91F04          ||      MVKH    .S2    3FB30000h, B8
  118015C4  691D200B          ||      MVKH    .S1    403A0000h, A22
  118015C8  D740              ||      MV      .D2    B1, B2
  118015CA  5BEA                      SUB     .S2    B7, B4, B5
  118015CC  FBBA1402          ||      CMPLT   .L2X   B5, A5, B4
  118015D0  461F              ||      MV      .L1X   B6, A24
  118015D2  17E4              ||      MV      .D2    B8, B7
  118015D4  A006D80A          ||      MV      .S1    A22, A21
  118015D8  FBBA9402                  CMPLT   .L2X   B5, A5, B5
  118015DC  200380E2          .fphead n, l, W, BU, nobr, nosat, 0010100b
  118015E0  46FB              ||      MV      .L1X   B6, A23
  118015E2  09A6                      AND     .L2    B5, B4, B0
  118015E4  20A14430            [!B0] BNOP    .S1    loc_11801668, 5  ; XREF OUT: 0x11801668:loc_11801668
loc_118015E8:
  ; XREF IN: 0x1180165C(Code_Near_Jump)
  118015E8  6536C401                  LDW     .D1    *A17++(4), A3
  118015EC  6E1D0102          ||      LDW     .D2    *B14(474h), B4  ; XREF OUT: 0x1182D97C:dword_1182D97C
  118015F0  868D                      MV      .L1    A27, A4
  118015F2  6E0C                      NOP
  118015F4  9049FE0F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  118015F8  62018A01                  ADDKPC  .S2    loc_11801608, B3, 0  ; XREF OUT: 0x11801608:loc_11801608
  118015FC  000020E2          .fphead n, l, W, BU, nobr, nosat, 0010001b
  11801600  029E0C02                  MPYSP   .M2X   B4, A3, B4
  11801604  00400000                  NOP            3
loc_11801608:
  ; XREF IN: 0x118015F8(Code_Near_Jump)
  11801608  9345FE1F                  CALLP   .S2    sub_1180082C, B3  ; XREF OUT: 0x1180082C:sub_1180082C
  1180160C  4792              ||      MV      .L2X   A4, B4
  1180160E  068D              ||      MV      .L1    A26, A4
  11801610  6E1C8102                  LDW     .D2    *B14(470h), B5  ; XREF OUT: 0x1182D978:dword_1182D978
  11801614  42BC3C02                  ADDAW   .D2    B15, B5, B4
  11801618  6106                      ADD     .L2    8, B4, B6
  1180161A  C126                      ADD     .L2    1, B5, B4
  1180161C  400010E9          .fphead p, l, W, BU, nobr, nosat, 1001000b
  11801620  5A6F1002                  AND     .L2    3, B4, B4
  11801624  7E1C0102                  STW     .D2    B4, *B14(470h)  ; XREF OUT: 0x1182D978:dword_1182D978
  11801628  00CE9201                  MPYSP   .M1    A22, A4, A3
  1180162C  E6021802                  LDW     .D2    *B6, B4
  11801630  6EE98002                  LDW     .D2    *B14(3A4h), B5  ; XREF OUT: 0x1182D8AC:dword_1182D8AC
  11801634  D80F6402                  MV      .L1    A25, A4
  11801638  18028F01                  ADDSP   .L1    A24, A3, A3
  1180163C  00400000                  NOP            3
  11801640  007E9001                  MPYSP   .M1X   A3, B4, A3
  11801644  020E950F                  MPYSP   .M2    B8, B5, B31
  11801648  00400000                  NOP            3
  1180164C  933DFE1F                  CALLP   .S2    sub_1180082C, B3  ; XREF OUT: 0x1180082C:sub_1180082C
  11801650  02FE0F02          ||      MPYSP   .M2X   B31, A3, B4
  11801654  74365002                  STW     .D1    A4, *A20++(4)
  11801658  5AE00B01                  SUB     .L2    B2, 1, B2
  1180165C  10F5FF6F            [B2]  B       .S1    loc_118015E8  ; XREF OUT: 0x118015E8:loc_118015E8
  11801660  20814070            [!B2] BNOP    .S1    loc_118016E0, 4  ; XREF OUT: 0x118016E0:loc_118016E0
  11801664  00000000                  NOP
loc_11801668:
  ; XREF IN: 0x118015E4(Code_Near_Jump), 0x118016DC(Code_Near_Jump)
  11801668  6F1D0102                  LDW     .D2    *B14(474h), B4  ; XREF OUT: 0x1182D97C:dword_1182D97C
  1180166C  6436C801          ||      LDW     .D1    *A18++(4), A3
  11801670  868D                      MV      .L1    A27, A4
  11801672  6E0C                      NOP
  11801674  9039FE0F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  11801678  62018A01                  ADDKPC  .S2    loc_11801688, B3, 0  ; XREF OUT: 0x11801688:loc_11801688
  1180167C  000000E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  11801680  029E0C02                  MPYSP   .M2X   B4, A3, B4
  11801684  00400000                  NOP            3
loc_11801688:
  ; XREF IN: 0x11801678(Code_Near_Jump)
  11801688  9335FE1F                  CALLP   .S2    sub_1180082C, B3  ; XREF OUT: 0x1180082C:sub_1180082C
  1180168C  4792              ||      MV      .L2X   A4, B4
  1180168E  068D              ||      MV      .L1    A26, A4
  11801690  6E1C0102                  LDW     .D2    *B14(470h), B4  ; XREF OUT: 0x1182D978:dword_1182D978
  11801694  429CBC02                  ADDAW   .D2    B15, B4, B5
  11801698  D106                      ADD     .L2    8, B5, B5
  1180169A  4126                      ADD     .L2    1, B4, B4
  1180169C  400010E9          .fphead p, l, W, BU, nobr, nosat, 1001000b
  118016A0  5A6F1002                  AND     .L2    3, B4, B4
  118016A4  7E1C0102                  STW     .D2    B4, *B14(470h)  ; XREF OUT: 0x1182D978:dword_1182D978
  118016A8  00AE9201                  MPYSP   .M1    A21, A4, A3
  118016AC  E6021402                  LDW     .D2    *B5, B4
  118016B0  6EE98002                  LDW     .D2    *B14(3A4h), B5  ; XREF OUT: 0x1182D8AC:dword_1182D8AC
  118016B4  D80F6402                  MV      .L1    A25, A4
  118016B8  18E28E01                  ADDSP   .L1    A23, A3, A3
  118016BC  00400000                  NOP            3
  118016C0  007E9001                  MPYSP   .M1X   A3, B4, A3
  118016C4  02EE940F                  MPYSP   .M2    B7, B5, B31
  118016C8  00400000                  NOP            3
  118016CC  932DFE1F                  CALLP   .S2    sub_1180082C, B3  ; XREF OUT: 0x1180082C:sub_1180082C
  118016D0  02FE0F02          ||      MPYSP   .M2X   B31, A3, B4
  118016D4  74364C02                  STW     .D1    A4, *A19++(4)
  118016D8  5AE08700                  SUB     .L2    B1, 1, B1
  118016DC  20A1EA4F            [B1]  BNOP    .S1    loc_11801668, 5  ; XREF OUT: 0x11801668:loc_11801668
loc_118016E0:
  ; XREF IN: 0x118014B0(Code_Near_Jump), 0x11801660(Code_Near_Jump)
  118016E0  520C8007                  ADDK    .S2    24, B15
  118016E4  77C5                      LDDW    .D2    *++B15(8), A11:A10
  118016E6  F771                      LDW     .D2    *++B15(8), B3
  118016E8  6E6C                      NOP            4
  118016EA  EFA1                      BNOP    .S2    B3, 5
