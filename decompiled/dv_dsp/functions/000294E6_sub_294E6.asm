; ============================================================================
; Function: sub_294E6
; Address:  0x000294E6 - 0x00029519 (size=51 bytes, chunks=1)
; Callers (2):
;   <- 0x0002ABE7 (sub_2AB5B) [Code_Near_Call]
;   <- 0x0002B367 (sub_2B303) [Code_Near_Call]
; Callees (1):
;   -> 0x00029413 (sub_29413) [Code_Near_Call]
; ============================================================================

sub_294E6:
  ; XREF IN: 0x0002ABE7(Code_Near_Call), 0x0002B367(Code_Near_Call)
  000294E6  5240              mov     T0, hi(AC0)
  000294E8  EC31BE010000      amar    *(#sub_20000), XAR3  ; XREF OUT: 0x00020000:sub_20000
  000294EE  104501            sfts    AC0, #1, AC1
  000294F1  90B0              mov     XAR3, AC0
  000294F3  5166              || psh T2
  000294F5  2410              add     AC1, AC0
  000294F7  3DD6              || mov #0Dh, T2
  000294F9  2656              sub     T1, T2
  000294FB  110500            || sfts AC0, #0
  000294FE  79592700          mpyk    #5927h, AC0
  00029502  7A59FC0A          mov     #59FCh << #16, AC0
  00029506  5D49              || sfts AC0, T2, AC1
  00029508  2410              add     AC1, AC0
  0002950A  4406              mov     hi(AC0), T2
  0002950C  22A5              mov     AR2, T1
  0002950E  2264              mov     T2, T0
  00029510  08FF00            call    sub_29413  ; XREF OUT: 0x00029413:sub_29413
  00029513  2264              mov     T2, T0
  00029515  5062              pop     T2
  00029517  4804              ret
