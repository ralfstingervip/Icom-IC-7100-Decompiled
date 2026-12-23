; ============================================================================
; Function: sub_118068CC
; Address:  0x118068CC - 0x11806DB0 (size=1252 bytes, chunks=1)
; Callers (2):
;   <- 0x11806E44 (sub_11806DCC) [Code_Near_Call]
;   <- 0x11809420 (sub_118093A4) [Code_Near_Call]
; ============================================================================

sub_118068CC:
  ; XREF IN: 0x11806E44(Code_Near_Call), 0x11809420(Code_Near_Call)
  118068CC  3C02                      LDBU    .D1    *A4, A3
  118068CE  6E6C                      NOP            4
  118068D0  584F0C00                  AND     .L1    2, A3, A0
  118068D4  20A120C1            [A0]  BNOP    .S1    loc_11806B00, 5  ; XREF OUT: 0x11806B00:loc_11806B00
  118068D8  582F0C00                  AND     .L1    1, A3, A0
  118068DC  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  118068E0  218166D2            [!A0] BNOP    .S1    loc_11806DAC, 4  ; XREF OUT: 0x11806DAC:loc_11806DAC
  118068E4  5AA300D2          ||[!A0] MVK     .L2    0, B4
  118068E8  3E4202D2            [!A0] STB     .D2    B4, *B14(242h)  ; XREF OUT: 0x1182D74A:byte_1182D74A
  118068EC  73FE                      MVK     .S2    255, B4
  118068EE  A606              ||      MVK     .L1    0, A5
  118068F0  2920C003          ||      MVK     .S1    0FFFF8040h, A7
  118068F4  40000002          ||      MVK     .D1    0, A4
  118068F8  2B604003                  MVK     .S2    0FFFF80C0h, B6
  118068FC  C00000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  11806900  7F910002          ||      STW     .D2    B4, *B14(244h)  ; XREF OUT: 0x1182D74C:dword_1182D74C
  11806904  E8C08803          ||      MVKH    .S1    11810000h, A7  ; XREF OUT: 0x11818040:unk_11818040
  11806908  EAC00803                  MVKH    .S2    11810000h, B6  ; XREF OUT: 0x118180C0:unk_118180C0
  1180690C  5AA30400                  MVK     .L2    1, B0
  11806910  00E00320            [B0]  SPLOOPW        1
  11806914  672D                      SPMASK         5
  11806916  B201              ||      MVK     .S1    32, A3
  11806918  C6C2              ||      MV      .L1    A5, A6
  1180691A  E62C                      SPMASK         2
  1180691C  002C00EC          .fphead n, l, W, BU, nobr, nosat, 1100000b
  11806920  4792              ||      MV      .L2X   A4, B4
  11806922  2E47              ||      ADDK    .S1    2, A6
  11806924  E62C                      SPMASK         2
  11806926  C7B2              ||      MV      .L2X   A5, B5
  11806928  88CD              ||      CMPLT   .L1    A6, A3, A0
  1180692A  6748                [!A0] MVK     .L2    0, B0
  1180692C  C7371822          ||[B0]  STDW    .D2    B5:B4, *B6++(8)
  11806930  44371C22          ||[B0]  STDW    .D1    A5:A4, *A7++(8)
  11806934  6E2C                      NOP            2
  11806936  6E0C                      NOP
  11806938  00400300                  SPKERNEL        0,0
  1180693C  2D00E0E4          .fphead n, l, W, BU, nobr, nosat, 0100111b
  11806940  28A0C003                  MVK     .S1    0FFFF8140h, A7
  11806944  E8C08803                  MVKH    .S1    11810000h, A7  ; XREF OUT: 0x11818140:unk_11818140
  11806948  5AA30400                  MVK     .L2    1, B0
  1180694C  00E08320            [B0]  SPLOOPW        2
  11806950  E72C                      SPMASK         3
  11806952  2607              ||      MVK     .L1    0, A6
  11806954  C117              ||      ADD     .L2X   8, A7, B4
  11806956  662D                      SPMASK         4
  11806958  B201              ||      MVK     .S1    32, A3
  1180695A  2F16              ||      ADDK    .S2    16, B4
  1180695C  003B00EE          .fphead n, l, W, BU, nobr, nosat, 1110000b
  11806960  6087              ||      ADD     .L1    4, A6, A6
  11806962  AE17                      ADDK    .S1    16, A7
  11806964  C5411022          ||[B0]  STDW    .D2    A5:A4, *-B4(10h)
  11806968  88CD              ||      CMPLT   .L1    A6, A3, A0
  1180696A  6748                [!A0] MVK     .L2    0, B0
  1180696C  44411C22          ||[B0]  STDW    .D1    A5:A4, *-A7(10h)
  11806970  6E2C                      NOP            2
  11806972  6E0C                      NOP
  11806974  661C                      SPKERNEL        0,0
  11806976  A605                      MVK     .L1    0, A3
  11806978  7C9C8001                  STW     .D2    A3, *B14(270h)  ; XREF OUT: 0x1182D778:dword_1182D778
  1180697C  2200A0E6          .fphead n, l, W, BU, nobr, nosat, 0110101b
  11806980  AA5C7E02                  MVK     .S2    0FFFFFCB9h, B4
  11806984  EABF1F02                  MVKH    .S2    3F7F0000h, B4
  11806988  7E9A0002                  STW     .D2    B4, *B14(268h)  ; XREF OUT: 0x1182D770:dword_1182D770
  1180698C  5AA30402                  MVK     .L2    1, B4
  11806990  3E420202                  STB     .D2    B4, *B14(242h)  ; XREF OUT: 0x1182D74A:byte_1182D74A
  11806994  28083002                  MVK     .S1    6010h, A4
  11806998  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11816010:unk_11816010
  1180699C  64029001                  LDW     .D1    *A4, A3
  118069A0  00600000                  NOP            4
  118069A4  08188E02                  EXTU    .S1    A3, 16, 24, A5
  118069A8  584A9401                  CMPEQ   .L1    2, A5, A3
  118069AC  5A7A1402                  CMPEQ   .L2X   3, A5, B4
  118069B0  6E0C                      NOP
  118069B2  2876                      OR      .L1X   A3, B4, A0
  118069B4  5AA320D2            [!A0] MVK     .L2    8, B4
  118069B8  7E9B00D2            [!A0] STW     .D2    B4, *B14(26Ch)  ; XREF OUT: 0x1182D774:dword_1182D774
  118069BC  000000E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  118069C0  281080C1            [A0]  MVK     .S1    20h, A3
  118069C4  7C9B80C1            [A0]  STW     .D2    A3, *B14(26Ch)  ; XREF OUT: 0x1182D774:dword_1182D774
  118069C8  2A856B02                  MVK     .S2    0FFFFD70Ah, B4
  118069CC  EA111F02                  MVKH    .S2    3E230000h, B4
  118069D0  7E990002                  STW     .D2    B4, *B14(264h)  ; XREF OUT: 0x1182D76C:dword_1182D76C
  118069D4  7F980002                  STW     .D2    B4, *B14(260h)  ; XREF OUT: 0x1182D768:dword_1182D768
  118069D8  A605              ||      MVK     .L1    0, A3
  118069DA  3392                      MVK     .S2    52, B4
  118069DC  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  118069E0  4192                      ADD     .L2X   B4, A4, B4
  118069E2  4D10                      LDW     .D2    *B4, B4
  118069E4  5AEF1102                  AND     .L2    15, B4, B4
  118069E8  DB0B9100                  CMPLTU  .L2    8, B4, B1
  118069EC  A2E19202          ||      ADD     .S2    -9, B4, B5
  118069F0  DB4B1400                  CMPLTU  .L2    2, B5, B0
  118069F4  110F0050          ||[!B1] B       .S1    loc_11806A58  ; XREF OUT: 0x11806A58:loc_11806A58
  118069F8  C3899142          ||[B1]  SUB     .D2    B4, 12, B5
  118069FC  000030E0          .fphead p, l, W, BU, nobr, nosat, 0000001b
  11806A00  CF40              ||      MV      .S2    B1, B2
  11806A02  C610                      MV      .L1X   B1, A0
  11806A04  43200070          ||[!B2] MVK     .D2    1, B0
  11806A08  DB2B9440          ||[B1]  CMPLTU  .L2    1, B5, B1
  11806A0C  2A36EF02          ||      MVK     .S2    0FFFFDE6Ch, B5
  11806A10  110C0030            [!B0] B       .S1    loc_11806A60  ; XREF OUT: 0x11806A60:loc_11806A60
  11806A14  6AC18802          ||      MVKH    .S2    11820000h, B5  ; XREF OUT: 0x1182DE6C:off_1182DE6C
  11806A18  E68A14D2            [!A0] LDW     .D2    *B5[B4], B4
  11806A1C  020020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  11806A20  6E2C                      NOP            2
  11806A22  4740                      MV      .L2    B0, B2
  11806A24  A2411222          ||[B0]  ADD     .S2    -0Eh, B4, B4
  11806A28  91710060            [B2]  B       .S1    loc_11806DAC  ; XREF OUT: 0x11806DAC:loc_11806DAC
  11806A2C  DA2B1020          ||[B0]  CMPLTU  .L2    1, B4, B0
  11806A30  5BA30450            [!B1] MVK     .L2    1, B0
  11806A34  59A30052          ||[!B1] MVK     .L1    0, A4
  11806A38  7C978051          ||[!B1] STW     .D2    A3, *B14(25Ch)  ; XREF OUT: 0x1182D764:dword_1182D764
  11806A3C  020020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  11806A40  AB991932            [!B0] MVK     .S2    3333h, B4
  11806A44  69401F52          ||[!B1] MVKH    .S1    3E800000h, A4
  11806A48  7C978031          ||[!B0] STW     .D2    A3, *B14(25Ch)  ; XREF OUT: 0x1182D764:dword_1182D764
  11806A4C  7C980052            [!B1] STW     .D2    A4, *B14(260h)  ; XREF OUT: 0x1182D768:dword_1182D768
  11806A50  EA591F32            [!B0] MVKH    .S2    3EB30000h, B4
  11806A54  7E980032            [!B0] STW     .D2    B4, *B14(260h)  ; XREF OUT: 0x1182D768:dword_1182D768
