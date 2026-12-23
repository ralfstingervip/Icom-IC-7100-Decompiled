; ============================================================================
; Function: sub_1180E8B0
; Address:  0x1180E8B0 - 0x1180EC40 (size=912 bytes, chunks=1)
; Callers (1):
;   <- 0x1180F7A4 (sub_1180F498) [Code_Near_Call]
; Callees (10):
;   -> 0x118003C0 (sub_118003C0) [Code_Near_Call]
;   -> 0x11815100 (sub_11815100) [Code_Near_Call]
;   -> 0x1180ED50 (sub_1180EC40) [Code_Near_Jump]
;   -> 0x118004D8 (sub_118004D8) [Code_Near_Call]
;   -> 0x1180082C (sub_1180082C) [Code_Near_Call]
;   -> 0x1180ECB0 (sub_1180EC40) [Code_Near_Jump]
;   -> 0x1180ECAC (sub_1180EC40) [Code_Near_Jump]
;   -> 0x1180EC48 (sub_1180EC40) [Code_Near_Jump]
;   -> 0x1180082C (sub_1180082C) [Code_Near_Jump]
;   -> 0x1180ECB4 (sub_1180EC40) [Code_Near_Jump]
; ============================================================================

sub_1180E8B0:
  ; XREF IN: 0x1180F7A4(Code_Near_Call)
  1180E8B0  7735                      STW     .D2    B10, *B15--(8)
  1180E8B2  F731                      STW     .D2    B3, *B15--(8)
  1180E8B4  C4353C05                  STDW    .D2    A11:A10, *B15--(8)
  1180E8B8  6E600000                  LDW     .D2    *B14(180h), B0  ; XREF OUT: 0x1182D688:dword_1182D688
  1180E8BC  0000E0E2          .fphead n, l, W, BU, nobr, nosat, 0010111b
  1180E8C0  4746                      MV      .L2    B4, B10
  1180E8C2  4646                      MV      .L1    A4, A10
  1180E8C4  6E2C                      NOP            2
  1180E8C6  67EA                [!B0] MVK     .L2    1, B4
  1180E8C8  90060020          ||[B0]  B       .S1    loc_1180E8F4  ; XREF OUT: 0x1180E8F4:loc_1180E8F4
  1180E8CC  7E600032            [!B0] STW     .D2    B4, *B14(180h)  ; XREF OUT: 0x1182D688:dword_1182D688
  1180E8D0  6E610020            [B0]  LDW     .D2    *B14(184h), B0  ; XREF OUT: 0x1182D68C:dword_1182D68C
  1180E8D4  00400000                  NOP            3
  1180E8D8  1060E30F                  B       .S1    sub_118003C0  ; XREF OUT: 0x118003C0:sub_118003C0
  1180E8DC  080060E0          .fphead n, l, W, BU, nobr, nosat, 0000011b
  1180E8E0  28083402                  MVK     .S1    6810h, A4
  1180E8E4  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11816810:unk_11816810
  1180E8E8  62418301                  ADDKPC  .S2    loc_1180E8EC, B3, 2  ; XREF OUT: 0x1180E8EC:loc_1180E8EC
loc_1180E8EC:
  ; XREF IN: 0x1180E8E8(Code_Near_Jump)
  1180E8EC  6E610000                  LDW     .D2    *B14(184h), B0  ; XREF OUT: 0x1182D68C:dword_1182D68C
  1180E8F0  00400000                  NOP            3
loc_1180E8F4:
  ; XREF IN: 0x1180E8C8(Code_Near_Jump)
  1180E8F4  6E0C                      NOP
  1180E8F6  67EA                [!B0] MVK     .L2    1, B4
  1180E8F8  20811A20          ||[B0]  BNOP    .S1    loc_1180E914, 4  ; XREF OUT: 0x1180E914:loc_1180E914
  1180E8FC  000800E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  1180E900  7E610032            [!B0] STW     .D2    B4, *B14(184h)  ; XREF OUT: 0x1182D68C:dword_1182D68C
  1180E904  1058E30F                  B       .S1    sub_118003C0  ; XREF OUT: 0x118003C0:sub_118003C0
  1180E908  281C3402                  MVK     .S1    6838h, A4
  1180E90C  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11816838:unk_11816838
  1180E910  62418501                  ADDKPC  .S2    loc_1180E914, B3, 2  ; XREF OUT: 0x1180E914:loc_1180E914
