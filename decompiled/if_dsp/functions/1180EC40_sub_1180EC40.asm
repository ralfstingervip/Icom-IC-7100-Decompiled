; ============================================================================
; Function: sub_1180EC40
; Address:  0x1180EC40 - 0x1180ED60 (size=288 bytes, chunks=1)
; Callers (7):
;   <- 0x1180E9D0 (sub_1180E8B0) [Code_Near_Jump]
;   <- 0x1180EAC8 (sub_1180E8B0) [Code_Near_Jump]
;   <- 0x1180EB28 (sub_1180E8B0) [Code_Near_Jump]
;   <- 0x1180EB52 (sub_1180E8B0) [Code_Near_Jump]
;   <- 0x1180EB60 (sub_1180E8B0) [Code_Near_Jump]
;   <- 0x1180EBE8 (sub_1180E8B0) [Code_Near_Jump]
;   <- 0x1180EC38 (sub_1180E8B0) [Code_Near_Jump]
; Callees (1):
;   -> 0x1180082C (sub_1180082C) [Code_Near_Call]
; ============================================================================

sub_1180EC40:
  1180EC40  2A780102                  MVK     .S2    2F0h, B4
  1180EC44  7A90A803                  ADD     .L2X   B4, A10, B7
loc_1180EC48:
  ; XREF IN: 0x1180EB60(Code_Near_Jump)
  1180EC48  AB521602                  MVK     .S2    2CA5h, B4
  1180EC4C  291CB401          ||      MVK     .S1    6838h, A3
  1180EC50  5AA39000          ||      MVK     .L2    4, B1
  1180EC54  EBA11E02                  MVKH    .S2    3D430000h, B4
  1180EC58  E8C08801          ||      MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816838:unk_11816838
  1180EC5C  292CB408                  MVK     .S1    6858h, A17
  1180EC60  C669              ||      MV      .L1    A3, A19
  1180EC62  465A                      MV      .L1X   B4, A18
  1180EC64  E8C08808          ||      MVKH    .S1    11810000h, A17  ; XREF OUT: 0x11816858:unk_11816858
loc_1180EC68:
  ; XREF IN: 0x1180ECA4(Code_Near_Jump)
  1180EC68  E6021C02                  LDW     .D2    *B7, B4
  1180EC6C  9079E30F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  1180EC70  62618601                  ADDKPC  .S2    loc_1180EC78, B3, 3  ; XREF OUT: 0x1180EC78:loc_1180EC78
  1180EC74  D80F4C02                  MV      .L1    A19, A4
loc_1180EC78:
  ; XREF IN: 0x1180EC70(Code_Near_Jump)
  1180EC78  004E9201                  MPYSP   .M1    A18, A4, A3
  1180EC7C  020020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  1180EC80  00400000                  NOP            3
  1180EC84  7452C401                  STW     .D1    A3, *++A17(8)
  1180EC88  CD1D                      LDW     .D2    *B7++(4), B4
  1180EC8A  8689                      MV      .L1    A19, A4
  1180EC8C  9275E31F          ||      CALLP   .S2    sub_1180082C, B3  ; XREF OUT: 0x1180082C:sub_1180082C
  1180EC90  004E9201                  MPYSP   .M1    A18, A4, A3
  1180EC94  00400000                  NOP            3
  1180EC98  7422C401                  STW     .D1    A3, *A17(4)
  1180EC9C  200080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  1180ECA0  5AE08700                  SUB     .L2    B1, 1, B1
  1180ECA4  21A1F24F            [B1]  BNOP    .S1    loc_1180EC68, 5  ; XREF OUT: 0x1180EC68:loc_1180EC68
  1180ECA8  6C440054          ||[!B1] LDW     .D2    *B14(110h), A8  ; XREF OUT: 0x1182D618:dword_1182D618
loc_1180ECAC:
  ; XREF IN: 0x1180EB52(Code_Near_Jump), 0x1180EC38(Code_Near_Jump)
  1180ECAC  2A900002                  MVK     .S2    120h, B4
loc_1180ECB0:
  ; XREF IN: 0x1180EAC8(Code_Near_Jump), 0x1180EB28(Code_Near_Jump)
  1180ECB0  7A90A803                  ADD     .L2X   B4, A10, B7
