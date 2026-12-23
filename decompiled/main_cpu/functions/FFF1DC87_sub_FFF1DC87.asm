; ============================================================================
; Function: sub_FFF1DC87
; Address:  0xFFF1DC87 - 0xFFF1DC9A (size=19 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1DE4F (sub_FFF1DE4F) [Code_Near_Call]
; ============================================================================

sub_FFF1DC87:
  ; XREF IN: 0xFFF1DE4F(Code_Near_Call)
  FFF1DC87  6605              mov.l   #0, r5
  FFF1DC89  FB4203AB0000      mov.l   #byte_AB03, r4  ; XREF OUT: 0x0000AB03:byte_AB03
  FFF1DC8F  C345              mov.b   r5, [r4]
  FFF1DC91  FB4204AB0000      mov.l   #byte_AB04, r4  ; XREF OUT: 0x0000AB04:byte_AB04
  FFF1DC97  C345              mov.b   r5, [r4]
  FFF1DC99  02                rts