loc_1180E914:
  ; XREF IN: 0x1180E8F8(Code_Near_Jump), 0x1180E910(Code_Near_Jump)
  1180E914  281EB005                  MVK     .S1    603Ch, A11
  1180E918  E8C08805                  MVKH    .S1    11810000h, A11  ; XREF OUT: 0x1181603C:unk_1181603C
  1180E91C  6402AC01                  LDW     .D1    *A11, A3
  1180E920  1E890102                  LDBU    .D2    *B14(189h), B4  ; XREF OUT: 0x1182D691:byte_1182D691
  1180E924  00400000                  NOP            3
  1180E928  08188E01                  EXTU    .S1    A3, 16, 24, A3
  1180E92C  6E0C                      NOP
  1180E92E  E995                      CMPEQ   .L2X   B4, A3, B0
  1180E930  20A15620            [B0]  BNOP    .S1    loc_1180E9CC, 5  ; XREF OUT: 0x1180E9CC:loc_1180E9CC
  1180E934  3C898101                  STB     .D2    A3, *B14(189h)  ; XREF OUT: 0x1182D691:byte_1182D691
  1180E938  3A190C02                  INTSPU  .L2X   A3, B4
  1180E93C  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  1180E940  5AA38002                  MVK     .L2    0, B5
  1180E944  6A64A102                  MVKH    .S2    42C80000h, B5
  1180E948  00000000                  NOP
  1180E94C  628E1400                  CMPGTSP .S2    B4, B5, B0
  1180E950  20A11530            [!B0] BNOP    .S1    loc_1180E994, 5  ; XREF OUT: 0x1180E994:loc_1180E994
  1180E954  5AA38002                  MVK     .L2    0, B5
  1180E958  6AA4A102                  MVKH    .S2    43480000h, B5
  1180E95C  628E1400                  CMPGTSP .S2    B4, B5, B0
  1180E960  E78A                [B0]  MVK     .L2    0, B5
  1180E962  6F8A              ||[B0]  MVK     .S2    0, B4
  1180E964  7E448022            [B0]  STW     .D2    B5, *B14(110h)  ; XREF OUT: 0x1182D618:dword_1182D618
  1180E968  2A85EB32            [!B0] MVK     .S2    0FFFFD70Ah, B5
  1180E96C  EA119E32            [!B0] MVKH    .S2    3C230000h, B5
  1180E970  02AE1032            [!B0] MPYSP   .M2    B5, B4, B4
  1180E974  58A38031            [!B0] MVK     .L1    0, A3
  1180E978  68C0DF31            [!B0] MVKH    .S1    0BF800000h, A3
  1180E97C  010020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  1180E980  00000000                  NOP
  1180E984  1A920C32            [!B0] ADDSP   .L2X   B4, A3, B4
  1180E988  00400000                  NOP            3
  1180E98C  7E440032            [!B0] STW     .D2    B4, *B14(110h)  ; XREF OUT: 0x1182D618:dword_1182D618
  1180E990  20A10E00                  BNOP    .S1    loc_1180E9B8, 5  ; XREF OUT: 0x1180E9B8:loc_1180E9B8
loc_1180E994:
  ; XREF IN: 0x1180E950(Code_Near_Jump)
  1180E994  2A85EB02                  MVK     .S2    0FFFFD70Ah, B5
  1180E998  EA519E02                  MVKH    .S2    3CA30000h, B5
  1180E99C  02AE1002                  MPYSP   .M2    B5, B4, B4
  1180E9A0  58A38001                  MVK     .L1    0, A3
  1180E9A4  6800E001                  MVKH    .S1    0C0000000h, A3
  1180E9A8  00000000                  NOP
  1180E9AC  1A920C02                  ADDSP   .L2X   B4, A3, B4
  1180E9B0  00400000                  NOP            3
  1180E9B4  7E440002                  STW     .D2    B4, *B14(110h)  ; XREF OUT: 0x1182D618:dword_1182D618
loc_1180E9B8:
  ; XREF IN: 0x1180E990(Code_Near_Jump)
  1180E9B8  10EC0C00                  B       .S1    sub_11815100  ; XREF OUT: 0x11815100:sub_11815100
  1180E9BC  58A30002                  MVK     .L1    0, A4
  1180E9C0  68902002                  MVKH    .S1    41200000h, A4
  1180E9C4  62418201                  ADDKPC  .S2    loc_1180E9C8, B3, 2  ; XREF OUT: 0x1180E9C8:loc_1180E9C8
