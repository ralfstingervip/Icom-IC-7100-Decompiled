; ============================================================================
; Function: sub_1180B804
; Address:  0x1180B804 - 0x1180BBB0 (size=940 bytes, chunks=1)
; Callers (1):
;   <- 0x1180DD44 (sub_1180DAC0) [Code_Near_Call]
; Callees (3):
;   -> 0x11814E20 (sub_11814E20) [Code_Near_Call]
;   -> 0x11815DE0 (sub_11815DE0) [Code_Near_Call]
;   -> 0x1180B718 (sub_1180B718) [Code_Near_Call]
; ============================================================================

sub_1180B804:
  ; XREF IN: 0x1180DD44(Code_Near_Call)
  1180B804  F731                      STW     .D2    B3, *B15--(8)
  1180B806  47E2                      MV      .L2    B4, B7
  1180B808  2E500000                  LDB     .D2    *B14(50h), B0  ; XREF OUT: 0x1182D558:byte_1182D558
  1180B80C  6E6C                      NOP            4
  1180B80E  678A                [B0]  MVK     .L2    0, B4
  1180B810  3E500022            [B0]  STB     .D2    B4, *B14(50h)  ; XREF OUT: 0x1182D558:byte_1182D558
  1180B814  5AA30022            [B0]  MVK     .L2    0, B4
  1180B818  7E150022            [B0]  STW     .D2    B4, *B14(54h)  ; XREF OUT: 0x1182D55C:dword_1182D55C
  1180B81C  000060E1          .fphead n, l, W, BU, nobr, nosat, 0001011b
  1180B820  6E0E8000                  LDW     .D2    *B14(38h), B1  ; XREF OUT: 0x1182D540:dword_1182D540
  1180B824  58A30008                  MVK     .L1    0, A16
  1180B828  6E150004                  LDW     .D2    *B14(54h), B8  ; XREF OUT: 0x1182D55C:dword_1182D55C
  1180B82C  00200000                  NOP            2
  1180B830  20A12250            [!B1] BNOP    .S1    loc_1180B864, 5  ; XREF OUT: 0x1180B864:loc_1180B864
  1180B834  6E650102                  LDW     .D2    *B14(594h), B4  ; XREF OUT: 0x1182DA9C:dword_1182DA9C
  1180B838  6E6C                      NOP            4
  1180B83A  0DD2                      LDB     .D2    *B4(6), B0
  1180B83C  000001E8          .fphead n, l, W, HU, nobr, nosat, 1000000b
  1180B840  00600000                  NOP            4
  1180B844  20A1B521            [B0]  BNOP    .S1    loc_1180BBAA, 5  ; XREF OUT: 0x1180BBAA:loc_1180BBAA
  1180B848  283CB001                  MVK     .S1    6078h, A3
  1180B84C  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816078:unk_11816078
  1180B850  14028C01                  LDBU    .D1    *A3, A3
  1180B854  6E150004                  LDW     .D2    *B14(54h), B8  ; XREF OUT: 0x1182D55C:dword_1182D55C
  1180B858  6E4C                      NOP            3
  1180B85A  8239                      EXTU    .S1    A3, 25, 31, A0
  1180B85C  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  1180B860  20A1A5C1            [A0]  BNOP    .S1    loc_1180BBAA, 5  ; XREF OUT: 0x1180BBAA:loc_1180BBAA
