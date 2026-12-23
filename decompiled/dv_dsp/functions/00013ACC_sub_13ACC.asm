; ============================================================================
; Function: sub_13ACC
; Address:  0x00013ACC - 0x00013B01 (size=53 bytes, chunks=1)
; Callers (3):
;   <- 0x00015A2A (sub_15A00) [Code_Near_Call]
;   <- 0x00015A60 (sub_15A36) [Code_Near_Call]
;   <- 0x00015CE3 (sub_15A70) [Code_Near_Call]
; ============================================================================

sub_13ACC:
  ; XREF IN: 0x00015A2A(Code_Near_Call), 0x00015A60(Code_Near_Call), 0x00015CE3(Code_Near_Call)
  00013ACC  2240              mov     T0, AC0
  00013ACE  EC31BE003F02      amar    *(#word_7E04), XAR3  ; XREF OUT: 0x00007E04:word_7E04
  00013AD4  DC6D20066F        btst    #2, *AR3(#66Fh), TC1
  00013AD9  04641C            bcc     loc_13AF8, TC1  ; XREF OUT: 0x00013AF8:loc_13AF8
  00013ADC  A961              mov     *AR3, AR1
  00013ADE  EC0292            bclr    @1, AR1
  00013AE1  4550              || sfts AC0, #1
  00013AE3  1803A0            and     #3, AC0, AR2
  00013AE6  2A9A              or      AR1, AR2
  00013AE8  CA61              mov     AR2, *AR3
  00013AEA  A96D066E          mov     *AR3(#66Eh), AR1
  00013AEE  EC0290            bset    @1, AR1
  00013AF1  C931004570        mov     AR1, *(#word_8AE0)  ; XREF OUT: 0x00008AE0:word_8AE0
  00013AF6  4A07              b       locret_13AFF  ; XREF OUT: 0x00013AFF:locret_13AFF
loc_13AF8:
  ; XREF IN: 0x00013AD9(Code_Near_Jump)
  00013AF8  F5310002003F02    or      #2, *(#word_7E04)  ; XREF OUT: 0x00007E04:word_7E04
locret_13AFF:
  ; XREF IN: 0x00013AF6(Code_Near_Jump)
  00013AFF  4804              ret
