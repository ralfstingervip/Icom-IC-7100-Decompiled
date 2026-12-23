; ============================================================================
; Function: sub_FFF38113
; Address:  0xFFF38113 - 0xFFF3811E (size=11 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF380F5 (sub_FFF380F5) [Code_Near_Call]
; ============================================================================

sub_FFF38113:
  ; XREF IN: 0xFFF802E8(Data_Offset)
  FFF38113  6601              mov.l   #0, r1
  FFF38115  39E0FF            bsr.w   sub_FFF380F5  ; XREF OUT: 0xFFF380F5:sub_FFF380F5
  FFF38118  6111              cmp     #1, r1
  FFF3811A  FCDB10            sceq.l  r1
  FFF3811D  02                rts
