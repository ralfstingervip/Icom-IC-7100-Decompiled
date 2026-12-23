; ============================================================================
; Function: sub_FFF3D9C6
; Address:  0xFFF3D9C6 - 0xFFF3D9D0 (size=10 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF210BA (sub_FFF21097) [Code_Near_Call]
;   <- 0xFFF210F2 (sub_FFF210C1) [Code_Near_Call]
;   <- 0xFFF3E684 (sub_FFF3E674) [Code_Near_Call]
;   <- 0xFFF3EBFE (sub_FFF3EBF0) [Code_Near_Call]
;   <- 0xFFF3EEC7 (sub_FFF3EEC4) [Code_Near_Call]
;   <- 0xFFF3EEE8 (sub_FFF3EEE5) [Code_Near_Call]
;   <- 0xFFF3EFDB (sub_FFF3EFC1) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF3E945 (sub_FFF3E945) [Code_Near_Call]
;   -> 0xFFF3D9D0 (sub_FFF3D9D0) [Code_Near_Jump]
; ============================================================================

sub_FFF3D9C6:
  ; XREF IN: 0xFFF210BA(Code_Near_Call), 0xFFF210F2(Code_Near_Call), 0xFFF3E684(Code_Near_Call), 0xFFF3EBFE(Code_Near_Call), 0xFFF3EEC7(Code_Near_Call), 0xFFF3EEE8(Code_Near_Call), 0xFFF3EFDB(Code_Near_Call)
  FFF3D9C6  057F0F00          bsr.a   sub_FFF3E945  ; XREF OUT: 0xFFF3E945:sub_FFF3E945
  FFF3D9CA  6101              cmp     #0, r1
  FFF3D9CC  13                beq.s   loc_FFF3D9CF  ; XREF OUT: 0xFFF3D9CF:loc_FFF3D9CF
  FFF3D9CD  2E03              bra.b   sub_FFF3D9D0  ; XREF OUT: 0xFFF3D9D0:sub_FFF3D9D0
loc_FFF3D9CF:
  ; XREF IN: 0xFFF3D9CC(Code_Near_Jump)
  FFF3D9CF  02                rts