loc_1180B864:
  ; XREF IN: 0x1180B830(Code_Near_Jump)
  1180B864  2766                      MVK     .L2    3, B4
  1180B866  E70D                      SPLOOPD        4
  1180B868  46C2              ||      MV      .L1    A4, A6
  1180B86A  6FDA              ||      MVC     .S2    B4, ILC
  1180B86C  24379804                  LDNDW   .D1    *A6++(8), A9:A8
  1180B870  6E6C                      NOP            4
  1180B872  0794                      MV      .L2X   A8, B4
  1180B874  002E2502          ||      MPYSP   .M1    A9, A9, A4
  1180B878  028E9002                  MPYSP   .M2    B4, B4, B5
  1180B87C  1802C0E2          .fphead n, l, W, BU, nobr, nosat, 0010110b
  1180B880  6E0C                      NOP
  1180B882  672C                      SPMASK         1
  1180B884  A605              ||      MVK     .L1    0, A3
  1180B886  662D                      SPMASK         4
  1180B888  881D8F02          ||      SET     .S1    A3, 24, 29, A5
  1180B88C  E62C                      SPMASK         2
  1180B88E  07D8              ||      MV      .L2X   A16, B6
  1180B890  00AE9001          ||      MPYSP   .M1    A5, A4, A3
  1180B894  672C                      SPMASK         1
  1180B896  06E8              ||      MV      .L1    A16, A7
  1180B898  02BE1402          ||      MPYSP   .M2X   B5, A5, B4
  1180B89C  CA0C60E5          .fphead n, l, W, BU, nobr, nosat, 0101011b
  1180B8A0  00200000                  NOP            2
  1180B8A4  18629C03                  ADDSP   .L1    A3, A7, A7
  1180B8A8  0140030C                  SPKERNEL        3,0
  1180B8AC  1A821803          ||      ADDSP   .L2    B4, B6, B6
  1180B8B0  00400000                  NOP            3
  1180B8B4  1AD21C02                  ADDSP   .L2X   B6, A7, B4
  1180B8B8  00400000                  NOP            3
  1180B8BC  628E2000                  CMPGTSP .S2    B4, B8, B0
  1180B8C0  2A60B032            [!B0] MVK     .S2    60C0h, B5
  1180B8C4  EAC08832            [!B0] MVKH    .S2    11810000h, B5  ; XREF OUT: 0x118160C0:unk_118160C0
  1180B8C8  E62A9432            [!B0] LDW     .D2    *B5[B1], B5
  1180B8CC  3A822032            [!B0] SUBSP   .L2    B4, B8, B4
  1180B8D0  A05C8431            [!B0] SHL     .S1X   B1, 2, A3
  1180B8D4  00200000                  NOP            2
  1180B8D8  028E1432            [!B0] MPYSP   .M2    B4, B5, B4
  1180B8DC  00400000                  NOP            3
  1180B8E0  1A822033            [!B0] ADDSP   .L2    B4, B8, B6
  1180B8E4  2A58B022            [B0]  MVK     .S2    60B0h, B5
  1180B8E8  EAC08822            [B0]  MVKH    .S2    11810000h, B5  ; XREF OUT: 0x118160B0:unk_118160B0
  1180B8EC  E42A9421            [B0]  LDW     .D2    *B5[B1], A3
  1180B8F0  3A822022            [B0]  SUBSP   .L2    B4, B8, B4
  1180B8F4  00400000                  NOP            3
  1180B8F8  029E0C22            [B0]  MPYSP   .M2X   B4, A3, B4
  1180B8FC  A05C8421            [B0]  SHL     .S1X   B1, 2, A3
  1180B900  00200000                  NOP            2
  1180B904  1A822023            [B0]  ADDSP   .L2    B4, B8, B6
  1180B908  285C3002                  MVK     .S1    60B8h, A4
  1180B90C  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x118160B8:unk_118160B8
  1180B910  78808C01                  ADD     .L1    A4, A3, A3
  1180B914  64028C01                  LDW     .D1    *A3, A3
  1180B918  007E9801                  MPYSP   .M1X   A3, B6, A3
  1180B91C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  1180B920  4E010002                  LDH     .D2    *B14(2), B4  ; XREF OUT: 0x1182D50A:word_1182D50A
  1180B924  6E6C                      NOP            4
  1180B926  2712                      CMPLT   .L2    0, B4, B0
  1180B928  20A11730            [!B0] BNOP    .S1    loc_1180B94E, 5  ; XREF OUT: 0x1180B94E:loc_1180B94E
  1180B92C  41EE                      ADD     .L2    -1, B4, B4
  1180B92E  63A2                      EXT     .S2    B4, 16, 16, B4
  1180B930  DA0A1400                  CMPLT   .L2    0, B5, B0
  1180B934  5E018022            [B0]  STH     .D2    B5, *B14(2)  ; XREF OUT: 0x1182D50A:word_1182D50A
  1180B938  5AA30032            [!B0] MVK     .L2    0, B4
  1180B93C  000040E1          .fphead n, l, W, BU, nobr, nosat, 0001010b
  1180B940  3E000032            [!B0] STB     .D2    B4, *B14
  1180B944  5F010032            [!B0] STH     .D2    B4, *B14(2)  ; XREF OUT: 0x1182D50A:word_1182D50A
  1180B948  DB0F9032          ||[!B0] MV      .L2    B4, B5
  1180B94C  0AA4              ||      BNOP    .S1    loc_1180B960, 5  ; XREF OUT: 0x1180B960:loc_1180B960
