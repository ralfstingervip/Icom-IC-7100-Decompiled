; ============================================================================
; Function: sub_FFF5DCFF
; Address:  0xFFF5DCFF - 0xFFF5DD10 (size=17 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF633AE (sub_FFF63319) [Code_Near_Call]
;   <- 0xFFF6353A (sub_FFF634B1) [Code_Near_Call]
; ============================================================================

sub_FFF5DCFF:
  ; XREF IN: 0xFFF633AE(Code_Near_Call), 0xFFF6353A(Code_Near_Call)
  FFF5DCFF  FB52BC140000      mov.l   #byte_14BC, r5  ; XREF OUT: 0x000014BC:byte_14BC
  FFF5DD05  E351              mov.l   r1, [r5]
  FFF5DD07  FB52C0140000      mov.l   #byte_14C0, r5  ; XREF OUT: 0x000014C0:byte_14C0
  FFF5DD0D  E352              mov.l   r2, [r5]
  FFF5DD0F  02                rts
