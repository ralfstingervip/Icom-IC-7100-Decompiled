; ============================================================================
; Function: sub_FFF34613
; Address:  0xFFF34613 - 0xFFF3461A (size=7 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF50ACC (sub_FFF50ACC) [Code_Near_Call]
; ============================================================================

sub_FFF34613:
  ; XREF IN: 0xFFF7FC4C(Data_Offset)
  FFF34613  05B9C401          bsr.a   sub_FFF50ACC  ; XREF OUT: 0xFFF50ACC:sub_FFF50ACC
  FFF34617  6601              mov.l   #0, r1
  FFF34619  02                rts
