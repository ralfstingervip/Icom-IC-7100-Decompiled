; ============================================================================
; Function: sub_FFF0E6DE
; Address:  0xFFF0E6DE - 0xFFF0E6FF (size=33 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0E799 (sub_FFF0E75E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF52B27 (sub_FFF52B27) [Code_Near_Jump]
; ============================================================================

sub_FFF0E6DE:
  ; XREF IN: 0xFFF0E799(Code_Near_Call)
  FFF0E6DE  FB52DC0E0000      mov.l   #byte_EDC, r5  ; XREF OUT: 0x00000EDC:byte_EDC
  FFF0E6E4  C351              mov.b   r1, [r5]
  FFF0E6E6  3C5100            mov.b   #0, 1[r5]
  FFF0E6E9  6605              mov.l   #0, r5
  FFF0E6EB  FB42DC0E0000      mov.l   #byte_EDC, r4  ; XREF OUT: 0x00000EDC:byte_EDC
  FFF0E6F1  6612              mov.l   #1, r2
  FFF0E6F3  6621              mov.l   #2, r1
  FFF0E6F5  A04D              mov.l   r5, 4[r4]
  FFF0E6F7  A0C5              mov.l   r5, 8[r4]
  FFF0E6F9  8345              mov.b   r5, 0Ch[r4]
  FFF0E6FB  042C4404          bra.a   sub_FFF52B27  ; XREF OUT: 0xFFF52B27:sub_FFF52B27
