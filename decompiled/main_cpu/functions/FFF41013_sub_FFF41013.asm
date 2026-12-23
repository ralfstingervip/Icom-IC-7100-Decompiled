; ============================================================================
; Function: sub_FFF41013
; Address:  0xFFF41013 - 0xFFF4106F (size=92 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF40B78 (sub_FFF40B62) [Code_Near_Call]
; ============================================================================

sub_FFF41013:
  ; XREF IN: 0xFFF40B78(Code_Near_Call)
  FFF41013  FB2236370000      mov.l   #byte_3736, r2  ; XREF OUT: 0x00003736:byte_3736
  FFF41019  DD2F03            mov.w   6[r2], r15
  FFF4101C  CF11              mov.b   r1, r1
  FFF4101E  B82C              movu.w  2[r2], r4
  FFF41020  72138000          add     #80h, r1, r3
  FFF41024  06CC23            mul     [r2].uw, r3
  FFF41027  FF35F4            mul     r15, r4, r5
  FFF4102A  9924              mov.w   8[r2], r4
  FFF4102C  4B53              add     r5, r3
  FFF4102E  06CD2402          mul     4[r2].uw, r4
  FFF41032  6C13              shll    #1, r3
  FFF41034  FF0543            sub     r4, r3, r5
  FFF41037  6B05              shar    #10h, r5
  FFF41039  D72F04            mov.w   r15, 8[r2]
  FFF4103C  90AD              mov.w   r5, 6[r2]
  FFF4103E  751539            mul     #39h, r5 ; '9'
  FFF41041  FDA853            shar    #8, r5, r3
  FFF41044  9AA5              mov.w   14h[r2], r5
  FFF41046  771551D600        mul     #0D651h, r5
  FFF4104B  6B05              shar    #10h, r5
  FFF4104D  4B35              add     r3, r5
  FFF4104F  DF54              mov.w   r5, r4
  FFF41051  7614AF29          mul     #29AFh, r4
  FFF41055  6B04              shar    #10h, r4
  FFF41057  92A5              mov.w   r5, 14h[r2]
  FFF41059  FF0543            sub     r4, r3, r5
  FFF4105C  751564            mul     #64h, r5 ; 'd'
  FFF4105F  6105              cmp     #0, r5
  FFF41061  2907              blt.b   loc_FFF41068  ; XREF OUT: 0xFFF41068:loc_FFF41068
  FFF41063  FD74553C          min     #3Ch, r5 ; '<'
  FFF41067  0D                bra.s   loc_FFF4106C  ; XREF OUT: 0xFFF4106C:loc_FFF4106C
loc_FFF41068:
  ; XREF IN: 0xFFF41061(Code_Near_Jump)
  FFF41068  FD7445C4          max     #-3Ch, r5
loc_FFF4106C:
  ; XREF IN: 0xFFF41067(Code_Near_Jump)
  FFF4106C  CF51              mov.b   r5, r1
  FFF4106E  02                rts
