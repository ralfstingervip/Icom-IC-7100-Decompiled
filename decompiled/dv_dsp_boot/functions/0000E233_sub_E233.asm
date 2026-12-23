; ============================================================================
; Function: sub_E233
; Address:  0x0000E233 - 0x0000E24A (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0x0000F121 (sub_F0FE) [Code_Near_Call]
; Callees (2):
;   -> 0x0000E000 (sub_E000) [Code_Near_Call]
;   -> 0x0000E95D (sub_E95D) [Code_Near_Call]
; ============================================================================

sub_E233:
  ; XREF IN: 0x0000F121(Code_Near_Call)
  0000E233  4EFF              aadd    #-1, SP
  0000E235  08FDC8            call    sub_E000  ; XREF OUT: 0x0000E000:sub_E000
  0000E238  6614              bcc     loc_E246, T0 != #0  ; XREF OUT: 0x0000E246:loc_E246
  0000E23A  6C00E95D          call    sub_E95D  ; XREF OUT: 0x0000E95D:sub_E95D
  0000E23E  ED3108000080      mov     dbl(*(#dword_100)), AC0  ; XREF OUT: 0x00000100:dword_100
  0000E244  9200              call    AC0
loc_E246:
  ; XREF IN: 0x0000E238(Code_Near_Jump)
  0000E246  4E01              aadd    #1, SP
  0000E248  4804              ret
