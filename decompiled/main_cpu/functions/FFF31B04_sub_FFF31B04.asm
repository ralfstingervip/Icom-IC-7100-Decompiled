; ============================================================================
; Function: sub_FFF31B04
; Address:  0xFFF31B04 - 0xFFF31B15 (size=17 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF31B15 (sub_FFF31B15) [Code_Near_Call]
; ============================================================================

sub_FFF31B04:
  ; XREF IN: 0xFFF81BDC(Data_Offset)
  FFF31B04  391100            bsr.w   sub_FFF31B15  ; XREF OUT: 0xFFF31B15:sub_FFF31B15
  FFF31B07  6605              mov.l   #0, r5
  FFF31B09  FB421EB20000      mov.l   #byte_B21E, r4  ; XREF OUT: 0x0000B21E:byte_B21E
  FFF31B0F  C345              mov.b   r5, [r4]
  FFF31B11  C74566            mov.b   r5, 66h[r4]
  FFF31B14  02                rts
