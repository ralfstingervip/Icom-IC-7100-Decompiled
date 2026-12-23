; ============================================================================
; Function: sub_FFF4EE8D
; Address:  0xFFF4EE8D - 0xFFF4EE96 (size=9 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF43BB5 (sub_FFF43BAE) [Code_Near_Call]
;   <- 0xFFF44240 (sub_FFF44226) [Code_Near_Call]
; ============================================================================

sub_FFF4EE8D:
  ; XREF IN: 0xFFF43BB5(Code_Near_Call), 0xFFF44240(Code_Near_Call)
  FFF4EE8D  FB42E7E60000      mov.l   #byte_E6E7, r4  ; XREF OUT: 0x0000E6E7:byte_E6E7
  FFF4EE93  B049              movu.b  1[r4], r1
  FFF4EE95  02                rts
