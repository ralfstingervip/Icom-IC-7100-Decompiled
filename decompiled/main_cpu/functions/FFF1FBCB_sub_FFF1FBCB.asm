; ============================================================================
; Function: sub_FFF1FBCB
; Address:  0xFFF1FBCB - 0xFFF1FBD2 (size=7 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF2C44B (sub_FFF2C44B) [Code_Near_Call]
; ============================================================================

sub_FFF1FBCB:
  ; XREF IN: 0xFFF1FBB4(Data_Offset)
  FFF1FBCB  0580C800          bsr.a   sub_FFF2C44B  ; XREF OUT: 0xFFF2C44B:sub_FFF2C44B
  FFF1FBCF  6601              mov.l   #0, r1
  FFF1FBD1  02                rts
