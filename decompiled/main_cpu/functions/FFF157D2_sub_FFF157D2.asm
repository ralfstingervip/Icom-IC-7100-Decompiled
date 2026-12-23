; ============================================================================
; Function: sub_FFF157D2
; Address:  0xFFF157D2 - 0xFFF157F5 (size=35 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF146A1 (sub_FFF1469E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF14587 (sub_FFF14587) [Code_Near_Jump]
; Strings referenced (1):
;   0xFFF9CD45: 'CQCQCQ  '
; ============================================================================

sub_FFF157D2:
  ; XREF IN: 0xFFF146A1(Code_Near_Call)
  FFF157D2  FB1254050000      mov.l   #byte_554, r1  ; XREF OUT: 0x00000554:byte_554
  FFF157D8  FB2245CDF9FF      mov.l   #aCqcqcq_0, r2; "CQCQCQ  "  ; XREF OUT: 0xFFF9CD45:aCqcqcq_0
  FFF157DE  6683              mov.l   #8, r3
  FFF157E0  7F8F              smovf
  FFF157E2  6605              mov.l   #0, r5
  FFF157E4  FB4250050000      mov.l   #byte_550, r4  ; XREF OUT: 0x00000550:byte_550
  FFF157EA  C74595            mov.b   r5, 95h[r4]
  FFF157ED  C74596            mov.b   r5, 96h[r4]
  FFF157F0  6611              mov.l   #1, r1
  FFF157F2  3895ED            bra.w   sub_FFF14587  ; XREF OUT: 0xFFF14587:sub_FFF14587
