; ============================================================================
; Function: sub_FFF6E472
; Address:  0xFFF6E472 - 0xFFF6E47C (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF64B67 (sub_FFF64B25) [Code_Near_Call]
; ============================================================================

sub_FFF6E472:
  ; XREF IN: 0xFFF64B67(Code_Near_Call)
  FFF6E472  FB427F260100      mov.l   #byte_1267F, r4  ; XREF OUT: 0x0001267F:byte_1267F
  FFF6E478  F84400            mov.b   #0, [r4]
  FFF6E47B  02                rts
