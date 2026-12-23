; ============================================================================
; Function: sub_FFF1EFD2
; Address:  0xFFF1EFD2 - 0xFFF1EFDD (size=11 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF426DA (sub_FFF426DA) [Code_Near_Call]
;   -> 0xFFF4265D (sub_FFF4265D) [Code_Near_Call]
; ============================================================================

sub_FFF1EFD2:
  ; XREF IN: 0xFFF7F90C(Data_Offset)
  FFF1EFD2  05083702          bsr.a   sub_FFF426DA  ; XREF OUT: 0xFFF426DA:sub_FFF426DA
  FFF1EFD6  05873602          bsr.a   sub_FFF4265D  ; XREF OUT: 0xFFF4265D:sub_FFF4265D
  FFF1EFDA  6611              mov.l   #1, r1
  FFF1EFDC  02                rts
