; ============================================================================
; Function: sub_FFF7741B
; Address:  0xFFF7741B - 0xFFF7742C (size=17 bytes, chunks=1)
; Callers (27):
;   <- 0xFFF72573 (sub_FFF7254A) [Code_Near_Call]
;   <- 0xFFF725E1 (sub_FFF725A8) [Code_Near_Call]
;   <- 0xFFF744A1 (sub_FFF7420A) [Code_Near_Call]
;   <- 0xFFF7508F (sub_FFF74EB4) [Code_Near_Call]
;   <- 0xFFF750B2 (sub_FFF74EB4) [Code_Near_Call]
;   <- 0xFFF75141 (sub_FFF74EB4) [Code_Near_Call]
;   <- 0xFFF7514E (sub_FFF74EB4) [Code_Near_Call]
;   <- 0xFFF7543E (sub_FFF7537F) [Code_Near_Call]
;   <- 0xFFF75523 (sub_FFF754AE) [Code_Near_Call]
;   <- 0xFFF75590 (sub_FFF754AE) [Code_Near_Call]
;   <- 0xFFF757CF (sub_FFF7572D) [Code_Near_Call]
;   <- 0xFFF77485 (sub_FFF77479) [Code_Near_Call]
;   <- 0xFFF775B8 (sub_FFF774B3) [Code_Near_Call]
;   <- 0xFFF7761F (sub_FFF774B3) [Code_Near_Call]
;   <- 0xFFF77678 (sub_FFF77630) [Code_Near_Call]
;   <- 0xFFF776C5 (sub_FFF77686) [Code_Near_Call]
;   <- 0xFFF777E1 (sub_FFF77733) [Code_Near_Call]
;   <- 0xFFF781B3 (sub_FFF78142) [Code_Near_Call]
;   <- 0xFFF7827C (sub_FFF781EA) [Code_Near_Call]
;   <- 0xFFF78501 (sub_FFF78395) [Code_Near_Call]
;   <- 0xFFF78C1A (sub_FFF78A9E) [Code_Near_Call]
;   <- 0xFFF78E0D (sub_FFF60D5A) [Code_Near_Call]
;   <- 0xFFF78FD4 (sub_FFF5FEE6) [Code_Near_Call]
;   <- 0xFFF79039 (sub_FFF5FEE6) [Code_Near_Call]
;   <- 0xFFF792DD (sub_FFF61296) [Code_Near_Call]
;   <- 0xFFF79379 (sub_FFF79322) [Code_Near_Call]
;   <- 0xFFF793E7 (sub_FFF79322) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF76F15 (sub_FFF76F15) [Code_Near_Jump]
; ============================================================================

sub_FFF7741B:
  ; XREF IN: 0xFFF72573(Code_Near_Call), 0xFFF725E1(Code_Near_Call), 0xFFF744A1(Code_Near_Call), 0xFFF7508F(Code_Near_Call), 0xFFF750B2(Code_Near_Call), 0xFFF75141(Code_Near_Call), 0xFFF7514E(Code_Near_Call), 0xFFF7543E(Code_Near_Call), ... (+19)
  FFF7741B  B81C              movu.w  2[r1], r4
  FFF7741D  7A04              bclr    #0, r4
  FFF7741F  901C              mov.w   r4, 2[r1]
  FFF77421  7CF4              btst    #0Fh, r4
  FFF77423  10                beq.s   loc_FFF7742B  ; XREF OUT: 0xFFF7742B:loc_FFF7742B
  FFF77424  7AF4              bclr    #0Fh, r4
  FFF77426  901C              mov.w   r4, 2[r1]
  FFF77428  38EDFA            bra.w   sub_FFF76F15  ; XREF OUT: 0xFFF76F15:sub_FFF76F15
loc_FFF7742B:
  ; XREF IN: 0xFFF77423(Code_Near_Jump)
  FFF7742B  02                rts
