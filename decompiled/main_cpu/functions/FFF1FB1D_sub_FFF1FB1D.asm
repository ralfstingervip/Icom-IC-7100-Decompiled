; ============================================================================
; Function: sub_FFF1FB1D
; Address:  0xFFF1FB1D - 0xFFF1FB2C (size=15 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF2C291 (sub_FFF2C291) [Code_Near_Call]
; ============================================================================

sub_FFF1FB1D:
  ; XREF IN: 0xFFF1FB00(Data_Offset)
  FFF1FB1D  FB52FBAA0000      mov.l   #byte_AAFB, r5  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF1FB23  5851              movu.b  [r5], r1
  FFF1FB25  056CC700          bsr.a   sub_FFF2C291  ; XREF OUT: 0xFFF2C291:sub_FFF2C291
  FFF1FB29  6601              mov.l   #0, r1
  FFF1FB2B  02                rts
