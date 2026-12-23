; ============================================================================
; Function: sub_FFF55657
; Address:  0xFFF55657 - 0xFFF5566A (size=19 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3B38E (sub_FFF3B383) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF55069 (sub_FFF55069) [Code_Near_Call]
;   -> 0xFFF14587 (sub_FFF14587) [Code_Near_Jump]
; ============================================================================

sub_FFF55657:
  ; XREF IN: 0xFFF3B38E(Code_Near_Call)
  FFF55657  FB421AF20000      mov.l   #byte_F21A, r4  ; XREF OUT: 0x0000F21A:byte_F21A
  FFF5565D  C5440203          mov.b   2[r4], 3[r4]
  FFF55661  3908FA            bsr.w   sub_FFF55069  ; XREF OUT: 0xFFF55069:sub_FFF55069
  FFF55664  6611              mov.l   #1, r1
  FFF55666  0421EFFB          bra.a   sub_FFF14587  ; XREF OUT: 0xFFF14587:sub_FFF14587