loc_1180E9C8:
  ; XREF IN: 0x1180E9C4(Code_Near_Jump)
  1180E9C8  7C440002                  STW     .D2    A4, *B14(110h)  ; XREF OUT: 0x1182D618:dword_1182D618
loc_1180E9CC:
  ; XREF IN: 0x1180E930(Code_Near_Jump)
  1180E9CC  D80F2800                  MV      .L1    A10, A0
  1180E9D0  20A1C8D1            [!A0] BNOP    .S1    loc_1180ED50, 5  ; XREF OUT: 0x1180ED50:loc_1180ED50
  1180E9D4  2E880100                  LDB     .D2    *B14(188h), B0  ; XREF OUT: 0x1182D690:byte_1182D690
  1180E9D8  20A13830            [!B0] BNOP    .S1    loc_1180EA30, 5  ; XREF OUT: 0x1180EA30:loc_1180EA30
  1180E9DC  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  1180E9E0  105FE30F                  B       .S1    sub_118004D8  ; XREF OUT: 0x118004D8:sub_118004D8
  1180E9E4  2A223102                  MVK     .S2    6244h, B4
  1180E9E8  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11816244:off_11816244
  1180E9EC  28083402                  MVK     .S1    6810h, A4
  1180E9F0  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11816810:unk_11816810
  1180E9F4  62018601                  ADDKPC  .S2    loc_1180E9F8, B3, 0  ; XREF OUT: 0x1180E9F8:loc_1180E9F8
loc_1180E9F8:
  ; XREF IN: 0x1180E9F4(Code_Near_Jump)
  1180E9F8  2A163102                  MVK     .S2    622Ch, B4
  1180E9FC  291C3402                  MVK     .S1    6838h, A4
  1180EA00  EAC00802          ||      MVKH    .S2    11810000h, B4  ; XREF OUT: 0x1181622C:off_1181622C
  1180EA04  135BE31F                  CALLP   .S2    sub_118004D8, B3  ; XREF OUT: 0x118004D8:sub_118004D8
  1180EA08  E8C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11816838:unk_11816838
  1180EA0C  2706                      MVK     .L2    0, B4
  1180EA0E  2606                      MVK     .L1    0, A4
  1180EA10  3F880102          ||      STB     .D2    B4, *B14(188h)  ; XREF OUT: 0x1182D690:byte_1182D690
  1180EA14  9202              ||      MVK     .S1    0, A5
  1180EA16  2706                      MVK     .L2    0, B4
  1180EA18  2930B401                  MVK     .S1    6860h, A3
  1180EA1C  800000E5          .fphead n, l, W, BU, nobr, nosat, 0101000b
  1180EA20  6FDA              ||      MVC     .S2    B4, ILC
  1180EA22  670C                      SPLOOPD        1
  1180EA24  E8C08801          ||      MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816860:unk_11816860
  1180EA28  44370C02                  STDW    .D1    A5:A4, *A3++(8)
  1180EA2C  00400308                  SPKERNEL        1,0
