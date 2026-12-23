; ============================================================================
; Function: sub_ED68
; Address:  0x0000ED68 - 0x0000ED75 (size=13 bytes, chunks=1)
; Callers (1):
;   <- 0x0000F125 (sub_F0FE) [Code_Near_Call]
; Callees (2):
;   -> 0x0000E9FA (sub_E9FA) [Code_Near_Call]
;   -> 0x0000EEA7 (sub_EEA7) [Code_Near_Call]
; ============================================================================

sub_ED68:
  ; XREF IN: 0x0000F125(Code_Near_Call)
  0000ED68  4EFF              aadd    #-1, SP
  0000ED6A  08FC8D            call    sub_E9FA  ; XREF OUT: 0x0000E9FA:sub_E9FA
  0000ED6D  6C00EEA7          call    sub_EEA7  ; XREF OUT: 0x0000EEA7:sub_EEA7
  0000ED71  4E01              aadd    #1, SP
  0000ED73  4804              ret
