; ============================================================================
; Function: sub_FFF6CC97
; Address:  0xFFF6CC97 - 0xFFF6CCA1 (size=10 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF6FFB0 (sub_FFF6FF7F) [Code_Near_Call]
;   <- 0xFFF70188 (sub_FFF70000) [Code_Near_Call]
; ============================================================================

sub_FFF6CC97:
  ; XREF IN: 0xFFF6FFB0(Code_Near_Call), 0xFFF70188(Code_Near_Call)
  FFF6CC97  FB42B0200100      mov.l   #byte_120B0, r4  ; XREF OUT: 0x000120B0:byte_120B0
  FFF6CC9D  F84600            mov.l   #0, [r4]
  FFF6CCA0  02                rts