loc_1180B94E:
  ; XREF IN: 0x1180B928(Code_Near_Jump)
  1180B94E  2706                      MVK     .L2    0, B4
  1180B950  3E000002                  STB     .D2    B4, *B14
  1180B954  5F010002                  STH     .D2    B4, *B14(2)  ; XREF OUT: 0x1182D50A:word_1182D50A
  1180B958  DA0F9002          ||      MV      .L2    B4, B5
  1180B95C  008000E1          .fphead n, l, W, BU, br, nosat, 0001000b
loc_1180B960:
  ; XREF IN: 0x1180B94C(Code_Near_Jump)
  1180B960  2A003002                  MVK     .S2    6000h, B4
  1180B964  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11816000:unk_11816000
  1180B968  E6021002                  LDW     .D2    *B4, B4
  1180B96C  DA0A9402                  CMPLT   .L2    0, B5, B5
  1180B970  5AA38404                  MVK     .L2    1, B9
  1180B974  00200000                  NOP            2
  1180B978  A2091104                  SHRU    .S2    B4, 8, B8
  1180B97C  9A2F2104                  ANDN    .L2    B9, B8, B8
  1180B980  FB0F1500                  OR      .L2    B8, B5, B0
  1180B984  6E168002          ||      LDW     .D2    *B14(58h), B5  ; XREF OUT: 0x1182D560:dword_1182D560
  1180B988  20A13320            [B0]  BNOP    .S1    loc_1180BA4C, 5  ; XREF OUT: 0x1180BA4C:loc_1180BA4C
  1180B98C  7C158001                  STW     .D2    A3, *B14(54h)  ; XREF OUT: 0x1182D55C:dword_1182D55C
  1180B990  A3001804                  SPDP    .S2    B6, B9:B8
  1180B994  A826B102          ||      MVK     .S1    624Dh, A5
  1180B998  28FE5402                  MVK     .S1    0FFFFA9FCh, A4
  1180B99C  68C09F02                  MVKH    .S1    3F800000h, A5
  1180B9A0  E8786902                  MVKH    .S1    0D2F10000h, A4
  1180B9A4  B8131102                  SUBDP   .L1X   B9:B8, A5:A4, A5:A4
  1180B9A8  00A00000                  NOP            6
  1180B9AC  38819404                  DPSP    .L1    A5:A4, A9
  1180B9B0  00600000                  NOP            4
  1180B9B4  A2BE2400                  CMPLTSP .S2X   B5, A9, B0
  1180B9B8  20A11820            [B0]  BNOP    .S1    loc_1180BA00, 5  ; XREF OUT: 0x1180BA00:loc_1180BA00
  1180B9BC  0A1F1300                  EXTU    .S2    B4, 24, 31, B0
  1180B9C0  B8B2A431            [!B0] SUBSP   .L1X   B5, A9, A3
  1180B9C4  28A92432            [!B0] MVK     .S1    4952h, A4
  1180B9C8  E8CE1C32            [!B0] MVKH    .S1    399D0000h, A4
  1180B9CC  00000000                  NOP
  1180B9D0  008E8C31            [!B0] MPYSP   .M1    A4, A3, A3
  1180B9D4  00400000                  NOP            3
  1180B9D8  B8B28C34            [!B0] SUBSP   .L1X   B5, A3, A9
  1180B9DC  A3001424            [B0]  SPDP    .S2    B5, B9:B8
  1180B9E0  287D3F22          ||[B0]  MVK     .S1    7EFAh, A4
  1180B9E4  28BAC922            [B0]  MVK     .S1    0FFFF9374h, A5
  1180B9E8  68355E22            [B0]  MVKH    .S1    0BC6A0000h, A4
  1180B9EC  68AC9F22            [B0]  MVKH    .S1    3F580000h, A5
  1180B9F0  B8131122            [B0]  SUBDP   .L1X   B9:B8, A5:A4, A5:A4
  1180B9F4  00A00000                  NOP            6
  1180B9F8  38819424            [B0]  DPSP    .L1    A5:A4, A9
  1180B9FC  20A11900                  BNOP    .S1    loc_1180BA44, 5  ; XREF OUT: 0x1180BA44:loc_1180BA44
