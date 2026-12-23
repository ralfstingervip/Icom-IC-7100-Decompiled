; ============================================================================
; Function: sub_FFF22D37
; Address:  0xFFF22D37 - 0xFFF22D3E (size=7 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF6B3F3 (sub_FFF6B3F3) [Code_Near_Call]
; ============================================================================

sub_FFF22D37:
  ; XREF IN: 0xFFF22D0E(Data_Offset)
  FFF22D37  05BC8604          bsr.a   sub_FFF6B3F3  ; XREF OUT: 0xFFF6B3F3:sub_FFF6B3F3
  FFF22D3B  6601              mov.l   #0, r1
  FFF22D3D  02                rts