loc_11806A58:
  ; XREF IN: 0x118069F4(Code_Near_Jump)
  11806A58  6E2C                      NOP            2
  11806A5A  6FA2                      BNOP    .S2    B4, 5  ; XREF OUT: 0x11806A68:loc_11806A68, 0x11806A78:loc_11806A78, 0x11806A88:loc_11806A88, 0x11806A98:loc_11806A98
  11806A5C  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
loc_11806A60:
  ; XREF IN: 0x11806A10(Code_Near_Jump)
  11806A60  7C978001                  STW     .D2    A3, *B14(25Ch)  ; XREF OUT: 0x1182D764:dword_1182D764
  11806A64  20A1D300                  BNOP    .S1    loc_11806DAC, 5  ; XREF OUT: 0x11806DAC:loc_11806DAC
loc_11806A68:
  ; XREF IN: 0x11806A5A(Code_Near_Jump), 0x1182DE8C(Data_Offset)
  11806A68  5AA30002                  MVK     .L2    0, B4
  11806A6C  6AC01E02                  MVKH    .S2    3D800000h, B4
  11806A70  7E970002                  STW     .D2    B4, *B14(25Ch)  ; XREF OUT: 0x1182D764:dword_1182D764
  11806A74  20A1D300                  BNOP    .S1    loc_11806DAC, 5  ; XREF OUT: 0x11806DAC:loc_11806DAC
