; ============================================================================
; Function: sub_FFF1F998
; Address:  0xFFF1F998 - 0xFFF1F9A7 (size=15 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF2C161 (sub_FFF2C161) [Code_Near_Call]
; ============================================================================

sub_FFF1F998:
  ; XREF IN: 0xFFF1F96D(Data_Offset)
  FFF1F998  FB52FBAA0000      mov.l   #byte_AAFB, r5  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF1F99E  5851              movu.b  [r5], r1
  FFF1F9A0  05C1C700          bsr.a   sub_FFF2C161  ; XREF OUT: 0xFFF2C161:sub_FFF2C161
  FFF1F9A4  6601              mov.l   #0, r1
  FFF1F9A6  02                rts
