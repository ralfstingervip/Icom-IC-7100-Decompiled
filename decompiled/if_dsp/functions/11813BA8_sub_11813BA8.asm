; ============================================================================
; Function: sub_11813BA8
; Address:  0x11813BA8 - 0x11813CD4 (size=300 bytes, chunks=1)
; Callers (12):
;   <- 0x11813CEE (sub_11813CD4) [Code_Near_Call]
;   <- 0x11813D4C (sub_11813D00) [Code_Near_Call]
;   <- 0x11813E28 (sub_11813DA8) [Code_Near_Call]
;   <- 0x11813E60 (sub_11813DA8) [Code_Near_Call]
;   <- 0x11813F14 (sub_11813EA4) [Code_Near_Call]
;   <- 0x11813F88 (sub_11813EA4) [Code_Near_Call]
;   <- 0x1181404C (sub_11813FCC) [Code_Near_Call]
;   <- 0x11814080 (sub_11813FCC) [Code_Near_Call]
;   <- 0x11814138 (sub_118140C4) [Code_Near_Call]
;   <- 0x1181416A (sub_118140C4) [Code_Near_Call]
;   <- 0x118141C4 (sub_118141B0) [Code_Near_Call]
;   <- 0x118141D0 (sub_118141B0) [Code_Near_Call]
; ============================================================================

sub_11813BA8:
  ; XREF IN: 0x11813CEE(Code_Near_Call), 0x11813D4C(Code_Near_Call), 0x11813E28(Code_Near_Call), 0x11813E60(Code_Near_Call), 0x11813F14(Code_Near_Call), 0x11813F88(Code_Near_Call), 0x1181404C(Code_Near_Call), 0x11814080(Code_Near_Call), ... (+4)
  11813BA8  5A00BF07                  SUB     .L2    B15, 8, B15
  11813BAC  D6823C02                  STH     .D2    B4, *B15(8)
  11813BB0  45AC                      STW     .D2    A8, *-B15(4)
  11813BB2  4712                      MV      .L2X   A4, B0
  11813BB4  20A19630            [!B0] BNOP    .S1    loc_11813CCC, 5  ; XREF OUT: 0x11813CCC:loc_11813CCC
  11813BB8  6E5A0102                  LDW     .D2    *B14(568h), B4  ; XREF OUT: 0x1182DA70:pSPI0_REGS
  11813BBC  000030E2          .fphead p, l, W, BU, nobr, nosat, 0010001b
  11813BC0  5AA30002                  MVK     .L2    0, B4
  11813BC4  D6A23C02                  STH     .D2    B4, *B15(0Ah)
  11813BC8  86823C02                  LDHU    .D2    *B15(8), B4
  11813BCC  86A2BC02                  LDHU    .D2    *B15(0Ah), B5
  11813BD0  6E6C                      NOP            4
  11813BD2  69AE                      CMPGTU  .L2    B5, B4, B0
  11813BD4  20A18620            [B0]  BNOP    .S1    loc_11813CCC, 5  ; XREF OUT: 0x11813CCC:loc_11813CCC
loc_11813BD8:
  ; XREF IN: 0x11813CC8(Code_Near_Jump)
  11813BD8  6E5A0102                  LDW     .D2    *B14(568h), B4  ; XREF OUT: 0x1182DA70:pSPI0_REGS
  11813BDC  000000E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  11813BE0  00600000                  NOP            4
  11813BE4  E6021202                  LDW     .D2    *B4(40h), B4
  11813BE8  0A7F1000                  EXTU    .S2    B4, 3, 31, B0
  11813BEC  20A11230            [!B0] BNOP    .S1    loc_11813C04, 5  ; XREF OUT: 0x11813C04:loc_11813C04
loc_11813BF0:
  ; XREF IN: 0x11813C00(Code_Near_Jump)
  11813BF0  6E5A0102                  LDW     .D2    *B14(568h), B4  ; XREF OUT: 0x1182DA70:pSPI0_REGS
  11813BF4  E6021202                  LDW     .D2    *B4(40h), B4
  11813BF8  0A7F1000                  EXTU    .S2    B4, 3, 31, B0
  11813BFC  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  11813C00  20A1F82F            [B0]  BNOP    .S1    loc_11813BF0, 5  ; XREF OUT: 0x11813BF0:loc_11813BF0
