; ============================================================================
; Function: sub_168AC
; Address:  0x000168AC - 0x00016912 (size=102 bytes, chunks=1)
; Callers (1):
;   <- 0x00016989 (sub_1695C) [Code_Near_Call]
; Callees (1):
;   -> 0x00016BE5 (sub_16BE5) [Code_Near_Call]
; ============================================================================

sub_168AC:
  ; XREF IN: 0x00016989(Code_Near_Call)
  000168AC  4EFF              aadd    #-1, SP
  000168AE  E651501C3A        mov     #50h, port(#1C3Ah)
  000168B3  E651091C3B        mov     #9, port(#1C3Bh)
loc_168B8:
  ; XREF IN: 0x000168BD(Code_Near_Jump)
  000168B8  DC51701C3A        btst    #7, port(#1C3Ah), TC1
  000168BD  0474F8            bcc     loc_168B8, !TC1  ; XREF OUT: 0x000168B8:loc_168B8
loc_168C0:
  ; XREF IN: 0x000168C6(Code_Near_Jump)
  000168C0  F25100061C3B      band    port(#1C3Bh), #6, TC1
  000168C6  0474F7            bcc     loc_168C0, !TC1  ; XREF OUT: 0x000168C0:loc_168C0
  000168C9  6C016BE5          call    sub_16BE5  ; XREF OUT: 0x00016BE5:sub_16BE5
  000168CD  E63100000000      mov     #0, *(#IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  000168D3  E63100000045      mov     #0, *(#IER1)  ; XREF OUT: 0x0000008A:MMR_IER1
  000168D9  FB31FFFF000001    mov     #-1, *(#IFR0)  ; XREF OUT: 0x00000002:MMR_IFR0
  000168E0  FB31FFFF000046    mov     #-1, *(#IFR1)  ; XREF OUT: 0x0000008C:MMR_IFR1
  000168E7  F5310004000000    or      #4, *(#IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  000168EE  46B2              bclr    INTM
  000168F0  DC51001C09        btst    #0, port(#1C09h), TC1
  000168F5  047416            bcc     loc_1690E, !TC1  ; XREF OUT: 0x0001690E:loc_1690E
  000168F8  FB51FFFF1C02      mov     #-1, port(#1C02h)
  000168FE  FB5100FF1C03      mov     #0FFh, port(#1C03h)
  00016904  4C06              rpt     #6
  00016906  20                nop
  00016907  46B3              bset    INTM
  00016909  20                nop
  0001690A  20                nop
  0001690B  20                nop
  0001690C  20                nop
  0001690D  20                nop
loc_1690E:
  ; XREF IN: 0x000168F5(Code_Near_Jump)
  0001690E  4E01              aadd    #1, SP
  00016910  4804              ret
