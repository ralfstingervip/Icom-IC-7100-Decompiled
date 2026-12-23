; ============================================================================
; Function: sub_FFF01224
; Address:  0xFFF01224 - 0xFFF0124A (size=38 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF01002 (sub_FFF00FC0) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0093C (sub_FFF0093C) [Code_Near_Call]
; ============================================================================

sub_FFF01224:
  ; XREF IN: 0xFFF01002(Code_Near_Call)
  FFF01224  7EA6              push.l  r6
  FFF01226  5B11              movu.b  r1, r1
  FFF01228  7115FF            add     #-1, r1, r5
  FFF0122B  FB627C340100      mov.l   #byte_1347C, r6  ; XREF OUT: 0x0001347C:byte_1347C
  FFF01231  6C25              shll    #2, r5
  FFF01233  4B56              add     r5, r6
  FFF01235  EC64              mov.l   [r6], r4
  FFF01237  A84D              mov.l   4[r4], r5
  FFF01239  E352              mov.l   r2, [r5]
  FFF0123B  754240            mov.l   #40h, r2 ; '@'
  FFF0123E  05FEF6FF          bsr.a   sub_FFF0093C  ; XREF OUT: 0xFFF0093C:sub_FFF0093C
  FFF01242  EC65              mov.l   [r6], r5
  FFF01244  F85600            mov.l   #0, [r5]
  FFF01247  3F6601            rtsd    #4, r6-r6
