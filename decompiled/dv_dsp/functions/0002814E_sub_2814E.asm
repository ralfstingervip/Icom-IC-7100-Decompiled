; ============================================================================
; Function: sub_2814E
; Address:  0x0002814E - 0x0002816E (size=32 bytes, chunks=1)
; Callers (1):
;   <- 0x0002AFA5 (sub_2AF19) [Code_Near_Call]
; ============================================================================

sub_2814E:
  ; XREF IN: 0x0002AFA5(Code_Near_Call)
  0002814E  043419            bcc     loc_2816A, T0 <= #0  ; XREF OUT: 0x0002816A:loc_2816A
  00028151  7C000194          sub     #1, T0, AR1
  00028155  529E              mov     AR1, BRC0
  00028157  4693              bset    SATD
  00028159  7677FF98          mov     #77FFh, AR1
  0002815D  4B89              || rptblocal loc_28168  ; XREF OUT: 0x00028168:loc_28168
  0002815F  7600AAA8          mov     #0AAh, AR2
  00028163  D601AA            add     *AR0, AR2
  00028166  309A              min     AR1, AR2
loc_28168:
  ; XREF IN: 0x0002815D(Data_Informational)
  00028168  CA03              mov     AR2, *AR0+
loc_2816A:
  ; XREF IN: 0x0002814E(Code_Near_Jump)
  0002816A  4692              bclr    SATD
  0002816C  4804              ret
