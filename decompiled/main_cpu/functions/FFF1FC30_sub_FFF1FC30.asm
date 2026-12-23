; ============================================================================
; Function: sub_FFF1FC30
; Address:  0xFFF1FC30 - 0xFFF1FC3F (size=15 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF2C813 (sub_FFF2C813) [Code_Near_Call]
; ============================================================================

sub_FFF1FC30:
  ; XREF IN: 0xFFF1FC1F(Data_Offset)
  FFF1FC30  FB52FBAA0000      mov.l   #byte_AAFB, r5  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF1FC36  5851              movu.b  [r5], r1
  FFF1FC38  05DBCB00          bsr.a   sub_FFF2C813  ; XREF OUT: 0xFFF2C813:sub_FFF2C813
  FFF1FC3C  6601              mov.l   #0, r1
  FFF1FC3E  02                rts