loc_11806A78:
  ; XREF IN: 0x11806A5A(Code_Near_Jump), 0x1182DE88(Data_Offset)
  11806A78  5AA30002                  MVK     .L2    0, B4
  11806A7C  8A3D1302                  SET     .S2    B4, 25, 29, B4
  11806A80  7E970002                  STW     .D2    B4, *B14(25Ch)  ; XREF OUT: 0x1182D764:dword_1182D764
  11806A84  20A1CB00                  BNOP    .S1    loc_11806DAC, 5  ; XREF OUT: 0x11806DAC:loc_11806DAC
loc_11806A88:
  ; XREF IN: 0x11806A5A(Code_Near_Jump), 0x1182DE84(Data_Offset)
  11806A88  5AA30002                  MVK     .L2    0, B4
  11806A8C  6A201F02                  MVKH    .S2    3E400000h, B4
  11806A90  7E970002                  STW     .D2    B4, *B14(25Ch)  ; XREF OUT: 0x1182D764:dword_1182D764
  11806A94  20A1CB00                  BNOP    .S1    loc_11806DAC, 5  ; XREF OUT: 0x11806DAC:loc_11806DAC
loc_11806A98:
  ; XREF IN: 0x11806A5A(Code_Near_Jump), 0x1182DE80(Data_Offset)
  11806A98  5AA30002                  MVK     .L2    0, B4
  11806A9C  6A401F02                  MVKH    .S2    3E800000h, B4
  11806AA0  7E970002                  STW     .D2    B4, *B14(25Ch)  ; XREF OUT: 0x1182D764:dword_1182D764
  11806AA4  20A1C300                  BNOP    .S1    loc_11806DAC, 5  ; XREF OUT: 0x11806DAC:loc_11806DAC
loc_11806AA8:
  ; XREF IN: 0x11806A5A(Code_Near_Jump), 0x1182DE7C(Data_Offset)
  11806AA8  5AA30002                  MVK     .L2    0, B4
  11806AAC  6A601F02                  MVKH    .S2    3EC00000h, B4
  11806AB0  7E970002                  STW     .D2    B4, *B14(25Ch)  ; XREF OUT: 0x1182D764:dword_1182D764
  11806AB4  20A1C300                  BNOP    .S1    loc_11806DAC, 5  ; XREF OUT: 0x11806DAC:loc_11806DAC