loc_1180EA30:
  ; XREF IN: 0x1180E9D8(Code_Near_Jump)
  1180EA30  C0FDAD01                  SUBAW   .D1    A11, 0Fh, A3
  1180EA34  64020C02                  LDW     .D1    *A3, A4
  1180EA38  022A                      EXTU    .S1    A4, 9, 31, A0
  1180EA3A  AAE6                [A0]  BNOP    .S1    loc_1180EB54, 5  ; XREF OUT: 0x1180EB54:loc_1180EB54
  1180EA3C  028030E8          .fphead p, l, W, BU, br, nosat, 1000001b
  1180EA40  64220C02                  LDW     .D1    *A3(4), A4
  1180EA44  027A                      EXTU    .S1    A4, 27, 31, A0
  1180EA46  AADE                [A0]  BNOP    .S1    loc_1180EB34, 5  ; XREF OUT: 0x1180EB34:loc_1180EB34
  1180EA48  64828C01                  LDW     .D1    *A3(10h), A3
  1180EA4C  08188D01                  EXTU    .S1    A3, 8, 24, A3
  1180EA50  58AA0D00                  CMPEQ   .L1    13, A3, A0
  1180EA54  2B4201C2            [A0]  MVK     .S2    284h, B4
  1180EA58  208148D0          ||[!A0] BNOP    .S1    loc_1180EAD0, 4  ; XREF OUT: 0x1180EAD0:loc_1180EAD0
  1180EA5C  008050E0          .fphead p, l, W, BU, br, nosat, 0000010b
  1180EA60  7A90A8C3            [A0]  ADD     .L2X   B4, A10, B7
  1180EA64  AB931802                  MVK     .S2    3127h, B4
  1180EA68  291CB401          ||      MVK     .S1    6838h, A3
  1180EA6C  5AA39000          ||      MVK     .L2    4, B1
  1180EA70  6B541F02                  MVKH    .S2    3EA80000h, B4
  1180EA74  E8C08801          ||      MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816838:unk_11816838
  1180EA78  292CB408                  MVK     .S1    6858h, A17
  1180EA7C  D80F8C09          ||      MV      .L1    A3, A19
  1180EA80  E9C08808                  MVKH    .S1    11810000h, A17  ; XREF OUT: 0x11816858:unk_11816858
  1180EA84  D81F1009          ||      MV      .L1X   B4, A18
loc_1180EA88:
  ; XREF IN: 0x1180EAC0(Code_Near_Jump)
  1180EA88  E6021C02                  LDW     .D2    *B7, B4
  1180EA8C  90B5E30F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  1180EA90  62618601                  ADDKPC  .S2    loc_1180EA98, B3, 3  ; XREF OUT: 0x1180EA98:loc_1180EA98
  1180EA94  D80F4C02                  MV      .L1    A19, A4
loc_1180EA98:
  ; XREF IN: 0x1180EA90(Code_Near_Jump)
  1180EA98  004E9201                  MPYSP   .M1    A18, A4, A3
  1180EA9C  00400000                  NOP            3
  1180EAA0  7452C401                  STW     .D1    A3, *++A17(8)
  1180EAA4  CD1D                      LDW     .D2    *B7++(4), B4
  1180EAA6  8689                      MV      .L1    A19, A4
  1180EAA8  92B1E31F          ||      CALLP   .S2    sub_1180082C, B3  ; XREF OUT: 0x1180082C:sub_1180082C
  1180EAAC  004E9201                  MPYSP   .M1    A18, A4, A3
  1180EAB0  00400000                  NOP            3
  1180EAB4  7422C401                  STW     .D1    A3, *A17(4)
  1180EAB8  5AE08700                  SUB     .L2    B1, 1, B1
  1180EABC  080040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  1180EAC0  11F9FF4F            [B1]  B       .S1    loc_1180EA88  ; XREF OUT: 0x1180EA88:loc_1180EA88
  1180EAC4  6C440054          ||[!B1] LDW     .D2    *B14(110h), A8  ; XREF OUT: 0x1182D618:dword_1182D618
  1180EAC8  20817C50            [!B1] BNOP    .S1    loc_1180ECB0, 4  ; XREF OUT: 0x1180ECB0:loc_1180ECB0
  1180EACC  2A900002                  MVK     .S2    120h, B4
loc_1180EAD0:
  ; XREF IN: 0x1180EA58(Code_Near_Jump)
  1180EAD0  AB931802                  MVK     .S2    3127h, B4
  1180EAD4  29400109          ||      MVK     .S1    280h, A18
  1180EAD8  5AA3A000          ||      MVK     .L2    8, B1
  1180EADC  6B541F02                  MVKH    .S2    3EA80000h, B4
  1180EAE0  2930B408          ||      MVK     .S1    6860h, A17
  1180EAE4  7840AA01          ||      ADD     .L1    A18, A10, A3
  1180EAE8  2908B409                  MVK     .S1    6810h, A19
  1180EAEC  64028C01          ||      LDW     .D1    *A3, A3
  1180EAF0  E9C08808                  MVKH    .S1    11810000h, A17  ; XREF OUT: 0x11816860:unk_11816860
  1180EAF4  D81F100A          ||      MV      .L1X   B4, A20
  1180EAF8  E8C08809                  MVKH    .S1    11810000h, A19  ; XREF OUT: 0x11816810:unk_11816810
