; ============================================================================
; Function: sub_FFF4459C
; Address:  0xFFF4459C - 0xFFF445A6 (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4EAD2 (sub_FFF4E93D) [Code_Near_Call]
; ============================================================================

sub_FFF4459C:
  ; XREF IN: 0xFFF4EAD2(Code_Near_Call)
  FFF4459C  FB4285DB0000      mov.l   #byte_DB85, r4  ; XREF OUT: 0x0000DB85:byte_DB85
  FFF445A2  F84400            mov.b   #0, [r4]
  FFF445A5  02                rts