loc_11806AB8:
  ; XREF IN: 0x11806A5A(Code_Near_Jump), 0x1182DE78(Data_Offset)
  11806AB8  5AA30002                  MVK     .L2    0, B4
  11806ABC  8A1D1302                  SET     .S2    B4, 24, 29, B4
  11806AC0  7E970002                  STW     .D2    B4, *B14(25Ch)  ; XREF OUT: 0x1182D764:dword_1182D764
  11806AC4  20A1BB00                  BNOP    .S1    loc_11806DAC, 5  ; XREF OUT: 0x11806DAC:loc_11806DAC
loc_11806AC8:
  ; XREF IN: 0x11806A5A(Code_Near_Jump), 0x1182DE74(Data_Offset)
  11806AC8  5AA30002                  MVK     .L2    0, B4
  11806ACC  6A901F02                  MVKH    .S2    3F200000h, B4
  11806AD0  7E970002                  STW     .D2    B4, *B14(25Ch)  ; XREF OUT: 0x1182D764:dword_1182D764
  11806AD4  20A1BB00                  BNOP    .S1    loc_11806DAC, 5  ; XREF OUT: 0x11806DAC:loc_11806DAC
loc_11806AD8:
  ; XREF IN: 0x11806A5A(Code_Near_Jump), 0x1182DE70(Data_Offset)
  11806AD8  5AA30002                  MVK     .L2    0, B4
  11806ADC  6AA01F02                  MVKH    .S2    3F400000h, B4
  11806AE0  7E970002                  STW     .D2    B4, *B14(25Ch)  ; XREF OUT: 0x1182D764:dword_1182D764
  11806AE4  20A1B300                  BNOP    .S1    loc_11806DAC, 5  ; XREF OUT: 0x11806DAC:loc_11806DAC
loc_11806AE8:
  ; XREF IN: 0x11806A5A(Code_Near_Jump), 0x1182DE6C(Data_Offset)
  11806AE8  5AA30002                  MVK     .L2    0, B4
  11806AEC  8AFD1202                  SET     .S2    B4, 23, 29, B4
  11806AF0  7E970002                  STW     .D2    B4, *B14(25Ch)  ; XREF OUT: 0x1182D764:dword_1182D764
  11806AF4  21A1B300                  BNOP    .S1    loc_11806DAC, 5  ; XREF OUT: 0x11806DAC:loc_11806DAC
  11806AF8  01000000          ||      NOP
  11806AFC  00000000          ||      NOP
