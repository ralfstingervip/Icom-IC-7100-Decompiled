; ============================================================================
; Function: sub_F194
; Address:  0x0000F194 - 0x0000F1AF (size=27 bytes, chunks=1)
; Callers (1):
;   <- 0x0000F109 (sub_F0FE) [Code_Near_Call]
; Callees (1):
;   -> 0x0000F135 (sub_F135) [Code_Near_Call]
; ============================================================================

sub_F194:
  ; XREF IN: 0x0000F109(Code_Near_Call)
  0000F194  4EFF              aadd    #-1, SP
  0000F196  EC31BE002CA2      amar    *(#dword_5944), XAR3  ; XREF OUT: 0x00005944:dword_5944
  0000F19C  4C03              rpt     #3
  0000F19E  E66300            mov     #0, *AR3+
  0000F1A1  FB312300002CA4    mov     #2300h, *(#word_5948)  ; XREF OUT: 0x00005948:word_5948
  0000F1A8  08FF8A            call    sub_F135  ; XREF OUT: 0x0000F135:sub_F135
  0000F1AB  4E01              aadd    #1, SP
  0000F1AD  4804              ret