loc_1180EAFC:
  ; XREF IN: 0x1180EB18(Code_Near_Jump)
  1180EAFC  90A9E30F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  1180EB00  62618201                  ADDKPC  .S2    loc_1180EB08, B3, 3  ; XREF OUT: 0x1180EB08:loc_1180EB08
  1180EB04  8689                      MV      .L1    A19, A4
  1180EB06  C791              ||      MV      .L2X   A3, B4
loc_1180EB08:
  ; XREF IN: 0x1180EB00(Code_Near_Jump)
  1180EB08  008E9201                  MPYSP   .M1    A20, A4, A3
  1180EB0C  00400000                  NOP            3
  1180EB10  7436C401                  STW     .D1    A3, *A17++(4)
  1180EB14  5AE08700                  SUB     .L2    B1, 1, B1
  1180EB18  91FFFF4F            [B1]  B       .S1    loc_1180EAFC  ; XREF OUT: 0x1180EAFC:loc_1180EAFC
  1180EB1C  040040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  1180EB20  7940AA41          ||[B1]  ADD     .L1    A18, A10, A3
  1180EB24  6C440054          ||[!B1] LDW     .D2    *B14(110h), A8  ; XREF OUT: 0x1182D618:dword_1182D618
  1180EB28  21816450            [!B1] BNOP    .S1    loc_1180ECB0, 4  ; XREF OUT: 0x1180ECB0:loc_1180ECB0
  1180EB2C  64028C41          ||[B1]  LDW     .D1    *A3, A3
  1180EB30  2A900002                  MVK     .S2    120h, B4
loc_1180EB34:
  ; XREF IN: 0x1180EA46(Code_Near_Jump)
  1180EB34  5BA30002                  MVK     .L2    0, B4
  1180EB38  6D440004          ||      LDW     .D2    *B14(110h), A8  ; XREF OUT: 0x1182D618:dword_1182D618
  1180EB3C  2830B401          ||      MVK     .S1    6860h, A3
  1180EB40  6FDA                      MVC     .S2    B4, ILC
  1180EB42  670C                      SPLOOPD        1
  1180EB44  2606              ||      MVK     .L1    0, A4
  1180EB46  F61A              ||      MVK     .D1    0, A5
  1180EB48  E8C08801          ||      MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816860:unk_11816860
  1180EB4C  44370C02                  STDW    .D1    A5:A4, *A3++(8)
  1180EB50  661C                      SPKERNEL        0,0
  1180EB52  8BED                      BNOP    .S2    loc_1180ECAC, 5  ; XREF OUT: 0x1180ECAC:loc_1180ECAC
loc_1180EB54:
  ; XREF IN: 0x1180EA3A(Code_Near_Jump)
  1180EB54  64220C02                  LDW     .D1    *A3(4), A4
  1180EB58  6E6C                      NOP            4
  1180EB5A  027A                      EXTU    .S1    A4, 27, 31, A0
  1180EB5C  0E8060EA          .fphead n, l, W, BU, br, nosat, 1010011b
  1180EB60  218174C0            [A0]  BNOP    .S1    loc_1180EC48, 4  ; XREF OUT: 0x1180EC48:loc_1180EC48
  1180EB64  2A7801C2          ||[A0]  MVK     .S2    2F0h, B4
  1180EB68  7A90A8C3            [A0]  ADD     .L2X   B4, A10, B7
  1180EB6C  64828C01                  LDW     .D1    *A3(10h), A3
  1180EB70  08188E01                  EXTU    .S1    A3, 16, 24, A3
  1180EB74  58AA0D00                  CMPEQ   .L1    13, A3, A0
  1180EB78  21814AC0            [A0]  BNOP    .S1    loc_1180EBF4, 4  ; XREF OUT: 0x1180EBF4:loc_1180EBF4
  1180EB7C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  1180EB80  2A8001D2          ||[!A0] MVK     .S2    300h, B4
  1180EB84  785011D9            [!A0] ADD     .L1X   A10, B4, A18
  1180EB88  9195E30F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  1180EB8C  AB931802          ||      MVK     .S2    3127h, B4
  1180EB90  5AA3A000          ||      MVK     .L2    8, B1
  1180EB94  6B541F02                  MVKH    .S2    3EA80000h, B4
  1180EB98  2808B409          ||      MVK     .S1    6810h, A19
  1180EB9C  E8C08809                  MVKH    .S1    11810000h, A19  ; XREF OUT: 0x11816810:unk_11816810
  1180EBA0  2930B408                  MVK     .S1    6860h, A17
  1180EBA4  469A              ||      MV      .L1X   B4, A20
  1180EBA6  0785              ||      MV      .L2    B10, B4
  1180EBA8  F0084C02          ||      MV      .D1    A19, A4
  1180EBAC  E8C08808                  MVKH    .S1    11810000h, A17  ; XREF OUT: 0x11816860:unk_11816860
