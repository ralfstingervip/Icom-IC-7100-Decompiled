; ============================================================================
; Function: sub_1180BE6C
; Address:  0x1180BE6C - 0x1180C040 (size=468 bytes, chunks=1)
; Callers (1):
;   <- 0x1180DF2C (sub_1180DAC0) [Code_Near_Call]
; Callees (3):
;   -> 0x118004D8 (sub_118004D8) [Code_Near_Call]
;   -> 0x11802894 (sub_11802894) [Code_Near_Call]
;   -> 0x1180082C (sub_1180082C) [Code_Near_Call]
; ============================================================================

sub_1180BE6C:
  ; XREF IN: 0x1180DF2C(Code_Near_Call)
  1180BE6C  7735                      STW     .D2    B10, *B15--(8)
  1180BE6E  F731                      STW     .D2    B3, *B15--(8)
  1180BE70  7725                      STW     .D2    A10, *B15--(8)
  1180BE72  4746                      MV      .L2    B4, B10
  1180BE74  D80F1005          ||      MV      .L1    A4, A10
  1180BE78  2E260200                  LDB     .D2    *B14(226h), B0  ; XREF OUT: 0x1182D72E:byte_1182D72E
  1180BE7C  040270E3          .fphead p, l, W, BU, nobr, nosat, 0011011b
  1180BE80  20A10E30            [!B0] BNOP    .S1    loc_1180BEB8, 5  ; XREF OUT: 0x1180BEB8:loc_1180BEB8
  1180BE84  10CBE80F                  B       .S1    sub_118004D8  ; XREF OUT: 0x118004D8:sub_118004D8
  1180BE88  28843D02                  MVK     .S1    7B08h, A4
  1180BE8C  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11817B08:unk_11817B08
  1180BE90  2AC43D02                  MVK     .S2    7B88h, B4
  1180BE94  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11817B88:off_11817B88
  1180BE98  62018701                  ADDKPC  .S2    loc_1180BE9C, B3, 0  ; XREF OUT: 0x1180BE9C:loc_1180BE9C
loc_1180BE9C:
  ; XREF IN: 0x1180BE98(Code_Near_Jump)
  1180BE9C  2A023E02                  MVK     .S2    7C04h, B4
  1180BEA0  29983D02                  MVK     .S1    7B30h, A4
  1180BEA4  EAC00802          ||      MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11817C04:off_11817C04
  1180BEA8  933EED1F                  CALLP   .S2    sub_11802894, B3  ; XREF OUT: 0x11802894:sub_11802894
  1180BEAC  E8C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11817B30:unk_11817B30
  1180BEB0  5AA30002                  MVK     .L2    0, B4
  1180BEB4  3E260202                  STB     .D2    B4, *B14(226h)  ; XREF OUT: 0x1182D72E:byte_1182D72E
loc_1180BEB8:
  ; XREF IN: 0x1180BE80(Code_Near_Jump)
  1180BEB8  2808B001                  MVK     .S1    6010h, A3
  1180BEBC  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816010:unk_11816010
  1180BEC0  64028C01                  LDW     .D1    *A3, A3
  1180BEC4  08188E01                  EXTU    .S1    A3, 16, 24, A3
  1180BEC8  58AA0D00                  CMPEQ   .L1    13, A3, A0
  1180BECC  234160C0            [A0]  BNOP    .S2    loc_1180BF80, 2  ; XREF OUT: 0x1180BF80:loc_1180BF80
  1180BED0  2884BDD8          ||[!A0] MVK     .S1    7B08h, A17
  1180BED4  2898BDC8            [A0]  MVK     .S1    7B30h, A17
  1180BED8  E8C088C8            [A0]  MVKH    .S1    11810000h, A17  ; XREF OUT: 0x11817B30:unk_11817B30
  1180BEDC  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  1180BEE0  E8C088D8            [!A0] MVKH    .S1    11810000h, A17
  1180BEE4  290CBE01                  MVK     .S1    7C18h, A3
  1180BEE8  B302              ||      MVK     .S2    32, B5
  1180BEEA  260D              ||      MVK     .L1    8, A2
  1180BEEC  DA1F2804          ||      MV      .L2X   A10, B8
  1180BEF0  E9C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11817C18:unk_11817C18
  1180BEF4  C782              ||      MV      .L2    B5, B4
  1180BEF6  4621              ||      MV      .L1    A2, A1
  1180BEF8  0FF5              ||      MV      .S2X   A10, B7
  1180BEFA  C649                      MV      .L1    A3, A18
  1180BEFC  302C80EC          .fphead n, l, W, BU, nobr, nosat, 1100100b
  1180BF00  E0450D02          ||      SUB     .S1    A10, A3, A4
  1180BF04  F860A80F                  SUB     .L1    A3, A10, A31
  1180BF08  FBB89002                  CMPGT   .L2X   B5, A4, B5
  1180BF0C  F8FA1302          ||      CMPLT   .L1X   A31, B4, A4
  1180BF10  C669                      MV      .L1    A3, A19
  1180BF12  09B6                      AND     .L2X   B5, A4, B0
  1180BF14  20A12430            [!B0] BNOP    .S1    loc_1180BF48, 5  ; XREF OUT: 0x1180BF48:loc_1180BF48
