; ============================================================================
; Function: sub_FFF3830A
; Address:  0xFFF3830A - 0xFFF38315 (size=11 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF382CC (sub_FFF382CC) [Code_Near_Call]
; ============================================================================

sub_FFF3830A:
  ; XREF IN: 0xFFF80348(Data_Offset)
  FFF3830A  6601              mov.l   #0, r1
  FFF3830C  39C0FF            bsr.w   sub_FFF382CC  ; XREF OUT: 0xFFF382CC:sub_FFF382CC
  FFF3830F  6111              cmp     #1, r1
  FFF38311  FCDB10            sceq.l  r1
  FFF38314  02                rts
