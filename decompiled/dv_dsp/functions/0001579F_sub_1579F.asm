; ============================================================================
; Function: sub_1579F
; Address:  0x0001579F - 0x000157BB (size=28 bytes, chunks=1)
; Callers (1):
;   <- 0x000162B6 (sub_1623F) [Code_Near_Call]
; ============================================================================

sub_1579F:
  ; XREF IN: 0x000162B6(Code_Near_Call)
  0001579F  E631010049DC      mov     #1, *(#word_93B8)  ; XREF OUT: 0x000093B8:word_93B8
  000157A5  46B3              bset    INTM
  000157A7  20                nop
  000157A8  20                nop
  000157A9  20                nop
  000157AA  20                nop
  000157AB  20                nop
  000157AC  A9511C0B          mov     port(#1C0Bh), AR1
  000157B0  EC0292            bclr    @1, AR1
  000157B3  C9511C0B          mov     AR1, port(#1C0Bh)
  000157B7  46B2              bclr    INTM
  000157B9  4804              ret
