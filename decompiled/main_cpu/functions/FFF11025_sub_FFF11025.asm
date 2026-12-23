; ============================================================================
; Function: sub_FFF11025
; Address:  0xFFF11025 - 0xFFF11030 (size=11 bytes, chunks=1)
; Callers (9):
;   <- 0xFFF0D3D8 (sub_FFF0D3B1) [Code_Near_Call]
;   <- 0xFFF22012 (sub_FFF21FFB) [Code_Near_Call]
;   <- 0xFFF349E7 (sub_FFF349DA) [Code_Near_Call]
;   <- 0xFFF68F68 (sub_FFF68F3A) [Code_Near_Call]
;   <- 0xFFF68FAD (sub_FFF68F7F) [Code_Near_Call]
;   <- 0xFFF68FE4 (sub_FFF68FB6) [Code_Near_Call]
;   <- 0xFFF6A942 (sub_FFF6A929) [Code_Near_Call]
;   <- 0xFFF6A99F (sub_FFF6A985) [Code_Near_Call]
;   <- 0xFFF6A9D8 (sub_FFF6A9A6) [Code_Near_Call]
; ============================================================================

sub_FFF11025:
  ; XREF IN: 0xFFF0D3D8(Code_Near_Call), 0xFFF22012(Code_Near_Call), 0xFFF349E7(Code_Near_Call), 0xFFF68F68(Code_Near_Call), 0xFFF68FAD(Code_Near_Call), 0xFFF68FE4(Code_Near_Call), 0xFFF6A942(Code_Near_Call), 0xFFF6A99F(Code_Near_Call), ... (+1)
  FFF11025  FB5210040000      mov.l   #byte_410, r5  ; XREF OUT: 0x00000410:byte_410
  FFF1102B  8451              mov.b   r1, 10h[r5]
  FFF1102D  A15A              mov.l   r2, 14h[r5]
  FFF1102F  02                rts
