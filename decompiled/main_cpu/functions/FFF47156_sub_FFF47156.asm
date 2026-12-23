; ============================================================================
; Function: sub_FFF47156
; Address:  0xFFF47156 - 0xFFF4715F (size=9 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3CD5A (sub_FFF3CD5A) [Code_Near_Jump]
;   <- 0xFFF4E57B (sub_FFF4E555) [Code_Near_Call]
; ============================================================================

sub_FFF47156:
  ; XREF IN: 0xFFF3CD5A(Code_Near_Jump), 0xFFF4E57B(Code_Near_Call)
  FFF47156  FB52A3E10000      mov.l   #byte_E1A3, r5  ; XREF OUT: 0x0000E1A3:byte_E1A3
  FFF4715C  F057              bset    #7, [r5].b
  FFF4715E  02                rts
