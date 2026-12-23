; ============================================================================
; Function: sub_FFF13AA0
; Address:  0xFFF13AA0 - 0xFFF13AB3 (size=19 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1B824 (sub_FFF1B771) [Code_Near_Call]
; ============================================================================

sub_FFF13AA0:
  ; XREF IN: 0xFFF1B824(Code_Near_Call)
  FFF13AA0  FB42948D0000      mov.l   #byte_8D94, r4  ; XREF OUT: 0x00008D94:byte_8D94
  FFF13AA6  F844FF            mov.b   #-1, [r4]
  FFF13AA9  FB42938D0000      mov.l   #byte_8D93, r4  ; XREF OUT: 0x00008D93:byte_8D93
  FFF13AAF  F84401            mov.b   #1, [r4]
  FFF13AB2  02                rts