loc_1180ECB4:
  ; XREF IN: 0x1180EBE8(Code_Near_Jump)
  1180ECB4  29303408                  MVK     .S1    6860h, A16
  1180ECB8  5AA31802          ||      MVK     .L2    6, B4
  1180ECBC  E8C00808                  MVKH    .S1    11810000h, A16  ; XREF OUT: 0x11816860:unk_11816860
  1180ECC0  670D                      SPLOOPD        3
  1180ECC2  6FDA              ||      MVC     .S2    B4, ILC
  1180ECC4  01000B00                  SPMASK         L2
  1180ECC8  DB1FC004          ||      MV      .L2X   A16, B9
  1180ECCC  6436C003          ||      LDW     .D1    *A16++(4), A7
  1180ECD0  000E9D03                  MPYSP   .M1    A8, A7, A7
  1180ECD4  6E0C                      NOP
  1180ECD6  662E                      SPMASK         8
  1180ECD8  AAF7FF02          ||      MVK     .S2    0FFFFFFEFh, B5
  1180ECDC  010830E4          .fphead p, l, W, BU, nobr, nosat, 0100001b
  1180ECE0  01002300                  SPMASK         S2
  1180ECE4  AAF77F03          ||      MVK     .S2    0FFFFFFEFh, B6
  1180ECE8  01002300                  SPMASK         S2
  1180ECEC  EABF1F03          ||      MVKH    .S2    3F7F0000h, B6
  1180ECF0  662E                      SPMASK         8
  1180ECF2  C793              ||      MV      .L2X   A7, B4
  1180ECF4  B1071C03          ||      ROTL    .M1    A7, 0, A6
  1180ECF8  EABFDF02          ||      MVKH    .S2    0BF7F0000h, B5
  1180ECFC  000300E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  1180ED00  672D                      SPMASK         5
  1180ED02  4693              ||      MV      .L1X   B6, A4
  1180ED04  2952B804          ||      MVK     .S1    70A4h, A9
  1180ED08  628E9800          ||      CMPGTSP .S2    B4, B6, B1
  1180ED0C  D90F9042            [B1]  MV      .L1    A4, A5
  1180ED10  A1069852          ||[!B1] MV      .S1    A6, A5
  1180ED14  A2061842          ||[B1]  MV      .S2    B6, B4
  1180ED18  672D                      SPMASK         5
  1180ED1A  C672              ||      MV      .L1X   B5, A3
  1180ED1C  033020E8          .fphead n, l, W, BU, nobr, nosat, 1000001b
  1180ED20  E97EA704          ||      MVKH    .S1    4EFD0000h, A9
  1180ED24  A28E1400          ||      CMPLTSP .S2    B4, B5, B0
  1180ED28  DB1F1434            [!B0] MV      .L2X   A5, B8
  1180ED2C  D90F8C28          ||[B0]  MV      .L1    A3, A17
  1180ED30  A0069438          ||[!B0] MV      .S1    A5, A17
  1180ED34  DB1F0C24            [B0]  MV      .L2X   A3, B8
  1180ED38  002E4503          ||      MPYSP   .M1    A9, A17, A6
  1180ED3C  F6362404                  STW     .D2    B8, *B9++(4)
  1180ED40  00200000                  NOP            2
  1180ED44  78011803                  SPTRUNC .L1    A6, A6
  1180ED48  6E2C                      NOP            2
  1180ED4A  6E0C                      NOP
  1180ED4C  67DC                      SPKERNEL        7,0
  1180ED4E  E50D              ||      STW     .D2    A6, *B7++(4)
loc_1180ED50:
  ; XREF IN: 0x1180E9D0(Code_Near_Jump)
  1180ED50  77C5                      LDDW    .D2    *++B15(8), A11:A10
  1180ED52  F771                      LDW     .D2    *++B15(8), B3
  1180ED54  6E4C                      NOP            3
  1180ED56  7775                      LDW     .D2    *++B15(8), B10
  1180ED58  62A38C00                  BNOP    .S2    B3, 5
  1180ED5C  400080E7          .fphead n, l, W, BU, nobr, nosat, 0111100b