loc_1180BF18:
  ; XREF IN: 0x1180BF34(Code_Near_Jump)
  1180BF18  9025E90F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  1180BF1C  000000E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  1180BF20  E6362002                  LDW     .D2    *B8++(4), B4
  1180BF24  62418301                  ADDKPC  .S2    loc_1180BF2C, B3, 2  ; XREF OUT: 0x1180BF2C:loc_1180BF2C
  1180BF28  D80F4402                  MV      .L1    A17, A4
loc_1180BF2C:
  ; XREF IN: 0x1180BF24(Code_Near_Jump)
  1180BF2C  74364C02                  STW     .D1    A4, *A19++(4)
  1180BF30  58E00B01                  SUB     .L1    A2, 1, A2
  1180BF34  10FFFFAF            [A2]  B       .S1    loc_1180BF18  ; XREF OUT: 0x1180BF18:loc_1180BF18
  1180BF38  21813DB0            [!A2] BNOP    .S1    loc_1180C014, 4  ; XREF OUT: 0x1180C014:loc_1180C014
  1180BF3C  00000000          ||      NOP
  1180BF40  2B0CBE02                  MVK     .S2    7C18h, B5
  1180BF44  2664              ||      MVK     .L1    3, A0
  1180BF46  0785              ||      MV      .L2    B10, B4
loc_1180BF48:
  ; XREF IN: 0x1180BF14(Code_Near_Jump), 0x1180BF64(Code_Near_Jump)
  1180BF48  901DE90F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  1180BF4C  E6361C02                  LDW     .D2    *B7++(4), B4
  1180BF50  62418601                  ADDKPC  .S2    loc_1180BF58, B3, 2  ; XREF OUT: 0x1180BF58:loc_1180BF58
  1180BF54  D80F4402                  MV      .L1    A17, A4
loc_1180BF58:
  ; XREF IN: 0x1180BF50(Code_Near_Jump)
  1180BF58  74364802                  STW     .D1    A4, *A18++(4)
  1180BF5C  040040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  1180BF60  58E08700                  SUB     .L1    A1, 1, A1
  1180BF64  10FDFF8F            [A1]  B       .S1    loc_1180BF48  ; XREF OUT: 0x1180BF48:loc_1180BF48
  1180BF68  20812D90            [!A1] BNOP    .S1    loc_1180C014, 4  ; XREF OUT: 0x1180C014:loc_1180C014
  1180BF6C  2B0CBE02                  MVK     .S2    7C18h, B5
  1180BF70  59A30C00          ||      MVK     .L1    3, A0
  1180BF74  DB0F2802          ||      MV      .L2    B10, B4
  1180BF78  01000000          ||      NOP
  1180BF7C  00000000          ||      NOP
loc_1180BF80:
  ; XREF IN: 0x1180BECC(Code_Near_Jump)
  1180BF80  290CBE09                  MVK     .S1    7C18h, A19
  1180BF84  3302              ||      MVK     .S2    32, B4
  1180BF86  260D              ||      MVK     .L1    8, A2
  1180BF88  DA1F2804          ||      MV      .L2X   A10, B8
  1180BF8C  E9C08809                  MVKH    .S1    11810000h, A19  ; XREF OUT: 0x11817C18:unk_11817C18
  1180BF90  47A2              ||      MV      .L2    B4, B5
  1180BF92  4621              ||      MV      .L1    A2, A1
  1180BF94  A216A803          ||      MV      .S2X   A10, B7
  1180BF98  F840CD01                  SUB     .L1    A10, A19, A3
  1180BF9C  0C0340E2          .fphead n, l, W, BU, nobr, nosat, 0010010b
  1180BFA0  F860AA0F                  SUB     .L1    A19, A10, A31
  1180BFA4  FB980C02                  CMPGT   .L2X   B4, A3, B4
  1180BFA8  F8FA9701          ||      CMPLT   .L1X   A31, B5, A3
  1180BFAC  D80F4C09                  MV      .L1    A19, A18
  1180BFB0  7A9F0C00                  AND     .L2X   B4, A3, B0
  1180BFB4  20A11230            [!B0] BNOP    .S1    loc_1180BFE8, 5  ; XREF OUT: 0x1180BFE8:loc_1180BFE8
