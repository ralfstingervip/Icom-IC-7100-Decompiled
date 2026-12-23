; ============================================================================
; Function: sub_FFF6CCA1
; Address:  0xFFF6CCA1 - 0xFFF6CCAF (size=14 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6FF67 (sub_FFF6FF4C) [Code_Near_Call]
; ============================================================================

sub_FFF6CCA1:
  ; XREF IN: 0xFFF6FF67(Code_Near_Call)
  FFF6CCA1  FB42B0200100      mov.l   #byte_120B0, r4  ; XREF OUT: 0x000120B0:byte_120B0
  FFF6CCA7  C5440103          mov.b   1[r4], 3[r4]
  FFF6CCAB  C44402            mov.b   [r4], 2[r4]
  FFF6CCAE  02                rts