loc_11813C04:
  ; XREF IN: 0x11813BEC(Code_Near_Jump)
  11813C04  86823C02                  LDHU    .D2    *B15(8), B4
  11813C08  86A2BC02                  LDHU    .D2    *B15(0Ah), B5
  11813C0C  6E6C                      NOP            4
  11813C0E  69A6                      CMPEQ   .L2    B5, B4, B0
  11813C10  20A12430            [!B0] BNOP    .S1    loc_11813C48, 5  ; XREF OUT: 0x11813C48:loc_11813C48
  11813C14  86A2BC02                  LDHU    .D2    *B15(0Ah), B5
  11813C18  E6223C03                  LDW     .D2    *B15(4), B6
  11813C1C  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  11813C20  6E690102                  LDW     .D2    *B14(5A4h), B4  ; XREF OUT: 0x1182DAAC:dword_1182DAAC
  11813C24  6E5A810F                  LDW     .D2    *B14(568h), B31  ; XREF OUT: 0x1182DA70:pSPI0_REGS
  11813C28  AAFFFF03                  MVK     .S2    0FFFFFFFFh, B7
  11813C2C  6AFE8703                  MVKH    .S2    0FFC0000h, B7
  11813C30  96AA9802                  LDBU    .D2    *B6[B5], B5
  11813C34  7AEF1002                  AND     .L2    B7, B4, B4
  11813C38  00400000                  NOP            3
  11813C3C  FAAF1002                  OR      .L2    B5, B4, B4
  11813C40  F6E27D02                  STW     .D2    B4, *B31(3Ch)
  11813C44  20A11600                  BNOP    .S1    loc_11813C6C, 5  ; XREF OUT: 0x11813C6C:loc_11813C6C
loc_11813C48:
  ; XREF IN: 0x11813C10(Code_Near_Jump)
  11813C48  86A2BC02                  LDHU    .D2    *B15(0Ah), B5
  11813C4C  E6223C03                  LDW     .D2    *B15(4), B6
  11813C50  6E690102                  LDW     .D2    *B14(5A4h), B4  ; XREF OUT: 0x1182DAAC:dword_1182DAAC
  11813C54  6E5A810F                  LDW     .D2    *B14(568h), B31  ; XREF OUT: 0x1182DA70:pSPI0_REGS
  11813C58  6E2C                      NOP            2
  11813C5A  6DB7                      LDBU    .D2    *B6[B5], B6
  11813C5C  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  11813C60  00600000                  NOP            4
  11813C64  FACF1002                  OR      .L2    B6, B4, B4
  11813C68  F6E27D02                  STW     .D2    B4, *B31(3Ch)
loc_11813C6C:
  ; XREF IN: 0x11813C44(Code_Near_Jump)
  11813C6C  6E5A0102                  LDW     .D2    *B14(568h), B4  ; XREF OUT: 0x1182DA70:pSPI0_REGS
  11813C70  E6021202                  LDW     .D2    *B4(40h), B4
  11813C74  A2E91300                  SHRU    .S2    B4, 1Fh, B0
  11813C78  20A11C30            [!B0] BNOP    .S1    loc_11813C98, 5  ; XREF OUT: 0x11813C98:loc_11813C98
  11813C7C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
loc_11813C80:
  ; XREF IN: 0x11813C94(Code_Near_Jump)
  11813C80  6E5A0102                  LDW     .D2    *B14(568h), B4  ; XREF OUT: 0x1182DA70:pSPI0_REGS
  11813C84  00600000                  NOP            4
  11813C88  E6021202                  LDW     .D2    *B4(40h), B4
  11813C8C  00600000                  NOP            4
  11813C90  A2E91300                  SHRU    .S2    B4, 1Fh, B0
  11813C94  20A10020            [B0]  BNOP    .S1    loc_11813C80, 5  ; XREF OUT: 0x11813C80:loc_11813C80
loc_11813C98:
  ; XREF IN: 0x11813C78(Code_Near_Jump)
  11813C98  6E5A0102                  LDW     .D2    *B14(568h), B4  ; XREF OUT: 0x1182DA70:pSPI0_REGS
  11813C9C  86A2BC02                  LDHU    .D2    *B15(0Ah), B5
  11813CA0  6DBC                      LDW     .D2    *-B15(4), A10
  11813CA2  6E2C                      NOP            2
  11813CA4  E6021202                  LDW     .D2    *B4(40h), B4
  11813CA8  6E6C                      NOP            4
  11813CAA  45B7                      STB     .D2    B4, *B6[B5]
  11813CAC  86A23C02                  LDHU    .D2    *B15(0Ah), B4
  11813CB0  6E6C                      NOP            4
  11813CB2  4126                      ADD     .L2    1, B4, B4
  11813CB4  D6A23C02                  STH     .D2    B4, *B15(0Ah)
  11813CB8  86823C02                  LDHU    .D2    *B15(8), B4
  11813CBC  0000A0E2          .fphead n, l, W, BU, nobr, nosat, 0010101b
  11813CC0  86A2BC02                  LDHU    .D2    *B15(0Ah), B5
  11813CC4  6E6C                      NOP            4
  11813CC6  69AE                      CMPGTU  .L2    B5, B4, B0
  11813CC8  20A18C3F            [!B0] BNOP    .S1    loc_11813BD8, 5  ; XREF OUT: 0x11813BD8:loc_11813BD8
loc_11813CCC:
  ; XREF IN: 0x11813BB4(Code_Near_Jump), 0x11813BD4(Code_Near_Jump)
  11813CCC  5A00BD07                  ADD     .L2    8, B15, B15
  11813CD0  62A38C00                  BNOP    .S2    B3, 5
