; ============================================================================
; Function: sub_FFF774A0
; Address:  0xFFF774A0 - 0xFFF774B3 (size=19 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF73AE5 (sub_FFF738C0) [Code_Near_Call]
;   <- 0xFFF74FC4 (sub_FFF74EB4) [Code_Near_Call]
;   <- 0xFFF75156 (sub_FFF74EB4) [Code_Near_Call]
;   <- 0xFFF751AF (sub_FFF74EB4) [Code_Near_Call]
;   <- 0xFFF7571D (sub_FFF7563D) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF76F15 (sub_FFF76F15) [Code_Near_Jump]
; ============================================================================

sub_FFF774A0:
  ; XREF IN: 0xFFF73AE5(Code_Near_Call), 0xFFF74FC4(Code_Near_Call), 0xFFF75156(Code_Near_Call), 0xFFF751AF(Code_Near_Call), 0xFFF7571D(Code_Near_Call)
  FFF774A0  B81C              movu.w  2[r1], r4
  FFF774A2  7A94              bclr    #9, r4
  FFF774A4  901C              mov.w   r4, 2[r1]
  FFF774A6  7CE4              btst    #0Eh, r4
  FFF774A8  12                beq.s   loc_FFF774B2  ; XREF OUT: 0xFFF774B2:loc_FFF774B2
  FFF774A9  7AE4              bclr    #0Eh, r4
  FFF774AB  901C              mov.w   r4, 2[r1]
  FFF774AD  6221              add     #2, r1
  FFF774AF  3866FA            bra.w   sub_FFF76F15  ; XREF OUT: 0xFFF76F15:sub_FFF76F15
loc_FFF774B2:
  ; XREF IN: 0xFFF774A8(Code_Near_Jump)
  FFF774B2  02                rts