loc_1180BA00:
  ; XREF IN: 0x1180B9B8(Code_Near_Jump)
  1180BA00  3BB22403                  SUBSP   .L2X   B5, A9, B6
  1180BA04  B9B2A401          ||      SUBSP   .L1X   B5, A9, A3
  1180BA08  2921B002          ||      MVK     .S1    6042h, A5
  1180BA0C  2ACD4C04          ||      MVK     .S2    0FFFF999Ah, B8
  1180BA10  A9370902                  MVK     .S1    126Fh, A4
  1180BA14  AACCCC04          ||      MVK     .S2    0FFFF9999h, B9
  1180BA18  E9F29D02                  MVKH    .S1    3BE50000h, A5
  1180BA1C  A2001408          ||      SPDP    .S2    B5, B17:B16
  1180BA20  E8C11D02                  MVKH    .S1    3B830000h, A4
  1180BA24  01AE8C01                  MPYSP   .M1    A5, A3, A3
  1180BA28  EADC9F04          ||      MVKH    .S2    3FB90000h, B9
  1180BA2C  019E1802                  MPYSP   .M1X   A4, B6, A4
  1180BA30  EACC4C04          ||      MVKH    .S2    99990000h, B8
  1180BA34  620A2200                  CMPGTDP .S2    B17:B16, B9:B8, B0
  1180BA38  00000000                  NOP
  1180BA3C  B8B28C34            [!B0] SUBSP   .L1X   B5, A3, A9
  1180BA40  B8B29024            [B0]  SUBSP   .L1X   B5, A4, A9
loc_1180BA44:
  ; XREF IN: 0x1180B9FC(Code_Near_Jump)
  1180BA44  20810800                  BNOP    .S1    loc_1180BA60, 4  ; XREF OUT: 0x1180BA60:loc_1180BA60
  1180BA48  7C168004                  STW     .D2    A9, *B14(58h)  ; XREF OUT: 0x1182D560:dword_1182D560
loc_1180BA4C:
  ; XREF IN: 0x1180B988(Code_Near_Jump)
  1180BA4C  7C150008                  STW     .D2    A16, *B14(54h)  ; XREF OUT: 0x1182D55C:dword_1182D55C
  1180BA50  5AA38002                  MVK     .L2    0, B5
  1180BA54  7E088002                  STW     .D2    B5, *B14(20h)  ; XREF OUT: 0x1182D528:dword_1182D528
  1180BA58  D90FC004                  MV      .L1    A16, A9
  1180BA5C  00000000          ||      NOP
