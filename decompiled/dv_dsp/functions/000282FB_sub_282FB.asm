; ============================================================================
; Function: sub_282FB
; Address:  0x000282FB - 0x00028311 (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0x000261B5 (sub_2613C) [Code_Near_Call]
; ============================================================================

sub_282FB:
  ; XREF IN: 0x000261B5(Code_Near_Call)
  000282FB  043411            bcc     locret_2830F, T0 <= #0  ; XREF OUT: 0x0002830F:locret_2830F
  000282FE  26A5              sub     AR2, T1
  00028300  7C0001A4          sub     #1, T0, AR2
  00028304  52AC              mov     AR2, CSR
  00028306  B123              mov     *AR1+ << #16, AC1
  00028308  4900              || rpt CSR
  0002830A  8B24              mov     *AR1+ << #16, AC1
  0002830C  11E75C            || mov hi(saturate(AC1 << T1)), *AR0+
locret_2830F:
  ; XREF IN: 0x000282FB(Code_Near_Jump)
  0002830F  4804              ret
