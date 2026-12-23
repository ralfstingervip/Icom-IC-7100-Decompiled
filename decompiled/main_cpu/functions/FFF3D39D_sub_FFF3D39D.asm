; ============================================================================
; Function: sub_FFF3D39D
; Address:  0xFFF3D39D - 0xFFF3D3A3 (size=6 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2115F (sub_FFF210FB) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF3D1FB (sub_FFF3D1FB) [Code_Near_Call]
;   -> 0xFFF3D0F0 (sub_FFF3D0F0) [Code_Near_Jump]
; ============================================================================

sub_FFF3D39D:
  ; XREF IN: 0xFFF2115F(Code_Near_Call)
  FFF3D39D  395EFE            bsr.w   sub_FFF3D1FB  ; XREF OUT: 0xFFF3D1FB:sub_FFF3D1FB
  FFF3D3A0  3850FD            bra.w   sub_FFF3D0F0  ; XREF OUT: 0xFFF3D0F0:sub_FFF3D0F0
