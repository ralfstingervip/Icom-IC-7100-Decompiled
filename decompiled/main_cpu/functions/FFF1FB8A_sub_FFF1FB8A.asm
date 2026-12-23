; ============================================================================
; Function: sub_FFF1FB8A
; Address:  0xFFF1FB8A - 0xFFF1FB99 (size=15 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF2C3FB (sub_FFF2C3FB) [Code_Near_Call]
; ============================================================================

sub_FFF1FB8A:
  ; XREF IN: 0xFFF1FB79(Data_Offset)
  FFF1FB8A  FB52FBAA0000      mov.l   #byte_AAFB, r5  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF1FB90  5851              movu.b  [r5], r1
  FFF1FB92  0569C800          bsr.a   sub_FFF2C3FB  ; XREF OUT: 0xFFF2C3FB:sub_FFF2C3FB
  FFF1FB96  6601              mov.l   #0, r1
  FFF1FB98  02                rts
