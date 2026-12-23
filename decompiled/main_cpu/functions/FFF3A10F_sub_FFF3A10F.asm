; ============================================================================
; Function: sub_FFF3A10F
; Address:  0xFFF3A10F - 0xFFF3A11E (size=15 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF39FA6 (sub_FFF39F4C) [Code_Near_Jump]
;   <- 0xFFF3A049 (sub_FFF39FB2) [Code_Near_Call]
;   <- 0xFFF3AA3D (sub_FFF3A9FB) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF3A0B5 (sub_FFF3A0B5) [Code_Near_Call]
;   -> 0xFFF3A919 (sub_FFF3A919) [Code_Near_Jump]
; ============================================================================

sub_FFF3A10F:
  ; XREF IN: 0xFFF39FA6(Code_Near_Jump), 0xFFF3A049(Code_Near_Call), 0xFFF3AA3D(Code_Near_Call)
  FFF3A10F  FB1288080000      mov.l   #byte_888, r1  ; XREF OUT: 0x00000888:byte_888
  FFF3A115  711204            add     #4, r1, r2
  FFF3A118  399DFF            bsr.w   sub_FFF3A0B5  ; XREF OUT: 0xFFF3A0B5:sub_FFF3A0B5
  FFF3A11B  38FE07            bra.w   sub_FFF3A919  ; XREF OUT: 0xFFF3A919:sub_FFF3A919
