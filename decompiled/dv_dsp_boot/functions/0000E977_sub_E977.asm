; ============================================================================
; Function: sub_E977
; Address:  0x0000E977 - 0x0000E9ED (size=118 bytes, chunks=1)
; Callers (1):
;   <- 0x0000EEB5 (sub_EEA7) [Code_Near_Call]
; ============================================================================

sub_E977:
  ; XREF IN: 0x0000EEB5(Code_Near_Call)
  0000E977  DC51501C05        btst    #5, port(#1C05h), TC1
  0000E97C  6474              bcc     loc_E986, !TC1  ; XREF OUT: 0x0000E986:loc_E986
loc_E97E:
  ; XREF IN: 0x0000E983(Code_Near_Jump)
  0000E97E  DC51501C05        btst    #5, port(#1C05h), TC1
  0000E983  0464F8            bcc     loc_E97E, TC1  ; XREF OUT: 0x0000E97E:loc_E97E
loc_E986:
  ; XREF IN: 0x0000E97C(Code_Near_Jump)
  0000E986  E651173510        mov     #17h, port(#3510h)
loc_E98B:
  ; XREF IN: 0x0000E990(Code_Near_Jump)
  0000E98B  DC51003514        btst    #0, port(#3514h), TC1
  0000E990  0474F8            bcc     loc_E98B, !TC1  ; XREF OUT: 0x0000E98B:loc_E98B
  0000E993  E651013520        mov     #1, port(#3520h)
  0000E998  E651043528        mov     #4, port(#3528h)
  0000E99D  E65101352D        mov     #1, port(#352Dh)
  0000E9A2  FB5103C3352C      mov     #3C3h, port(#352Ch)
  0000E9A8  E6510F3518        mov     #0Fh, port(#3518h)
  0000E9AD  E651033519        mov     #3, port(#3519h)
  0000E9B2  E65105351C        mov     #5, port(#351Ch)
  0000E9B7  E65100351D        mov     #0, port(#351Dh)
  0000E9BC  E651031C15        mov     #3, port(#1C15h)
  0000E9C1  A9511C3D          mov     port(#1C3Dh), AR1
  0000E9C5  EC0090            bset    @0, AR1
  0000E9C8  C9511C3D          mov     AR1, port(#1C3Dh)
  0000E9CC  F5310800000000    or      #800h, *(#IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  0000E9D3  F5310200000000    or      #200h, *(#IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  0000E9DA  A9513534          mov     port(#3534h), AR1
  0000E9DE  EC0090            bset    @0, AR1
  0000E9E1  C9513534          mov     AR1, port(#3534h)
  0000E9E5  FB5100FF3538      mov     #0FFh, port(#3538h)
  0000E9EB  4804              ret
