; ============================================================================
; Function: sub_16B6E
; Address:  0x00016B6E - 0x00016BD0 (size=98 bytes, chunks=1)
; Callers (3):
;   <- 0x0001693E (sub_16932) [Code_Near_Call]
;   <- 0x00016BD7 (sub_16BD0) [Code_Near_Call]
;   <- 0x00016C0F (sub_16BF5) [Code_Near_Call]
; Callees (1):
;   -> 0x00019A50 (sub_19A50) [Code_Near_Call]
; ============================================================================

sub_16B6E:
  ; XREF IN: 0x0001693E(Code_Near_Call), 0x00016BD7(Code_Near_Call), 0x00016C0F(Code_Near_Call)
  00016B6E  4EFF              aadd    #-1, SP
  00016B70  E651001C1F        mov     #0, port(#1C1Fh)
  00016B75  4C04              rpt     #4
  00016B77  20                nop
  00016B78  FB5140001C22      mov     #4000h, port(#1C22h)
  00016B7E  A031004A3E        mov     *(#word_947C), AC0  ; XREF OUT: 0x0000947C:word_947C
  00016B83  C0511C20          mov     AC0, port(#1C20h)
  00016B87  E651011C21        mov     #1, port(#1C21h)
  00016B8C  E651001C23        mov     #0, port(#1C23h)
  00016B91  E651001C22        mov     #0, port(#1C22h)
  00016B96  0CC000            rpt     #0C000h
  00016B99  20                nop
  00016B9A  7A00BB1A          mov     #0BBh << #16, AC1
  00016B9E  76FF0000          bfxtr   #0FF00h, AC0, AC0
  00016BA2  4010              add     #1, AC0
  00016BA4  76FFFC90          bfxtr   #0FFFCh, AC0, AR1
  00016BA8  7E800011          or      #8000h, AC1, AC1
  00016BAC  7DFFFF09          and     #0FFFFh, AR1, AC0
  00016BB0  6C019A50          call    sub_19A50  ; XREF OUT: 0x00019A50:sub_19A50
  00016BB4  EB3108004A3C      mov     AC0, dbl(*(#dword_9478))  ; XREF OUT: 0x00009478:dword_9478
  00016BBA  E651011C1F        mov     #1, port(#1C1Fh)
  00016BBF  F5310004000004    or      #4, *(#ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  00016BC6  FB5180001C24      mov     #-8000h, port(#1C24h)
  00016BCC  4E01              aadd    #1, SP
  00016BCE  4804              ret
