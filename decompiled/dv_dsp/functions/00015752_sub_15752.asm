; ============================================================================
; Function: sub_15752
; Address:  0x00015752 - 0x0001579F (size=77 bytes, chunks=1)
; Callers (1):
;   <- 0x000137C0 (sub_133B3) [Code_Near_Call]
; ============================================================================

sub_15752:
  ; XREF IN: 0x000137C0(Code_Near_Call)
  00015752  46B3              bset    INTM
  00015754  20                nop
  00015755  20                nop
  00015756  20                nop
  00015757  20                nop
  00015758  20                nop
  00015759  A9511C0B          mov     port(#1C0Bh), AR1
  0001575D  EC0292            bclr    @1, AR1
  00015760  C9511C0B          mov     AR1, port(#1C0Bh)
  00015764  46B2              bclr    INTM
  00015766  DF31050049DA      mov     uns(*(#word_93B4)), AC0  ; XREF OUT: 0x000093B4:word_93B4
  0001576C  104502            sfts    AC0, #2, AC1
  0001576F  104303            add     AC0 << #3, AC1
  00015772  7A00000A          mov     #0 << #16, AC0
  00015776  7E497A00          or      #497Ah, AC0, AC0
  0001577A  2410              add     AC1, AC0
  0001577C  900B              mov     AC0, XAR3
  0001577E  4C0B              rpt     #0Bh
  00015780  800594            mov     *AR0+, *AR3+
  00015783  F73100010049DA    add     #1, *(#word_93B4)  ; XREF OUT: 0x000093B4:word_93B4
  0001578A  3C8A              mov     #8, AR2
  0001578C  A9310049DA        mov     *(#word_93B4), AR1  ; XREF OUT: 0x000093B4:word_93B4
  00015791  1294A4            cmpu    AR1 < AR2, TC1
  00015794  21                || nop
  00015795  9674              xcc     !TC1
  00015797  E631000049DA      mov     #0, *(#word_93B4)  ; XREF OUT: 0x000093B4:word_93B4
  0001579D  4804              ret
