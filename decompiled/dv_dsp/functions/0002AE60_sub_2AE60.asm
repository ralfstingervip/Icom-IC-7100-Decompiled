; ============================================================================
; Function: sub_2AE60
; Address:  0x0002AE60 - 0x0002AEBF (size=95 bytes, chunks=1)
; Callers (2):
;   <- 0x00026D4F (sub_26CEB) [Code_Near_Call]
;   <- 0x0002AEE8 (sub_2AEBF) [Code_Near_Call]
; Callees (2):
;   -> 0x0002410F (sub_2410F) [Code_Near_Call]
;   -> 0x00028756 (sub_28756) [Code_Near_Call]
; ============================================================================

sub_2AE60:
  ; XREF IN: 0x00026D4F(Code_Near_Call), 0x0002AEE8(Code_Near_Call)
  0002AE60  3876              psh     T3, T2
  0002AE62  50D5              pshboth XAR5
  0002AE64  50F5              pshboth XAR7
  0002AE66  2256              mov     T1, T2
  0002AE68  EC01DE            amar    *AR0, XAR5
  0002AE6B  3DF5              || mov #0Fh, T1
  0002AE6D  4EFD              aadd    #-3, SP
  0002AE6F  EC21FE            amar    *AR1, XAR7
  0002AE72  3D58              || mov #5, AR0
  0002AE74  6C02410F          call    sub_2410F  ; XREF OUT: 0x0002410F:sub_2410F
  0002AE78  20                nop
  0002AE79  2247              mov     T0, T3
  0002AE7B  2270              mov     T3, AC0
  0002AE7D  D6A100            add     *AR5, AC0
  0002AE80  3C1B              mov     #1, AR3
  0002AE82  110510            || sfts AC0, #16
  0002AE85  EC048E            amar    ST0_55, XAR0  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002AE88  110500            || sfts AC0, #0
  0002AE8B  3C5A              mov     #5, AR2
  0002AE8D  110500            || sfts AC0, #0
  0002AE90  EC31CE00B7D8      amar    *(#word_16FB0), XAR4  ; XREF OUT: 0x00016FB0:word_16FB0
  0002AE96  E80401            mov     rnd(hi(AC0)), ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002AE99  2365              || mov T2, T1
  0002AE9B  EC319E00C3E2      amar    *(#word_187C4), XAR1  ; XREF OUT: 0x000187C4:word_187C4
  0002AEA1  EB00F5            mov     XAR7, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  0002AEA4  3D14              || mov #1, T0
  0002AEA6  6C028756          call    sub_28756  ; XREF OUT: 0x00028756:sub_28756
  0002AEAA  B004              mov     ST0_55 << #16, AC0  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002AEAC  5371              || mov T3, hi(AC1)
  0002AEAE  100500            sfts    AC0, #0
  0002AEB1  2610              sub     AC1, AC0
  0002AEB3  BCA1              mov     hi(AC0), *AR5
  0002AEB5  4E03              aadd    #3, SP
  0002AEB7  50F4              popboth XAR7
  0002AEB9  50D4              popboth XAR5
  0002AEBB  3A76              pop     T3, T2
  0002AEBD  4804              ret
