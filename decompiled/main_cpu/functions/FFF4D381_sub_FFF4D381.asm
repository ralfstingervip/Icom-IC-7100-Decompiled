; ============================================================================
; Function: sub_FFF4D381
; Address:  0xFFF4D381 - 0xFFF4D399 (size=24 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF3C9BB (sub_FFF3C9A1) [Code_Near_Call]
;   <- 0xFFF5346F (sub_FFF53466) [Code_Near_Jump]
;   <- 0xFFF5356F (sub_FFF53559) [Code_Near_Call]
; ============================================================================

sub_FFF4D381:
  ; XREF IN: 0xFFF3C9BB(Code_Near_Call), 0xFFF5346F(Code_Near_Jump), 0xFFF5356F(Code_Near_Call)
  FFF4D381  FB52303E0000      mov.l   #byte_3E30, r5  ; XREF OUT: 0x00003E30:byte_3E30
  FFF4D387  6611              mov.l   #1, r1
  FFF4D389  F450              btst    #0, [r5].b
  FFF4D38B  210D              bne.b   loc_FFF4D398  ; XREF OUT: 0xFFF4D398:loc_FFF4D398
  FFF4D38D  FB52343E0000      mov.l   #byte_3E34, r5  ; XREF OUT: 0x00003E34:byte_3E34
  FFF4D393  F450              btst    #0, [r5].b
  FFF4D395  1B                bne.s   loc_FFF4D398  ; XREF OUT: 0xFFF4D398:loc_FFF4D398
  FFF4D396  6601              mov.l   #0, r1
loc_FFF4D398:
  ; XREF IN: 0xFFF4D38B(Code_Near_Jump), 0xFFF4D395(Code_Near_Jump)
  FFF4D398  02                rts