loc_11806B00:
  ; XREF IN: 0x118068D4(Code_Near_Jump)
  11806B00  5B3F0C00                  AND     .L2X   1, A3, B0
  11806B04  43608102          ||      MVK     .D2    11, B5
  11806B08  A606              ||      MVK     .L1    0, A5
  11806B0A  761A              ||      MVK     .D1    0, A4
  11806B0C  29E04003          ||      MVK     .S1    0FFFF81C0h, A6
  11806B10  2A104103          ||      MVK     .S2    0FFFF8220h, B6
  11806B14  13200020            [B0]  B       .S2    loc_11806C00  ; XREF OUT: 0x11806C00:loc_11806C00
  11806B18  2940C103          ||      MVK     .S1    0FFFF8280h, A7
  11806B1C  300080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  11806B20  5AC01724          ||[B0]  SUB     .L2    B5, 2, B8
  11806B24  2B704102                  MVK     .S2    0FFFF82E0h, B4
  11806B28  DB1F9422          ||[B0]  MV      .L2X   A5, B5
  11806B2C  E8C00803          ||      MVKH    .S1    11810000h, A6  ; XREF OUT: 0x118181C0:unk_118181C0
  11806B30  E9C08803                  MVKH    .S1    11810000h, A7  ; XREF OUT: 0x11818280:unk_11818280
  11806B34  EAC00803          ||      MVKH    .S2    11810000h, B6  ; XREF OUT: 0x11818220:unk_11818220
  11806B38  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x118182E0:unk_118182E0
  11806B3C  A203A026            [B0]  MVC     .S2    B8, ILC
  11806B40  DA1F9C23            [B0]  MV      .L2X   A7, B7
  11806B44  DB1F1402                  MV      .L2X   A5, B4
  11806B48  2B604003          ||      MVK     .S2    0FFFF80C0h, B6
  11806B4C  2820C003          ||      MVK     .S1    0FFFF8040h, A7
  11806B50  7F910002                  STW     .D2    B4, *B14(244h)  ; XREF OUT: 0x1182D74C:dword_1182D74C
  11806B54  EBC00803          ||      MVKH    .S2    11810000h, B6  ; XREF OUT: 0x118180C0:unk_118180C0
  11806B58  E8C08803          ||      MVKH    .S1    11810000h, A7  ; XREF OUT: 0x11818040:unk_11818040
  11806B5C  5AA30400                  MVK     .L2    1, B0
  11806B60  00E00320            [B0]  SPLOOPW        1
  11806B64  672D                      SPMASK         5
  11806B66  B201              ||      MVK     .S1    32, A3
  11806B68  46C2              ||      MV      .L1    A4, A6
  11806B6A  2E47                      ADDK    .S1    2, A6
  11806B6C  E62C                      SPMASK         2
  11806B6E  C7B2              ||      MV      .L2X   A5, B5
  11806B70  88CD              ||      CMPLT   .L1    A6, A3, A0
  11806B72  6748                [!A0] MVK     .L2    0, B0
  11806B74  C7371822          ||[B0]  STDW    .D2    B5:B4, *B6++(8)
  11806B78  44371C22          ||[B0]  STDW    .D1    A5:A4, *A7++(8)
  11806B7C  CC02C0E3          .fphead n, l, W, BU, nobr, nosat, 0011110b
  11806B80  00200000                  NOP            2
  11806B84  00000000                  NOP
  11806B88  00400300                  SPKERNEL        0,0
  11806B8C  28A0C003                  MVK     .S1    0FFFF8140h, A7
  11806B90  E8C08803                  MVKH    .S1    11810000h, A7  ; XREF OUT: 0x11818140:unk_11818140
  11806B94  5AA30400                  MVK     .L2    1, B0
  11806B98  01E08320            [B0]  SPLOOPW        2
  11806B9C  00000000          ||      NOP
  11806BA0  E72C                      SPMASK         3
  11806BA2  2607              ||      MVK     .L1    0, A6
  11806BA4  C117              ||      ADD     .L2X   8, A7, B4
  11806BA6  662D                      SPMASK         4
  11806BA8  B201              ||      MVK     .S1    32, A3
  11806BAA  2F16              ||      ADDK    .S2    16, B4
  11806BAC  6087              ||      ADD     .L1    4, A6, A6
  11806BAE  AE17                      ADDK    .S1    16, A7
  11806BB0  C5411022          ||[B0]  STDW    .D2    A5:A4, *-B4(10h)
  11806BB4  88CD              ||      CMPLT   .L1    A6, A3, A0
  11806BB6  6748                [!A0] MVK     .L2    0, B0
  11806BB8  44411C22          ||[B0]  STDW    .D1    A5:A4, *-A7(10h)
  11806BBC  BB08E0E5          .fphead n, l, W, BU, nobr, nosat, 0101111b
  11806BC0  6E2C                      NOP            2
  11806BC2  6E0C                      NOP
  11806BC4  661C                      SPKERNEL        0,0
  11806BC6  2706                      MVK     .L2    0, B4
  11806BC8  7E9C0002                  STW     .D2    B4, *B14(270h)  ; XREF OUT: 0x1182D778:dword_1182D778
  11806BCC  5AA30402                  MVK     .L2    1, B4
  11806BD0  3E420202                  STB     .D2    B4, *B14(242h)  ; XREF OUT: 0x1182D74A:byte_1182D74A
  11806BD4  A866E601                  MVK     .S1    0FFFFCCCDh, A3
  11806BD8  68A69E01                  MVKH    .S1    3D4C0000h, A3
  11806BDC  000060E0          .fphead n, l, W, BU, nobr, nosat, 0000011b
  11806BE0  7C988001                  STW     .D2    A3, *B14(260h)  ; XREF OUT: 0x1182D768:dword_1182D768
  11806BE4  7C998001                  STW     .D2    A3, *B14(264h)  ; XREF OUT: 0x1182D76C:dword_1182D76C
  11806BE8  2A100002                  MVK     .S2    20h, B4
  11806BEC  7E9B0002                  STW     .D2    B4, *B14(26Ch)  ; XREF OUT: 0x1182D774:dword_1182D774
  11806BF0  21617300                  BNOP    .S1    loc_11806DAC, 3  ; XREF OUT: 0x11806DAC:loc_11806DAC
  11806BF4  2AD67F02          ||      MVK     .S2    0FFFFFFACh, B4
  11806BF8  EABF1F02                  MVKH    .S2    3F7F0000h, B4
  11806BFC  7E9A0002                  STW     .D2    B4, *B14(268h)  ; XREF OUT: 0x1182D770:dword_1182D770
