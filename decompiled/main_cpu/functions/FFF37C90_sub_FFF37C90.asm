; ============================================================================
; Function: sub_FFF37C90
; Address:  0xFFF37C90 - 0xFFF37CA1 (size=17 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF14226 (sub_FFF14226) [Code_Near_Call]
;   -> 0xFFF36FBC (sub_FFF36FBC) [Code_Near_Jump]
; ============================================================================

sub_FFF37C90:
  ; XREF IN: 0xFFF80018(Data_Offset)
  FFF37C90  0596C5FD          bsr.a   sub_FFF14226  ; XREF OUT: 0xFFF14226:sub_FFF14226
  FFF37C94  FB52AC070000      mov.l   #byte_7AC, r5  ; XREF OUT: 0x000007AC:byte_7AC
  FFF37C9A  EF12              mov.l   r1, r2
  FFF37C9C  5851              movu.b  [r5], r1
  FFF37C9E  381EF3            bra.w   sub_FFF36FBC  ; XREF OUT: 0xFFF36FBC:sub_FFF36FBC
