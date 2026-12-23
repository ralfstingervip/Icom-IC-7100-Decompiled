; ============================================================================
; Function: sub_FFF1EF17
; Address:  0xFFF1EF17 - 0xFFF1EF1E (size=7 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF426FB (sub_FFF426FB) [Code_Near_Call]
; ============================================================================

sub_FFF1EF17:
  ; XREF IN: 0xFFF1EEFB(Data_Offset)
  FFF1EF17  05E43702          bsr.a   sub_FFF426FB  ; XREF OUT: 0xFFF426FB:sub_FFF426FB
  FFF1EF1B  6601              mov.l   #0, r1
  FFF1EF1D  02                rts
