; ============================================================================
; Function: sub_FFF38221
; Address:  0xFFF38221 - 0xFFF3822C (size=11 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF381E3 (sub_FFF381E3) [Code_Near_Call]
; ============================================================================

sub_FFF38221:
  ; XREF IN: 0xFFF80318(Data_Offset)
  FFF38221  6601              mov.l   #0, r1
  FFF38223  39C0FF            bsr.w   sub_FFF381E3  ; XREF OUT: 0xFFF381E3:sub_FFF381E3
  FFF38226  6111              cmp     #1, r1
  FFF38228  FCDB10            sceq.l  r1
  FFF3822B  02                rts
