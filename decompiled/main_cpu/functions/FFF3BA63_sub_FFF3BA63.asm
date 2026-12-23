; ============================================================================
; Function: sub_FFF3BA63
; Address:  0xFFF3BA63 - 0xFFF3BA6A (size=7 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF316AD (sub_FFF316AD) [Code_Near_Call]
;   -> 0xFFF3B0D7 (sub_FFF3B0D7) [Code_Near_Jump]
; ============================================================================

sub_FFF3BA63:
  ; XREF IN: 0xFFF86748(Data_Offset)
  FFF3BA63  054A5CFF          bsr.a   sub_FFF316AD  ; XREF OUT: 0xFFF316AD:sub_FFF316AD
  FFF3BA67  3870F6            bra.w   sub_FFF3B0D7  ; XREF OUT: 0xFFF3B0D7:sub_FFF3B0D7
