; ============================================================================
; Function: sub_FFF0E754
; Address:  0xFFF0E754 - 0xFFF0E75E (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0EABD (sub_FFF0EA34) [Code_Near_Call]
; ============================================================================

sub_FFF0E754:
  ; XREF IN: 0xFFF0EABD(Code_Near_Call)
  FFF0E754  FB42F68C0000      mov.l   #byte_8CF6, r4  ; XREF OUT: 0x00008CF6:byte_8CF6
  FFF0E75A  C44401            mov.b   [r4], 1[r4]
  FFF0E75D  02                rts
