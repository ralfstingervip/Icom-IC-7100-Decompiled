; ============================================================================
; Function: sub_E92F
; Address:  0x0000E92F - 0x0000E95D (size=46 bytes, chunks=1)
; Callers (1):
;   <- 0x0000F115 (sub_F0FE) [Code_Near_Call]
; ============================================================================

sub_E92F:
  ; XREF IN: 0x0000F115(Code_Near_Call)
  0000E92F  DC51701C05        btst    #7, port(#1C05h), TC1
  0000E934  6474              bcc     loc_E93E, !TC1  ; XREF OUT: 0x0000E93E:loc_E93E
loc_E936:
  ; XREF IN: 0x0000E93B(Code_Near_Jump)
  0000E936  DC51701C05        btst    #7, port(#1C05h), TC1
  0000E93B  0464F8            bcc     loc_E936, TC1  ; XREF OUT: 0x0000E936:loc_E936
loc_E93E:
  ; XREF IN: 0x0000E934(Code_Near_Jump)
  0000E93E  E651003001        mov     #0, port(#3001h)
  0000E943  E651063000        mov     #6, port(#3000h)
  0000E948  E651083002        mov     #8, port(#3002h)
  0000E94D  E651003003        mov     #0, port(#3003h)
  0000E952  4C04              rpt     #4
  0000E954  20                nop
  0000E955  FB5180003001      mov     #-8000h, port(#3001h)
  0000E95B  4804              ret