loc_11806C00:
  ; XREF IN: 0x11806B14(Code_Near_Jump)
  11806C00  E70C                      SPLOOPD        2
  11806C02  4672              ||      MV      .L1X   B4, A3
  11806C04  4792              ||      MV      .L2X   A4, B4
  11806C06  C51D                      STDW    .D2    B5:B4, *B7++(8)
  11806C08  440D              ||      STDW    .D1    A5:A4, *A6++(8)
  11806C0A  451D                      STDW    .D2    B5:B4, *B6++(8)
  11806C0C  44370C02          ||      STDW    .D1    A5:A4, *A3++(8)
  11806C10  00400300                  SPKERNEL        0,0
  11806C14  59A30004                  MVK     .L1    0, A8
  11806C18  2706              ||      MVK     .L2    0, B4
  11806C1A  C6F3                      MV      .L1X   B7, A7
  11806C1C  2B00E4E8          .fphead n, l, DW/NDW, W, nobr, nosat, 1000111b
  11806C20  C411                      STW     .D1    B4, *A7
  11806C22  C7B1              ||      MV      .L2X   A3, B5
  11806C24  4511                      STW     .D2    B4, *B6
  11806C26  4411                      STW     .D1    B4, *A6
  11806C28  C510                      STW     .D2    B4, *B5
  11806C2A  2706                      MVK     .L2    0, B4
  11806C2C  29A0C101                  MVK     .S1    0FFFF8340h, A3
  11806C30  6FDA              ||      MVC     .S2    B4, ILC
  11806C32  670C                      SPLOOPD        1
  11806C34  E8C08801          ||      MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11818340:unk_11818340
  11806C38  44370C02                  STDW    .D1    A5:A4, *A3++(8)
  11806C3C  0102E0E2          .fphead n, l, W, BU, nobr, nosat, 0010111b
  11806C40  00400300                  SPKERNEL        0,0
  11806C44  28B0C103                  MVK     .S1    0FFFF8360h, A7
  11806C48  E8C08803                  MVKH    .S1    11810000h, A7  ; XREF OUT: 0x11818360:unk_11818360
  11806C4C  5AA30400                  MVK     .L2    1, B0
  11806C50  00E08320            [B0]  SPLOOPW        2
  11806C54  E72C                      SPMASK         3
  11806C56  2607              ||      MVK     .L1    0, A6
  11806C58  C117              ||      ADD     .L2X   8, A7, B4
  11806C5A  662D                      SPMASK         4
  11806C5C  002C00EC          .fphead n, l, W, BU, nobr, nosat, 1100000b
  11806C60  B201              ||      MVK     .S1    32, A3
  11806C62  2F16              ||      ADDK    .S2    16, B4
  11806C64  6087              ||      ADD     .L1    4, A6, A6
  11806C66  AE17                      ADDK    .S1    16, A7
  11806C68  C5411022          ||[B0]  STDW    .D2    A5:A4, *-B4(10h)
  11806C6C  88CD              ||      CMPLT   .L1    A6, A3, A0
  11806C6E  6748                [!A0] MVK     .L2    0, B0
  11806C70  44411C22          ||[B0]  STDW    .D1    A5:A4, *-A7(10h)
  11806C74  6E2C                      NOP            2
  11806C76  6E0C                      NOP
  11806C78  661C                      SPKERNEL        0,0
  11806C7A  A605                      MVK     .L1    0, A3
  11806C7C  8B0060ED          .fphead n, l, W, BU, nobr, nosat, 1101011b
  11806C80  7C9D8001                  STW     .D2    A3, *B14(274h)  ; XREF OUT: 0x1182D77C:dword_1182D77C
  11806C84  DA1F0C02                  MV      .L2X   A3, B4
  11806C88  7E9E0002                  STW     .D2    B4, *B14(278h)  ; XREF OUT: 0x1182D780:dword_1182D780
  11806C8C  5AA30802                  MVK     .L2    2, B4
  11806C90  3E420202                  STB     .D2    B4, *B14(242h)  ; XREF OUT: 0x1182D74A:byte_1182D74A
  11806C94  2A856B02                  MVK     .S2    0FFFFD70Ah, B4
  11806C98  EA111F02                  MVKH    .S2    3E230000h, B4
  11806C9C  7E990002                  STW     .D2    B4, *B14(264h)  ; XREF OUT: 0x1182D76C:dword_1182D76C
  11806CA0  7E980002                  STW     .D2    B4, *B14(260h)  ; XREF OUT: 0x1182D768:dword_1182D768
  11806CA4  2822B001                  MVK     .S1    6044h, A3
  11806CA8  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816044:unk_11816044
  11806CAC  64028C01                  LDW     .D1    *A3, A3
  11806CB0  58EF0D02                  AND     .L1    15, A3, A4
  11806CB4  D90B9100                  CMPLTU  .L1    8, A4, A1
  11806CB8  A0E19201          ||      ADD     .S1    -9, A4, A3
  11806CBC  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  11806CC0  D94B0C00                  CMPLTU  .L1    2, A3, A0
  11806CC4  930C0090          ||[!A1] B       .S2    loc_11806D24  ; XREF OUT: 0x11806D24:loc_11806D24
  11806CC8  C1899181          ||[A1]  SUB     .D1    A4, 12, A3
  11806CCC  CE40              ||      MV      .S1    A1, A2
  11806CCE  C710                      MV      .L2X   A1, B0
  11806CD0  412000B0          ||[!A2] MVK     .D1    1, A0
  11806CD4  D92B8C80          ||[A1]  CMPLTU  .L1    1, A3, A1
  11806CD8  2848EF01          ||      MVK     .S1    0FFFFDE90h, A3
  11806CDC  800000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  11806CE0  930900D0            [!A0] B       .S2    loc_11806D2C  ; XREF OUT: 0x11806D2C:loc_11806D2C
  11806CE4  68C18801          ||      MVKH    .S1    11820000h, A3  ; XREF OUT: 0x1182DE90:off_1182DE90
  11806CE8  648A8C31            [!B0] LDW     .D1    *A3[A4], A3
  11806CEC  6E2C                      NOP            2
  11806CEE  4640                      MV      .L1    A0, A2
  11806CF0  A04192C1          ||[A0]  ADD     .S1    -0Eh, A4, A3
  11806CF4  911900A0            [A2]  B       .S1    loc_11806DAC  ; XREF OUT: 0x11806DAC:loc_11806DAC
  11806CF8  D82B0CC0          ||[A0]  CMPLTU  .L1    1, A3, A0
  11806CFC  800000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  11806D00  59A30490            [!A1] MVK     .L1    1, A0
  11806D04  29008091          ||[!A1] MVK     .S1    0, A3
  11806D08  7C970094          ||[!A1] STW     .D2    A8, *B14(25Ch)  ; XREF OUT: 0x1182D764:dword_1182D764
  11806D0C  AB9919D2            [!A0] MVK     .S2    3333h, B4
  11806D10  69409F91          ||[!A1] MVKH    .S1    3E800000h, A3
  11806D14  7C9700D4          ||[!A0] STW     .D2    A8, *B14(25Ch)  ; XREF OUT: 0x1182D764:dword_1182D764
  11806D18  7C988091            [!A1] STW     .D2    A3, *B14(260h)  ; XREF OUT: 0x1182D768:dword_1182D768
  11806D1C  EA591FD2            [!A0] MVKH    .S2    3EB30000h, B4
  11806D20  7E9800D2            [!A0] STW     .D2    B4, *B14(260h)  ; XREF OUT: 0x1182D768:dword_1182D768
