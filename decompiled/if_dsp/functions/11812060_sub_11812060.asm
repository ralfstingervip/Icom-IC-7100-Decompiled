; ============================================================================
; Function: sub_11812060
; Address:  0x11812060 - 0x118120AC (size=76 bytes, chunks=1)
; Callers (1):
;   <- 0x11811FB4 (dsp_init) [Code_Near_Call]
; ============================================================================

sub_11812060:
  ; XREF IN: 0x11811FB4(Code_Near_Call)
  11812060  6E510102                  LDW     .D2    *B14(544h), B4  ; XREF OUT: 0x1182DA4C:pDSP_INTC_REGS
  11812064  2A828202                  MVK     .S2    504h, B5
  11812068  6A839E02                  MVKH    .S2    3D060000h, B5
  1181206C  00200000                  NOP            2
  11812070  52820002                  ADDK    .S2    260, B4
  11812074  F6029002                  STW     .D2    B5, *B4
  11812078  2A006E02                  MVK     .S2    0FFFFDC00h, B4
  1181207C  6AC10802                  MVKH    .S2    11820000h, B4  ; XREF OUT: 0x1182DC00:vec_RESET
  11812080  A2039002                  MVC     .S2    B4, ISTP
  11812084  6E0C                      NOP
  11812086  2706                      MVK     .L2    0, B4
  11812088  8A8F1002                  SET     .S2    B4, 4, 15, B4
  1181208C  A2039001                  MVC     .S2    B4, ICR
  11812090  00000000                  NOP
  11812094  E2031002                  MVC     .S2    IER, B4
  11812098  9245                      MVK     .S1    130, A3
  1181209A  6E0C                      NOP
  1181209C  000040E8          .fphead n, l, W, BU, nobr, nosat, 1000010b
  118120A0  FA9F0C02                  OR      .L2X   B4, A3, B4
  118120A4  A2031002                  MVC     .S2    B4, IER
  118120A8  6E0C                      NOP
  118120AA  EFA1                      BNOP    .S2    B3, 5
