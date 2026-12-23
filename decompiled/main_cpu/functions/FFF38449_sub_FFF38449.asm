; ============================================================================
; Function: sub_FFF38449
; Address:  0xFFF38449 - 0xFFF38450 (size=7 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF4CC5A (sub_FFF4CC5A) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Jump]
; ============================================================================

sub_FFF38449:
  ; XREF IN: 0xFFF3845F(Data_Offset)
  FFF38449  05114801          bsr.a   sub_FFF4CC5A  ; XREF OUT: 0xFFF4CC5A:sub_FFF4CC5A
  FFF3844D  3891EF            bra.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
