; ============================================================================
; Function: sub_15705
; Address:  0x00015705 - 0x00015752 (size=77 bytes, chunks=1)
; Callers (1):
;   <- 0x000137D4 (sub_133B3) [Code_Near_Call]
; ============================================================================

sub_15705:
  ; XREF IN: 0x000137D4(Code_Near_Call)
  00015705  46B3              bset    INTM
  00015707  20                nop
  00015708  20                nop
  00015709  20                nop
  0001570A  20                nop
  0001570B  20                nop
  0001570C  A9511C0B          mov     port(#1C0Bh), AR1
  00015710  EC0292            bclr    @1, AR1
  00015713  C9511C0B          mov     AR1, port(#1C0Bh)
  00015717  46B2              bclr    INTM
  00015719  DF31050049DA      mov     uns(*(#word_93B4)), AC0  ; XREF OUT: 0x000093B4:word_93B4
  0001571F  104502            sfts    AC0, #2, AC1
  00015722  104303            add     AC0 << #3, AC1
  00015725  7A00000A          mov     #0 << #16, AC0
  00015729  7E497A00          or      #497Ah, AC0, AC0
  0001572D  2410              add     AC1, AC0
  0001572F  900B              mov     AC0, XAR3
  00015731  4C05              rpt     #5
  00015733  800594            mov     *AR0+, *AR3+
  00015736  F73100010049DA    add     #1, *(#word_93B4)  ; XREF OUT: 0x000093B4:word_93B4
  0001573D  3C8A              mov     #8, AR2
  0001573F  A9310049DA        mov     *(#word_93B4), AR1  ; XREF OUT: 0x000093B4:word_93B4
  00015744  1294A4            cmpu    AR1 < AR2, TC1
  00015747  21                || nop
  00015748  9674              xcc     !TC1
  0001574A  E631000049DA      mov     #0, *(#word_93B4)  ; XREF OUT: 0x000093B4:word_93B4
  00015750  4804              ret
