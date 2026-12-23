; ============================================================================
; Function: sub_28C83
; Address:  0x00028C83 - 0x00028CBA (size=55 bytes, chunks=1)
; Callers (2):
;   <- 0x00016CED (sub_16CEB) [Code_Near_Call]
;   <- 0x00028DE6 (sub_28CF4) [Code_Near_Call]
; Callees (2):
;   -> 0x0002A937 (sub_2A937) [Code_Near_Call]
;   -> 0x0002A9B6 (sub_2A9B6) [Code_Near_Call]
; ============================================================================

sub_28C83:
  ; XREF IN: 0x00016CED(Code_Near_Call), 0x00028DE6(Code_Near_Call)
  00028C83  3876              psh     T3, T2
  00028C85  50D5              pshboth XAR5
  00028C87  2257              mov     T1, T3
  00028C89  EC01DE            amar    *AR0, XAR5
  00028C8C  2346              || mov T0, T2
  00028C8E  6C02A937          call    sub_2A937  ; XREF OUT: 0x0002A937:sub_2A937
  00028C92  3C49              mov     #4, AR1
  00028C94  124C90            cmp     T0 != AR1, TC1
  00028C97  76002068          mov     #20h, T2
  00028C9B  9EF4              xccpart !TC1
  00028C9D  ECA18E            amar    *AR5, XAR0
  00028CA0  2375              || mov T3, T1
  00028CA2  C6AD03BC          mov     T2, *AR5(#3BCh)
  00028CA6  B40F03BD          amar    *+AR0(#3BDh)
  00028CAA  2264              mov     T2, T0
  00028CAC  6C02A9B6          call    sub_2A9B6  ; XREF OUT: 0x0002A9B6:sub_2A9B6
  00028CB0  50D4              popboth XAR5
  00028CB2  3A76              pop     T3, T2
  00028CB4  76400048          mov     #4000h, T0
  00028CB8  4804              ret
