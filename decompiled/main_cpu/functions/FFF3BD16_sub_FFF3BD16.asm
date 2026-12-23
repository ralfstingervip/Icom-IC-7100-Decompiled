; ============================================================================
; Function: sub_FFF3BD16
; Address:  0xFFF3BD16 - 0xFFF3BD1D (size=7 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF3E8B1 (sub_FFF3E8B1) [Code_Near_Call]
;   -> 0xFFF3B0D7 (sub_FFF3B0D7) [Code_Near_Jump]
; ============================================================================

sub_FFF3BD16:
  ; XREF IN: 0xFFF868B0(Data_Offset)
  FFF3BD16  059B2B00          bsr.a   sub_FFF3E8B1  ; XREF OUT: 0xFFF3E8B1:sub_FFF3E8B1
  FFF3BD1A  38BDF3            bra.w   sub_FFF3B0D7  ; XREF OUT: 0xFFF3B0D7:sub_FFF3B0D7
