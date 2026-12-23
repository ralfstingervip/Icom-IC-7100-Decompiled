; ============================================================================
; Function: sub_13A84
; Address:  0x00013A84 - 0x00013ACC (size=72 bytes, chunks=1)
; Callers (2):
;   <- 0x00013B73 (sub_13B60) [Code_Near_Call]
;   <- 0x00015CB1 (sub_15A70) [Code_Near_Call]
; Callees (1):
;   -> 0x00014605 (sub_14605) [Code_Near_Call]
; ============================================================================

sub_13A84:
  ; XREF IN: 0x00013B73(Code_Near_Call), 0x00015CB1(Code_Near_Call)
  00013A84  4EFF              aadd    #-1, SP
  00013A86  3C49              mov     #4, AR1
  00013A88  124094            cmpu    T0 == AR1, TC1
  00013A8B  21                || nop
  00013A8C  04642E            bcc     loc_13ABD, TC1  ; XREF OUT: 0x00013ABD:loc_13ABD
  00013A8F  EC31BE003F02      amar    *(#word_7E04), XAR3  ; XREF OUT: 0x00007E04:word_7E04
  00013A95  F5610004          or      #4, *AR3
  00013A99  A96D066F          mov     *AR3(#66Fh), AR1
  00013A9D  EC0090            bset    @0, AR1
  00013AA0  C931004571        mov     AR1, *(#word_8AE2)  ; XREF OUT: 0x00008AE2:word_8AE2
  00013AA5  F461FFDD          and     #0FFDDh, *AR3
  00013AA9  E6310100456C      mov     #1, *(#word_8AD8)  ; XREF OUT: 0x00008AD8:word_8AD8
  00013AAF  A96D066E          mov     *AR3(#66Eh), AR1
  00013AB3  EC0290            bset    @1, AR1
  00013AB6  C931004570        mov     AR1, *(#word_8AE0)  ; XREF OUT: 0x00008AE0:word_8AE0
  00013ABB  4A0B              b       loc_13AC8  ; XREF OUT: 0x00013AC8:loc_13AC8
loc_13ABD:
  ; XREF IN: 0x00013A8C(Code_Near_Jump)
  00013ABD  F5310004004571    or      #4, *(#word_8AE2)  ; XREF OUT: 0x00008AE2:word_8AE2
  00013AC4  6C014605          call    sub_14605  ; XREF OUT: 0x00014605:sub_14605
loc_13AC8:
  ; XREF IN: 0x00013ABB(Code_Near_Jump)
  00013AC8  4E01              aadd    #1, SP
  00013ACA  4804              ret
