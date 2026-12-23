; ============================================================================
; Function: sub_16A9A
; Address:  0x00016A9A - 0x00016B10 (size=118 bytes, chunks=1)
; Callers (1):
;   <- 0x00016547 (sub_16539) [Code_Near_Call]
; ============================================================================

sub_16A9A:
  ; XREF IN: 0x00016547(Code_Near_Call)
  00016A9A  DC51501C05        btst    #5, port(#1C05h), TC1
  00016A9F  6474              bcc     loc_16AA9, !TC1  ; XREF OUT: 0x00016AA9:loc_16AA9
loc_16AA1:
  ; XREF IN: 0x00016AA6(Code_Near_Jump)
  00016AA1  DC51501C05        btst    #5, port(#1C05h), TC1
  00016AA6  0464F8            bcc     loc_16AA1, TC1  ; XREF OUT: 0x00016AA1:loc_16AA1
loc_16AA9:
  ; XREF IN: 0x00016A9F(Code_Near_Jump)
  00016AA9  E651173510        mov     #17h, port(#3510h)
loc_16AAE:
  ; XREF IN: 0x00016AB3(Code_Near_Jump)
  00016AAE  DC51003514        btst    #0, port(#3514h), TC1
  00016AB3  0474F8            bcc     loc_16AAE, !TC1  ; XREF OUT: 0x00016AAE:loc_16AAE
  00016AB6  E651013520        mov     #1, port(#3520h)
  00016ABB  E651043528        mov     #4, port(#3528h)
  00016AC0  E65101352D        mov     #1, port(#352Dh)
  00016AC5  FB5103C3352C      mov     #3C3h, port(#352Ch)
  00016ACB  E651053518        mov     #5, port(#3518h)
  00016AD0  E651033519        mov     #3, port(#3519h)
  00016AD5  E65105351C        mov     #5, port(#351Ch)
  00016ADA  E65100351D        mov     #0, port(#351Dh)
  00016ADF  E651031C15        mov     #3, port(#1C15h)
  00016AE4  A9511C3D          mov     port(#1C3Dh), AR1
  00016AE8  EC0090            bset    @0, AR1
  00016AEB  C9511C3D          mov     AR1, port(#1C3Dh)
  00016AEF  F5310800000000    or      #800h, *(#IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00016AF6  F5310200000000    or      #200h, *(#IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00016AFD  A9513534          mov     port(#3534h), AR1
  00016B01  EC0090            bset    @0, AR1
  00016B04  C9513534          mov     AR1, port(#3534h)
  00016B08  FB5100FF3538      mov     #0FFh, port(#3538h)
  00016B0E  4804              ret
