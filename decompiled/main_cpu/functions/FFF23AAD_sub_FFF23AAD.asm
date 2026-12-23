; ============================================================================
; Function: sub_FFF23AAD
; Address:  0xFFF23AAD - 0xFFF23AB4 (size=7 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF23B0D (sub_FFF23B0D) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF111E5 (sub_FFF111E5) [Code_Near_Call]
; ============================================================================

sub_FFF23AAD:
  ; XREF IN: 0xFFF23B0D(Code_Near_Call), 0xFFF7FA44(Data_Offset)
  FFF23AAD  0538D7FE          bsr.a   sub_FFF111E5  ; XREF OUT: 0xFFF111E5:sub_FFF111E5
  FFF23AB1  6641              mov.l   #4, r1
  FFF23AB3  02                rts
