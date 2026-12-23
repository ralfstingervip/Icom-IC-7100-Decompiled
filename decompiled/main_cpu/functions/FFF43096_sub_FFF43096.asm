; ============================================================================
; Function: sub_FFF43096
; Address:  0xFFF43096 - 0xFFF4309C (size=6 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF646A8 (sub_FFF646A8) [Code_Near_Call]
; ============================================================================

sub_FFF43096:
  ; XREF IN: 0xFFF4309A(Code_Near_Jump)
  FFF43096  05121602          bsr.a   sub_FFF646A8  ; XREF OUT: 0xFFF646A8:sub_FFF646A8
  FFF4309A  2EFC              bra.b   sub_FFF43096  ; XREF OUT: 0xFFF43096:sub_FFF43096
