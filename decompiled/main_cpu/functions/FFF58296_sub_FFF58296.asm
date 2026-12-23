; ============================================================================
; Function: sub_FFF58296
; Address:  0xFFF58296 - 0xFFF582A0 (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1CEFB (sub_FFF1CD23) [Code_Near_Call]
; ============================================================================

sub_FFF58296:
  ; XREF IN: 0xFFF1CEFB(Code_Near_Call)
  FFF58296  FB4211F70000      mov.l   #byte_F711, r4  ; XREF OUT: 0x0000F711:byte_F711
  FFF5829C  F84401            mov.b   #1, [r4]
  FFF5829F  02                rts
