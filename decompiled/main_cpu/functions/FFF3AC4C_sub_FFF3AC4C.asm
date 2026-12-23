; ============================================================================
; Function: sub_FFF3AC4C
; Address:  0xFFF3AC4C - 0xFFF3AC5E (size=18 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BD6F (sub_FFF1B9B1) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3AC31 (sub_FFF3AC31) [Code_Near_Jump]
; ============================================================================

sub_FFF3AC4C:
  ; XREF IN: 0xFFF1BD6F(Code_Near_Call)
  FFF3AC4C  6605              mov.l   #0, r5
  FFF3AC4E  FB42AC080000      mov.l   #byte_8AC, r4  ; XREF OUT: 0x000008AC:byte_8AC
  FFF3AC54  C345              mov.b   r5, [r4]
  FFF3AC56  C7454D            mov.b   r5, 4Dh[r4]
  FFF3AC59  C7454E            mov.b   r5, 4Eh[r4]
  FFF3AC5C  2ED5              bra.b   sub_FFF3AC31  ; XREF OUT: 0xFFF3AC31:sub_FFF3AC31
