; ============================================================================
; Function: sub_FFF5666E
; Address:  0xFFF5666E - 0xFFF56685 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3C083 (sub_FFF3BF6F) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4F801 (sub_FFF4F801) [Code_Near_Call]
; ============================================================================

sub_FFF5666E:
  ; XREF IN: 0xFFF3C083(Code_Near_Call)
  FFF5666E  059391FF          bsr.a   sub_FFF4F801  ; XREF OUT: 0xFFF4F801:sub_FFF4F801
  FFF56672  FB42C4420000      mov.l   #byte_42C4, r4  ; XREF OUT: 0x000042C4:byte_42C4
  FFF56678  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF5667E  F9447100          mov.b   #0, 71h[r4]
  FFF56682  F054              bset    #4, [r5].b
  FFF56684  02                rts
