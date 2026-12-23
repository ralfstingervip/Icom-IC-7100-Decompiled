; ============================================================================
; Function: sub_FFF6D881
; Address:  0xFFF6D881 - 0xFFF6D88B (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6DCE5 (sub_FFF6DA93) [Code_Near_Call]
; ============================================================================

sub_FFF6D881:
  ; XREF IN: 0xFFF6DCE5(Code_Near_Call)
  FFF6D881  FB42B7200100      mov.l   #byte_120B7, r4  ; XREF OUT: 0x000120B7:byte_120B7
  FFF6D887  F84401            mov.b   #1, [r4]
  FFF6D88A  02                rts
