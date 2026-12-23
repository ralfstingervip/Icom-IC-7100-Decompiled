; ============================================================================
; Function: sub_FFF23B0D
; Address:  0xFFF23B0D - 0xFFF23B13 (size=6 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF23AAD (sub_FFF23AAD) [Code_Near_Call]
; ============================================================================

sub_FFF23B0D:
  ; XREF IN: 0xFFF7FA64(Data_Offset)
  FFF23B0D  39A0FF            bsr.w   sub_FFF23AAD  ; XREF OUT: 0xFFF23AAD:sub_FFF23AAD
  FFF23B10  6641              mov.l   #4, r1
  FFF23B12  02                rts
