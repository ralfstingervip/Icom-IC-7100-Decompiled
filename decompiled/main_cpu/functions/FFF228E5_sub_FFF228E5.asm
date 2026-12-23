; ============================================================================
; Function: sub_FFF228E5
; Address:  0xFFF228E5 - 0xFFF228EB (size=6 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF226EA (sub_FFF226EA) [Code_Near_Call]
; ============================================================================

sub_FFF228E5:
  ; XREF IN: 0xFFF228B8(Data_Offset)
  FFF228E5  3905FE            bsr.w   sub_FFF226EA  ; XREF OUT: 0xFFF226EA:sub_FFF226EA
  FFF228E8  6601              mov.l   #0, r1
  FFF228EA  02                rts
