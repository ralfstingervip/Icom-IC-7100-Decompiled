; ============================================================================
; Function: sub_FFF226B1
; Address:  0xFFF226B1 - 0xFFF226B7 (size=6 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF226EA (sub_FFF226EA) [Code_Near_Call]
; ============================================================================

sub_FFF226B1:
  ; XREF IN: 0xFFF2269D(Data_Offset)
  FFF226B1  393900            bsr.w   sub_FFF226EA  ; XREF OUT: 0xFFF226EA:sub_FFF226EA
  FFF226B4  6601              mov.l   #0, r1
  FFF226B6  02                rts