loc_11806D24:
  ; XREF IN: 0x11806CC4(Code_Near_Jump)
  11806D24  00200000                  NOP            2
  11806D28  62B38C00                  BNOP    .S2X   A3, 5  ; XREF OUT: 0x11806D32:loc_11806D32, 0x11806D42:loc_11806D42, 0x11806D4E:loc_11806D4E, 0x11806D5A:loc_11806D5A
loc_11806D2C:
  ; XREF IN: 0x11806CE0(Code_Near_Jump)
  11806D2C  7C970004                  STW     .D2    A8, *B14(25Ch)  ; XREF OUT: 0x1182D764:dword_1182D764
  11806D30  8AD1                      BNOP    .S1    loc_11806DAC, 5  ; XREF OUT: 0x11806DAC:loc_11806DAC
loc_11806D32:
  ; XREF IN: 0x11806D28(Code_Near_Jump), 0x1182DEB0(Data_Offset)
  11806D32  2706                      MVK     .L2    0, B4
  11806D34  6AC01E02                  MVKH    .S2    3D800000h, B4
  11806D38  7E970002                  STW     .D2    B4, *B14(25Ch)  ; XREF OUT: 0x1182D764:dword_1182D764
  11806D3C  008000E2          .fphead n, l, W, BU, br, nosat, 0010000b
  11806D40  8AAD                      BNOP    .S1    loc_11806DAC, 5  ; XREF OUT: 0x11806DAC:loc_11806DAC
loc_11806D42:
  ; XREF IN: 0x11806D28(Code_Near_Jump), 0x1182DEAC(Data_Offset)
  11806D42  2706                      MVK     .L2    0, B4
  11806D44  8A3D1302                  SET     .S2    B4, 25, 29, B4
  11806D48  7E970002                  STW     .D2    B4, *B14(25Ch)  ; XREF OUT: 0x1182D764:dword_1182D764
  11806D4C  8AAD                      BNOP    .S1    loc_11806DAC, 5  ; XREF OUT: 0x11806DAC:loc_11806DAC
