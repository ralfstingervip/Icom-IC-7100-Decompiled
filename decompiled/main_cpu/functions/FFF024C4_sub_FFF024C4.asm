; ============================================================================
; Function: sub_FFF024C4
; Address:  0xFFF024C4 - 0xFFF024D5 (size=17 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF030D5 (app_reset) [Code_Near_Call]
; ============================================================================

sub_FFF024C4:
  ; XREF IN: 0xFFF030D5(Code_Near_Call)
  FFF024C4  FB1284020000      mov.l   #byte_284, r1  ; XREF OUT: 0x00000284:byte_284
  FFF024CA  FB32F8310100      mov.l   #byte_131F8, r3  ; XREF OUT: 0x000131F8:byte_131F8
  FFF024D0  6602              mov.l   #0, r2
  FFF024D2  7F88              sstr.b
  FFF024D4  02                rts
