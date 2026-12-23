; ============================================================================
; Function: sub_FFF58904
; Address:  0xFFF58904 - 0xFFF58922 (size=30 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF58986 (sub_FFF58960) [Code_Near_Call]
;   <- 0xFFF58A10 (sub_FFF589CC) [Code_Near_Call]
;   <- 0xFFF58A70 (sub_FFF58A22) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF58636 (sub_FFF58636) [Code_Near_Call]
;   -> 0xFFF58C53 (sub_FFF58C53) [Code_Near_Call]
; ============================================================================

sub_FFF58904:
  ; XREF IN: 0xFFF58986(Code_Near_Call), 0xFFF58A10(Code_Near_Call), 0xFFF58A70(Code_Near_Call)
  FFF58904  6E67              pushm   r6-r7
  FFF58906  EF16              mov.l   r1, r6
  FFF58908  EF21              mov.l   r2, r1
  FFF5890A  392CFD            bsr.w   sub_FFF58636  ; XREF OUT: 0xFFF58636:sub_FFF58636
  FFF5890D  EF17              mov.l   r1, r7
  FFF5890F  05440300          bsr.a   sub_FFF58C53  ; XREF OUT: 0xFFF58C53:sub_FFF58C53
  FFF58913  4717              cmp     r1, r7
  FFF58915  280A              bge.b   loc_FFF5891F  ; XREF OUT: 0xFFF5891F:loc_FFF5891F
  FFF58917  3C6100            mov.b   #0, 1[r6]
  FFF5891A  906F              mov.w   r7, 2[r6]
  FFF5891C  F86402            mov.b   #2, [r6]
loc_FFF5891F:
  ; XREF IN: 0xFFF58915(Code_Near_Jump)
  FFF5891F  3F6702            rtsd    #8, r6-r7