loc_11806D4E:
  ; XREF IN: 0x11806D28(Code_Near_Jump), 0x1182DEA8(Data_Offset)
  11806D4E  2706                      MVK     .L2    0, B4
  11806D50  6A201F02                  MVKH    .S2    3E400000h, B4
  11806D54  7E970002                  STW     .D2    B4, *B14(25Ch)  ; XREF OUT: 0x1182D764:dword_1182D764
  11806D58  8AAD                      BNOP    .S1    loc_11806DAC, 5  ; XREF OUT: 0x11806DAC:loc_11806DAC
loc_11806D5A:
  ; XREF IN: 0x11806D28(Code_Near_Jump), 0x1182DEA4(Data_Offset)
  11806D5A  2706                      MVK     .L2    0, B4
  11806D5C  008020E9          .fphead n, l, W, BU, br, nosat, 1001001b
  11806D60  6A401F02                  MVKH    .S2    3E800000h, B4
  11806D64  7E970002                  STW     .D2    B4, *B14(25Ch)  ; XREF OUT: 0x1182D764:dword_1182D764
  11806D68  8AA9                      BNOP    .S1    loc_11806DAC, 5  ; XREF OUT: 0x11806DAC:loc_11806DAC
loc_11806D6A:
  ; XREF IN: 0x11806D28(Code_Near_Jump), 0x1182DEA0(Data_Offset)
  11806D6A  2706                      MVK     .L2    0, B4
  11806D6C  6A601F02                  MVKH    .S2    3EC00000h, B4
  11806D70  7E970002                  STW     .D2    B4, *B14(25Ch)  ; XREF OUT: 0x1182D764:dword_1182D764
  11806D74  8AA9                      BNOP    .S1    loc_11806DAC, 5  ; XREF OUT: 0x11806DAC:loc_11806DAC
loc_11806D76:
  ; XREF IN: 0x11806D28(Code_Near_Jump), 0x1182DE9C(Data_Offset)
  11806D76  2706                      MVK     .L2    0, B4
  11806D78  8A1D1302                  SET     .S2    B4, 24, 29, B4
  11806D7C  008080E4          .fphead n, l, W, BU, br, nosat, 0100100b
  11806D80  7E970002                  STW     .D2    B4, *B14(25Ch)  ; XREF OUT: 0x1182D764:dword_1182D764
  11806D84  8AA5                      BNOP    .S1    loc_11806DAC, 5  ; XREF OUT: 0x11806DAC:loc_11806DAC
loc_11806D86:
  ; XREF IN: 0x11806D28(Code_Near_Jump), 0x1182DE98(Data_Offset)
  11806D86  2706                      MVK     .L2    0, B4
  11806D88  6A901F02                  MVKH    .S2    3F200000h, B4
  11806D8C  7E970002                  STW     .D2    B4, *B14(25Ch)  ; XREF OUT: 0x1182D764:dword_1182D764
  11806D90  8AA5                      BNOP    .S1    loc_11806DAC, 5  ; XREF OUT: 0x11806DAC:loc_11806DAC
loc_11806D92:
  ; XREF IN: 0x11806D28(Code_Near_Jump), 0x1182DE94(Data_Offset)
  11806D92  2706                      MVK     .L2    0, B4
  11806D94  6AA01F02                  MVKH    .S2    3F400000h, B4
  11806D98  7E970002                  STW     .D2    B4, *B14(25Ch)  ; XREF OUT: 0x1182D764:dword_1182D764
  11806D9C  008040E2          .fphead n, l, W, BU, br, nosat, 0010010b
  11806DA0  8AA1                      BNOP    .S1    loc_11806DAC, 5  ; XREF OUT: 0x11806DAC:loc_11806DAC
loc_11806DA2:
  ; XREF IN: 0x11806D28(Code_Near_Jump), 0x1182DE90(Data_Offset)
  11806DA2  2706                      MVK     .L2    0, B4
  11806DA4  8AFD1202                  SET     .S2    B4, 23, 29, B4
  11806DA8  7E970002                  STW     .D2    B4, *B14(25Ch)  ; XREF OUT: 0x1182D764:dword_1182D764
loc_11806DAC:
  ; XREF IN: 0x118068E0(Code_Near_Jump), 0x11806A28(Code_Near_Jump), 0x11806A64(Code_Near_Jump), 0x11806A74(Code_Near_Jump), 0x11806A84(Code_Near_Jump), 0x11806A94(Code_Near_Jump), 0x11806AA4(Code_Near_Jump), 0x11806AB4(Code_Near_Jump), ... (+15)
  11806DAC  62A38C00                  BNOP    .S2    B3, 5