loc_1180BFB8:
  ; XREF IN: 0x1180BFD0(Code_Near_Jump)
  1180BFB8  9011E90F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  1180BFBC  E6362002                  LDW     .D2    *B8++(4), B4
  1180BFC0  62418201                  ADDKPC  .S2    loc_1180BFC8, B3, 2  ; XREF OUT: 0x1180BFC8:loc_1180BFC8
  1180BFC4  D80F4402                  MV      .L1    A17, A4
loc_1180BFC8:
  ; XREF IN: 0x1180BFC0(Code_Near_Jump)
  1180BFC8  74364C02                  STW     .D1    A4, *A19++(4)
  1180BFCC  58E00B01                  SUB     .L1    A2, 1, A2
  1180BFD0  10FFFFAF            [A2]  B       .S1    loc_1180BFB8  ; XREF OUT: 0x1180BFB8:loc_1180BFB8
  1180BFD4  218115B0            [!A2] BNOP    .S1    loc_1180C014, 4  ; XREF OUT: 0x1180C014:loc_1180C014
  1180BFD8  01000000          ||      NOP
  1180BFDC  00000000          ||      NOP
  1180BFE0  2B0CBE02                  MVK     .S2    7C18h, B5
  1180BFE4  2664              ||      MVK     .L1    3, A0
  1180BFE6  0785              ||      MV      .L2    B10, B4
loc_1180BFE8:
  ; XREF IN: 0x1180BFB4(Code_Near_Jump), 0x1180C004(Code_Near_Jump)
  1180BFE8  9009E90F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  1180BFEC  E6361C02                  LDW     .D2    *B7++(4), B4
  1180BFF0  62418601                  ADDKPC  .S2    loc_1180BFF8, B3, 2  ; XREF OUT: 0x1180BFF8:loc_1180BFF8
  1180BFF4  D80F4402                  MV      .L1    A17, A4
loc_1180BFF8:
  ; XREF IN: 0x1180BFF0(Code_Near_Jump)
  1180BFF8  74364802                  STW     .D1    A4, *A18++(4)
  1180BFFC  040040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  1180C000  58E08700                  SUB     .L1    A1, 1, A1
  1180C004  21A1FA8F            [A1]  BNOP    .S1    loc_1180BFE8, 5  ; XREF OUT: 0x1180BFE8:loc_1180BFE8
  1180C008  2B0CBE92          ||[!A1] MVK     .S2    7C18h, B5
  1180C00C  59A30C90          ||[!A1] MVK     .L1    3, A0
  1180C010  DA0F2892          ||[!A1] MV      .L2    B10, B4
loc_1180C014:
  ; XREF IN: 0x1180BF38(Code_Near_Jump), 0x1180BF68(Code_Near_Jump), 0x1180BFD4(Code_Near_Jump)
  1180C014  00400010                  DINT
  1180C018  EBC08802                  MVKH    .S2    11810000h, B5  ; XREF OUT: 0x11817C18:unk_11817C18
  1180C01C  00000000          ||      NOP
loc_1180C020:
  ; XREF IN: 0x1180C020(Code_Near_Jump)
  1180C020  211000C0            [A0]  BDEC    .S1    loc_1180C020, A0  ; XREF OUT: 0x1180C020:loc_1180C020
  1180C024  ED3C              ||      LDW     .D2    *B5++(8), B6
  1180C026  6E6C                      NOP            4
  1180C028  F6361003                  STW     .D2    B6, *B4++(4)
  1180C02C  00600010                  RINT
  1180C030  7765                      LDW     .D2    *++B15(8), A10
  1180C032  F771                      LDW     .D2    *++B15(8), B3
  1180C034  6E4C                      NOP            3
  1180C036  7775                      LDW     .D2    *++B15(8), B10
  1180C038  62A38C00                  BNOP    .S2    B3, 5
  1180C03C  000040E6          .fphead n, l, W, BU, nobr, nosat, 0110010b
