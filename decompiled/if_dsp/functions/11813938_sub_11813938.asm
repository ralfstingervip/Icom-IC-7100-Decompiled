; ============================================================================
; Function: sub_11813938
; Address:  0x11813938 - 0x11813968 (size=48 bytes, chunks=1)
; Callers (3):
;   <- 0x1181310C (sub_11812F24) [Code_Near_Call]
;   <- 0x11813114 (sub_11812F24) [Code_Near_Call]
;   <- 0x11813AE0 (sub_11813A88) [Code_Near_Call]
; ============================================================================

sub_11813938:
  ; XREF IN: 0x1181310C(Code_Near_Call), 0x11813114(Code_Near_Call), 0x11813AE0(Code_Near_Call)
  11813938  5A00BF07                  SUB     .L2    B15, 8, B15
  1181393C  000020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  11813940  F4223C02                  STW     .D2    A4, *B15(4)
  11813944  6E560102                  LDW     .D2    *B14(558h), B4  ; XREF OUT: 0x1182DA60:pEDMA3CC_REGS
  11813948  3DAC                      LDW     .D2    *-B15(4), A7
  1181394A  2626                      MVK     .L1    1, A4
  1181394C  00400000                  NOP            3
  11813950  53380802                  ADDK    .S2    4208, B4
  11813954  E06C9001          ||      SHL     .S1    A4, A3, A3
  11813958  F4029001                  STW     .D2    A3, *B4
  1181395C  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  11813960  5A00BD07                  ADD     .L2    8, B15, B15
  11813964  62A38C00                  BNOP    .S2    B3, 5