loc_1180EBB0:
  ; XREF IN: 0x1180EBD4(Code_Near_Jump)
  1180EBB0  62018501                  ADDKPC  .S2    loc_1180EBB4, B3, 0  ; XREF OUT: 0x1180EBB4:loc_1180EBB4
loc_1180EBB4:
  ; XREF IN: 0x1180EBB0(Code_Near_Jump)
  1180EBB4  6436C801                  LDW     .D1    *A18++(4), A3
  1180EBB8  18629001                  ADDSP   .L1    A3, A4, A3
  1180EBBC  0C0050E0          .fphead p, l, W, BU, nobr, nosat, 0000010b
  1180EBC0  00400000                  NOP            3
  1180EBC4  008E8E01                  MPYSP   .M1    A20, A3, A3
  1180EBC8  00400000                  NOP            3
  1180EBCC  7436C401                  STW     .D1    A3, *A17++(4)
  1180EBD0  5AE08700                  SUB     .L2    B1, 1, B1
  1180EBD4  11FEFF4F            [B1]  B       .S1    loc_1180EBB0  ; XREF OUT: 0x1180EBB0:loc_1180EBB0
  1180EBD8  D90F4C42          ||[B1]  MV      .L1    A19, A4
  1180EBDC  6D440054          ||[!B1] LDW     .D2    *B14(110h), A8  ; XREF OUT: 0x1182D618:dword_1182D618
  1180EBE0  DA0F2842          ||[B1]  MV      .L2    B10, B4
  1180EBE4  9089E34F            [B1]  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  1180EBE8  20613550            [!B1] BNOP    .S1    loc_1180ECB4, 3  ; XREF OUT: 0x1180ECB4:loc_1180ECB4
  1180EBEC  2A900002                  MVK     .S2    120h, B4
  1180EBF0  7A90A803                  ADD     .L2X   B4, A10, B7
loc_1180EBF4:
  ; XREF IN: 0x1180EB78(Code_Near_Jump)
  1180EBF4  2930B401                  MVK     .S1    6860h, A3
  1180EBF8  5AA31002          ||      MVK     .L2    4, B4
  1180EBFC  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816860:unk_11816860
  1180EC00  28800102                  MVK     .S1    300h, A4
  1180EC04  670C                      SPLOOPD        1
  1180EC06  6FDA              ||      MVC     .S2    B4, ILC
  1180EC08  79802802          ||      ADD     .L1    A4, A10, A4
  1180EC0C  6C440004          ||      LDW     .D2    *B14(110h), A8  ; XREF OUT: 0x1182D618:dword_1182D618
  1180EC10  E62C                      SPMASK         2
  1180EC12  C7B1              ||      MV      .L2X   A3, B5
  1180EC14  3C0C              ||      LDW     .D1    *A4++(4), A3
  1180EC16  6E2C                      NOP            2
  1180EC18  01002300                  SPMASK         S2
  1180EC1C  0C0340E6          .fphead n, l, W, BU, nobr, nosat, 0110010b
  1180EC20  AA874B03          ||      MVK     .S2    0FFFF970Fh, B6
  1180EC24  01002300                  SPMASK         S2
  1180EC28  6A961F03          ||      MVKH    .S2    3F2C0000h, B6
  1180EC2C  02DE0C02                  MPYSP   .M2X   B6, A3, B4
  1180EC30  6E2C                      NOP            2
  1180EC32  6E0C                      NOP
  1180EC34  679C                      SPKERNEL        3,0
  1180EC36  C51C              ||      STW     .D2    B4, *B5++(4)
  1180EC38  22A14600                  BNOP    .S2    loc_1180ECAC, 5  ; XREF OUT: 0x1180ECAC:loc_1180ECAC
  1180EC3C  000400E6          .fphead n, l, W, BU, nobr, nosat, 0110000b
