; ============================================================================
; Function: sub_FFF4D26C
; Address:  0xFFF4D26C - 0xFFF4D283 (size=23 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF4CC9A (sub_FFF4CC86) [Code_Near_Call]
;   <- 0xFFF4CCB6 (sub_FFF4CCA9) [Code_Near_Call]
;   <- 0xFFF4D341 (sub_FFF4D2B3) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF57443 (sub_FFF57443) [Code_Near_Jump]
;   -> 0xFFF5745D (sub_FFF5745D) [Code_Near_Jump]
; ============================================================================

sub_FFF4D26C:
  ; XREF IN: 0xFFF4CC9A(Code_Near_Call), 0xFFF4CCB6(Code_Near_Call), 0xFFF4D341(Code_Near_Call)
  FFF4D26C  5B22              movu.b  r2, r2
  FFF4D26E  6112              cmp     #1, r2
  FFF4D270  16                beq.s   loc_FFF4D276  ; XREF OUT: 0xFFF4D276:loc_FFF4D276
  FFF4D271  6122              cmp     #2, r2
  FFF4D273  11                beq.s   loc_FFF4D27C  ; XREF OUT: 0xFFF4D27C:loc_FFF4D27C
  FFF4D274  2E0E              bra.b   loc_FFF4D282  ; XREF OUT: 0xFFF4D282:loc_FFF4D282
loc_FFF4D276:
  ; XREF IN: 0xFFF4D270(Code_Near_Jump)
  FFF4D276  5F11              movu.w  r1, r1
  FFF4D278  04CBA100          bra.a   sub_FFF57443  ; XREF OUT: 0xFFF57443:sub_FFF57443
loc_FFF4D27C:
  ; XREF IN: 0xFFF4D273(Code_Near_Jump)
  FFF4D27C  5B11              movu.b  r1, r1
  FFF4D27E  04DFA100          bra.a   sub_FFF5745D  ; XREF OUT: 0xFFF5745D:sub_FFF5745D
loc_FFF4D282:
  ; XREF IN: 0xFFF4D274(Code_Near_Jump)
  FFF4D282  02                rts
