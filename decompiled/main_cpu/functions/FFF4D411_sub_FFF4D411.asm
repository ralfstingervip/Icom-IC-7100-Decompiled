; ============================================================================
; Function: sub_FFF4D411
; Address:  0xFFF4D411 - 0xFFF4D43C (size=43 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF53403 (sub_FFF533BF) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF4FA8F (sub_FFF4FA8F) [Code_Near_Call]
;   -> 0xFFF58E7A (sub_FFF58E7A) [Code_Near_Call]
; ============================================================================

sub_FFF4D411:
  ; XREF IN: 0xFFF53403(Code_Near_Call)
  FFF4D411  7EA6              push.l  r6
  FFF4D413  6040              sub     #4, sp
  FFF4D415  EF16              mov.l   r1, r6
  FFF4D417  5B21              movu.b  r2, r1
  FFF4D419  05762600          bsr.a   sub_FFF4FA8F  ; XREF OUT: 0xFFF4FA8F:sub_FFF4FA8F
  FFF4D41D  E301              mov.l   r1, 4+var_4[sp]
  FFF4D41F  5805              movu.b  4+var_4[sp], r5
  FFF4D421  6125              cmp     #2, r5
  FFF4D423  200E              beq.b   loc_FFF4D431  ; XREF OUT: 0xFFF4D431:loc_FFF4D431
  FFF4D425  EF61              mov.l   r6, r1
  FFF4D427  6683              mov.l   #8, r3
  FFF4D429  754220            mov.l   #20h, r2 ; ' '
  FFF4D42C  7F88              sstr.b
  FFF4D42E  3F6602            rtsd    #8, r6-r6
loc_FFF4D431:
  ; XREF IN: 0xFFF4D423(Code_Near_Jump)
  FFF4D431  B80A              movu.w  4+var_2[sp], r2
  FFF4D433  EF61              mov.l   r6, r1
  FFF4D435  0545BA00          bsr.a   sub_FFF58E7A  ; XREF OUT: 0xFFF58E7A:sub_FFF58E7A
  FFF4D439  3F6602            rtsd    #8, r6-r6
