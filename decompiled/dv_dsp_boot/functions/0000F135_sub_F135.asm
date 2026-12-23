; ============================================================================
; Function: sub_F135
; Address:  0x0000F135 - 0x0000F194 (size=95 bytes, chunks=1)
; Callers (1):
;   <- 0x0000F1A8 (sub_F194) [Code_Near_Call]
; Callees (1):
;   -> 0x0000F2DE (sub_F2DE) [Code_Near_Call]
; ============================================================================

sub_F135:
  ; XREF IN: 0x0000F1A8(Code_Near_Call)
  0000F135  4EFF              aadd    #-1, SP
  0000F137  E651001C1F        mov     #0, port(#1C1Fh)
  0000F13C  FB5140001C22      mov     #4000h, port(#1C22h)
  0000F142  A031002CA4        mov     *(#word_5948), AC0  ; XREF OUT: 0x00005948:word_5948
  0000F147  C0511C20          mov     AC0, port(#1C20h)
  0000F14B  E651011C21        mov     #1, port(#1C21h)
  0000F150  E651001C23        mov     #0, port(#1C23h)
  0000F155  E651001C22        mov     #0, port(#1C22h)
  0000F15A  0CC000            rpt     #0C000h
  0000F15D  20                nop
  0000F15E  7A00BB1A          mov     #0BBh << #16, AC1
  0000F162  76FF0000          bfxtr   #0FF00h, AC0, AC0
  0000F166  4010              add     #1, AC0
  0000F168  76FFFC90          bfxtr   #0FFFCh, AC0, AR1
  0000F16C  7E800011          or      #8000h, AC1, AC1
  0000F170  7DFFFF09          and     #0FFFFh, AR1, AC0
  0000F174  6C00F2DE          call    sub_F2DE  ; XREF OUT: 0x0000F2DE:sub_F2DE
  0000F178  EB3108002CA2      mov     AC0, dbl(*(#dword_5944))  ; XREF OUT: 0x00005944:dword_5944
  0000F17E  E651011C1F        mov     #1, port(#1C1Fh)
  0000F183  F5310004000004    or      #4, *(#ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  0000F18A  FB5180001C24      mov     #-8000h, port(#1C24h)
  0000F190  4E01              aadd    #1, SP
  0000F192  4804              ret
