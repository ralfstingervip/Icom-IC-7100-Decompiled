; ============================================================================
; Function: sub_FFF6C9D8
; Address:  0xFFF6C9D8 - 0xFFF6C9E2 (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF64DCD (sub_FFF64D38) [Code_Near_Call]
; ============================================================================

sub_FFF6C9D8:
  ; XREF IN: 0xFFF64DCD(Code_Near_Call)
  FFF6C9D8  FB42EF1C0100      mov.l   #byte_11CEF, r4  ; XREF OUT: 0x00011CEF:byte_11CEF
  FFF6C9DE  F84401            mov.b   #1, [r4]
  FFF6C9E1  02                rts
