; ============================================================================
; Function: sub_FFF06BB6
; Address:  0xFFF06BB6 - 0xFFF06BE1 (size=43 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF08AE7 (sub_FFF08AAF) [Code_Near_Call]
;   <- 0xFFF0B1FC (sub_FFF0B1DC) [Code_Near_Call]
;   <- 0xFFF3FC57 (sub_FFF0D4AC) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF06B54 (sub_FFF06B54) [Code_Near_Call]
; ============================================================================

sub_FFF06BB6:
  ; XREF IN: 0xFFF08AE7(Code_Near_Call), 0xFFF0B1FC(Code_Near_Call), 0xFFF3FC57(Code_Near_Call)
  FFF06BB6  6E67              pushm   r6-r7
  FFF06BB8  5B17              movu.b  r1, r7
  FFF06BBA  EF71              mov.l   r7, r1
  FFF06BBC  EF26              mov.l   r2, r6
  FFF06BBE  3996FF            bsr.w   sub_FFF06B54  ; XREF OUT: 0xFFF06B54:sub_FFF06B54
  FFF06BC1  4B61              add     r6, r1
  FFF06BC3  5B11              movu.b  r1, r1
  FFF06BC5  6121              cmp     #2, r1
  FFF06BC7  2B04              ble.b   loc_FFF06BCB  ; XREF OUT: 0xFFF06BCB:loc_FFF06BCB
  FFF06BC9  6031              sub     #3, r1
loc_FFF06BCB:
  ; XREF IN: 0xFFF06BC7(Code_Near_Jump)
  FFF06BCB  EF74              mov.l   r7, r4
  FFF06BCD  5B15              movu.b  r1, r5
  FFF06BCF  6603              mov.l   #0, r3
  FFF06BD1  75146C            mul     #6Ch, r4 ; 'l'
  FFF06BD4  751524            mul     #24h, r5 ; '$'
  FFF06BD7  4B54              add     r5, r4
  FFF06BD9  713120            add     #20h, r3, r1 ; ' '
  FFF06BDC  4B41              add     r4, r1
  FFF06BDE  3F6702            rtsd    #8, r6-r7
