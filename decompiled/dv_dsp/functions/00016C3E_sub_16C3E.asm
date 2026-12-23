; ============================================================================
; Function: sub_16C3E
; Address:  0x00016C3E - 0x00016CBF (size=129 bytes, chunks=1)
; Callers (2):
;   <- 0x000163A8 (sub_1638A) [Code_Near_Call]
;   <- 0x0001694C (sub_16932) [Code_Near_Call]
; ============================================================================

sub_16C3E:
  ; XREF IN: 0x000163A8(Code_Near_Call), 0x0001694C(Code_Near_Call)
  00016C3E  FB51153F1C00      mov     #153Fh, port(#1C00h)
  00016C44  E651081930        mov     #8, port(#1930h)
  00016C49  E651007004        mov     #0, port(#7004h)
  00016C4E  A9511C0B          mov     port(#1C0Bh), AR1
  00016C52  EC0292            bclr    @1, AR1
  00016C55  C9511C0B          mov     AR1, port(#1C0Bh)
  00016C59  A9511C0A          mov     port(#1C0Ah), AR1
  00016C5D  EC1E92            bclr    @0Fh, AR1
  00016C60  C9511C0A          mov     AR1, port(#1C0Ah)
  00016C64  A9511C0A          mov     port(#1C0Ah), AR1
  00016C68  EC1C92            bclr    @0Eh, AR1
  00016C6B  C9511C0A          mov     AR1, port(#1C0Ah)
  00016C6F  A9511C0A          mov     port(#1C0Ah), AR1
  00016C73  EC1A92            bclr    @0Dh, AR1
  00016C76  C9511C0A          mov     AR1, port(#1C0Ah)
  00016C7A  A9511C0A          mov     port(#1C0Ah), AR1
  00016C7E  EC1892            bclr    @0Ch, AR1
  00016C81  C9511C0A          mov     AR1, port(#1C0Ah)
  00016C85  E651001C4E        mov     #0, port(#1C4Eh)
  00016C8A  E651021C07        mov     #2, port(#1C07h)
  00016C8F  FB51F0001C06      mov     #-1000h, port(#1C06h)
  00016C95  FB510F3F1C17      mov     #0F3Fh, port(#1C17h)
  00016C9B  FB51F8BF1C18      mov     #-741h, port(#1C18h)
  00016CA1  FB51CFFF1C19      mov     #-3001h, port(#1C19h)
  00016CA7  E651001C4C        mov     #0, port(#1C4Ch)
  00016CAC  E651001C4D        mov     #0, port(#1C4Dh)
  00016CB1  FB5107FF1C4F      mov     #7FFh, port(#1C4Fh)
  00016CB7  FB511F3C1C50      mov     #1F3Ch, port(#1C50h)
  00016CBD  4804              ret
