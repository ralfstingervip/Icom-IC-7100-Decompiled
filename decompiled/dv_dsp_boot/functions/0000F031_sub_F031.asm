; ============================================================================
; Function: sub_F031
; Address:  0x0000F031 - 0x0000F0B2 (size=129 bytes, chunks=1)
; Callers (1):
;   <- 0x0000F10D (sub_F0FE) [Code_Near_Call]
; ============================================================================

sub_F031:
  ; XREF IN: 0x0000F10D(Code_Near_Call)
  0000F031  FB51153F1C00      mov     #153Fh, port(#1C00h)
  0000F037  E651081930        mov     #8, port(#1930h)
  0000F03C  E651007004        mov     #0, port(#7004h)
  0000F041  A9511C0B          mov     port(#1C0Bh), AR1
  0000F045  EC0292            bclr    @1, AR1
  0000F048  C9511C0B          mov     AR1, port(#1C0Bh)
  0000F04C  A9511C0A          mov     port(#1C0Ah), AR1
  0000F050  EC1E92            bclr    @0Fh, AR1
  0000F053  C9511C0A          mov     AR1, port(#1C0Ah)
  0000F057  A9511C0A          mov     port(#1C0Ah), AR1
  0000F05B  EC1C92            bclr    @0Eh, AR1
  0000F05E  C9511C0A          mov     AR1, port(#1C0Ah)
  0000F062  A9511C0A          mov     port(#1C0Ah), AR1
  0000F066  EC1A92            bclr    @0Dh, AR1
  0000F069  C9511C0A          mov     AR1, port(#1C0Ah)
  0000F06D  A9511C0A          mov     port(#1C0Ah), AR1
  0000F071  EC1892            bclr    @0Ch, AR1
  0000F074  C9511C0A          mov     AR1, port(#1C0Ah)
  0000F078  E651001C4E        mov     #0, port(#1C4Eh)
  0000F07D  E651021C07        mov     #2, port(#1C07h)
  0000F082  FB51F0001C06      mov     #-1000h, port(#1C06h)
  0000F088  FB510F3F1C17      mov     #0F3Fh, port(#1C17h)
  0000F08E  FB51F8BF1C18      mov     #-741h, port(#1C18h)
  0000F094  FB51CFFF1C19      mov     #-3001h, port(#1C19h)
  0000F09A  E651001C4C        mov     #0, port(#1C4Ch)
  0000F09F  E651001C4D        mov     #0, port(#1C4Dh)
  0000F0A4  FB5107FF1C4F      mov     #7FFh, port(#1C4Fh)
  0000F0AA  FB511F3C1C50      mov     #1F3Ch, port(#1C50h)
  0000F0B0  4804              ret