loc_1180BA60:
  ; XREF IN: 0x1180BA44(Code_Near_Jump)
  1180BA60  A1002402                  SPDP    .S1    A9, A5:A4
  1180BA64  AA142E04          ||      MVK     .S2    5C29h, B8
  1180BA68  AA7A9404                  MVK     .S2    28F5h, B9
  1180BA6C  EB476104                  MVKH    .S2    0C28F0000h, B8
  1180BA70  28D7A301          ||      MVK     .S1    47AEh, A3
  1180BA74  6AF29F04                  MVKH    .S2    3FE40000h, B9
  1180BA78  A21A1100                  CMPLTDP .S2X   B9:B8, A5:A4, B0
  1180BA7C  E8909F01                  MVKH    .S1    3F210000h, A3
  1180BA80  D80F8C24            [B0]  MV      .L1    A3, A9
  1180BA84  A12E4130            [!B0] CMPLTSP .S1    A9, A16, A0
  1180BA88  6688              ||[B0]  MVK     .L1    0, A0
  1180BA8A  0AA2                      BNOP    .S1    loc_1180BA90, 5  ; XREF OUT: 0x1180BA90:loc_1180BA90
  1180BA8C  D80FC0C4          ||[A0]  MV      .L1    A16, A9
loc_1180BA90:
  ; XREF IN: 0x1180BA8A(Code_Near_Jump)
  1180BA90  2BDB7904                  MVK     .S2    0FFFFF3B6h, B8
  1180BA94  6E180003          ||      LDW     .D2    *B14(60h), B6  ; XREF OUT: 0x1182D568:dword_1182D568
  1180BA98  6E068002                  LDW     .D2    *B14(18h), B5  ; XREF OUT: 0x1182D520:dword_1182D520
  1180BA9C  208080E0          .fphead n, l, W, BU, br, nosat, 0000100b
  1180BAA0  A8378901                  MVK     .S1    126Fh, A3
  1180BAA4  EABE1F04                  MVKH    .S2    3F7D0000h, B8
  1180BAA8  E8019E01                  MVKH    .S1    3C030000h, A3
  1180BAAC  020E1903                  MPYSP   .M2    B8, B6, B6
  1180BAB0  02BE8C02                  MPYSP   .M2X   B5, A3, B5
  1180BAB4  00400000                  NOP            3
  1180BAB8  1AA29802                  ADDSP   .L2    B5, B6, B5
  1180BABC  00400000                  NOP            3
  1180BAC0  7E188002                  STW     .D2    B5, *B14(60h)  ; XREF OUT: 0x1182D568:dword_1182D568
  1180BAC4  62BE2400                  CMPGTSP .S2X   B5, A9, B0
  1180BAC8  D81F9424            [B0]  MV      .L1X   B5, A9
  1180BACC  0A5F1300                  EXTU    .S2    B4, 26, 31, B0
  1180BAD0  7C178034            [!B0] STW     .D2    A9, *B14(5Ch)  ; XREF OUT: 0x1182D564:dword_1182D564
  1180BAD4  A866E621            [B0]  MVK     .S1    0FFFFCCCDh, A3
  1180BAD8  68269F21            [B0]  MVKH    .S1    3E4C0000h, A3
  1180BADC  7C178021            [B0]  STW     .D2    A3, *B14(5Ch)  ; XREF OUT: 0x1182D564:dword_1182D564
  1180BAE0  7C168021            [B0]  STW     .D2    A3, *B14(58h)  ; XREF OUT: 0x1182D560:dword_1182D560
  1180BAE4  D80F8C24            [B0]  MV      .L1    A3, A9
  1180BAE8  2AF62802                  MVK     .S2    51ECh, B4
  1180BAEC  6AFC1F02                  MVKH    .S2    3FF80000h, B4
  1180BAF0  2885EB01                  MVK     .S1    0FFFFD70Ah, A3
  1180BAF4  003E1102                  MPYSP   .M1X   A9, B4, A4
  1180BAF8  E8519F01                  MVKH    .S1    3EA30000h, A3
  1180BAFC  00200000                  NOP            2
  1180BB00  38629001                  SUBSP   .L1    A3, A4, A3
  1180BB04  00400000                  NOP            3
  1180BB08  7C1A8001                  STW     .D2    A3, *B14(68h)  ; XREF OUT: 0x1182D570:dword_1182D570
  1180BB0C  6E190002                  LDW     .D2    *B14(64h), B4  ; XREF OUT: 0x1182D56C:dword_1182D56C
  1180BB10  5AA38002                  MVK     .L2    0, B5
  1180BB14  8A3D9702                  SET     .S2    B5, 25, 29, B5
  1180BB18  C6F3                      MV      .L1X   B7, A7
  1180BB1A  6E0C                      NOP
  1180BB1C  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  1180BB20  38729001                  SUBSP   .L1X   A3, B4, A3
  1180BB24  00400000                  NOP            3
  1180BB28  007E1403                  MPYSP   .M1X   A3, B5, A6
  1180BB2C  28523804                  MVK     .S1    70A4h, A8
  1180BB30  A7E6                      MVK     .L2    7, B5
  1180BB32  E70D                      SPLOOPD        4
  1180BB34  46B2              ||      MV      .L1X   B4, A5
  1180BB36  EFDA              ||      MVC     .S2    B5, ILC
  1180BB38  E87E2704          ||      MVKH    .S1    4EFD0000h, A8
  1180BB3C  000E00E6          .fphead n, l, W, BU, nobr, nosat, 0110000b
  1180BB40  19CE9402                  ADDSP   .S1    A6, A5, A5
  1180BB44  000E9501          ||      MPYSP   .M1    A8, A5, A3
  1180BB48  00400000                  NOP            3
  1180BB4C  78010C02                  SPTRUNC .L1    A3, A4
  1180BB50  6E2C                      NOP            2
  1180BB52  6E0C                      NOP
  1180BB54  661C                      SPKERNEL        0,0
  1180BB56  C40D              ||      STW     .D1    A4, *A7++(4)
  1180BB58  6E0C                      NOP
  1180BB5A  C7B2                      MV      .L2X   A5, B5
  1180BB5C  000400EE          .fphead n, l, W, BU, nobr, nosat, 1110000b
  1180BB60  00200000                  NOP            2
  1180BB64  7E198002                  STW     .D2    B5, *B14(64h)  ; XREF OUT: 0x1182D56C:dword_1182D56C
  1180BB68  58A38001                  MVK     .L1    0, A3
  1180BB6C  68B0E001                  MVKH    .S1    0C1600000h, A3
  1180BB70  13581210                  CALLP   .S2    sub_11814E20, B3  ; XREF OUT: 0x11814E20:sub_11814E20
  1180BB74  006E2402          ||      MPYSP   .M1    A3, A9, A4
  1180BB78  6E0C0002                  LDW     .D2    *B14(30h), B4  ; XREF OUT: 0x1182D538:dword_1182D538
  1180BB7C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  1180BB80  029E1002                  MPYSP   .M2X   B4, A4, B4
  1180BB84  00400000                  NOP            3
  1180BB88  7E0B0002                  STW     .D2    B4, *B14(2Ch)  ; XREF OUT: 0x1182D534:dword_1182D534
  1180BB8C  5AA38002                  MVK     .L2    0, B5
  1180BB90  8AFD9602                  SET     .S2    B5, 23, 29, B5
  1180BB94  6E0C                      NOP
  1180BB96  C692                      MV      .L1X   B5, A4
  1180BB98  124C1410          ||      CALLP   .S2    sub_11815DE0, B3  ; XREF OUT: 0x11815DE0:sub_11815DE0
  1180BB9C  000800E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  1180BBA0  7C0A0002                  STW     .D2    A4, *B14(28h)  ; XREF OUT: 0x1182D530:dword_1182D530
  1180BBA4  6D1A0002                  LDW     .D2    *B14(68h), A4  ; XREF OUT: 0x1182D570:dword_1182D570
  1180BBA8  9BB7              ||      CALLP   .S2    sub_1180B718, B3  ; XREF OUT: 0x1180B718:sub_1180B718
loc_1180BBAA:
  ; XREF IN: 0x1180B844(Code_Near_Jump), 0x1180B860(Code_Near_Jump)
  1180BBAA  F771                      LDW     .D2    *++B15(8), B3
  1180BBAC  6E6C                      NOP            4
  1180BBAE  EFA1                      BNOP    .S2    B3, 5
