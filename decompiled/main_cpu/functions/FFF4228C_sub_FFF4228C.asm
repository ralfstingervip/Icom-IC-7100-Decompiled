; ============================================================================
; Function: sub_FFF4228C
; Address:  0xFFF4228C - 0xFFF422A2 (size=22 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF423A3 (sub_FFF423A3) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF4228C:
  ; XREF IN: 0xFFF7F91C(Data_Offset)
  FFF4228C  391701            bsr.w   sub_FFF423A3  ; XREF OUT: 0xFFF423A3:sub_FFF423A3
  FFF4228F  6602              mov.l   #0, r2
  FFF42291  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF42297  6614              mov.l   #1, r4
  FFF42299  EF23              mov.l   r2, r3
  FFF4229B  05B5C9FD          bsr.a   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF4229F  6611              mov.l   #1, r1
  FFF422A1  02                rts
