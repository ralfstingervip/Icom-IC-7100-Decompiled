; ============================================================================
; Function: sub_EDB2
; Address:  0x0000EDB2 - 0x0000EE14 (size=98 bytes, chunks=1)
; Callers (1):
;   <- 0x0000EA23 (sub_EA08) [Code_Near_Call]
; Callees (1):
;   -> 0x0000ED8F (sub_ED8F) [Code_Near_Call]
; ============================================================================

sub_EDB2:
  ; XREF IN: 0x0000EA23(Code_Near_Call)
  0000EDB2  4EFF              aadd    #-1, SP
  0000EDB4  224C              mov     T0, AR4
  0000EDB6  08FFD6            call    sub_ED8F  ; XREF OUT: 0x0000ED8F:sub_ED8F
  0000EDB9  2254              mov     T1, T0
  0000EDBB  08FFD1            call    sub_ED8F  ; XREF OUT: 0x0000ED8F:sub_ED8F
  0000EDBE  3C29              mov     #2, AR1
  0000EDC0  1298C4            cmpu    AR1 >= AR4, TC1
  0000EDC3  21                || nop
  0000EDC4  04641C            bcc     loc_EDE3, TC1  ; XREF OUT: 0x0000EDE3:loc_EDE3
  0000EDC7  7C00039C          sub     #3, AR4, AR1
  0000EDCB  529E              mov     AR1, BRC0
  0000EDCD  3C0A              mov     #0, AR2
  0000EDCF  0E000F            rptb    loc_EDE1  ; XREF OUT: 0x0000EDE1:loc_EDE1
  0000EDD2  7DFFFF1A          and     #0FFFFh, AR2, AC1
  0000EDD6  9080              mov     XAR0, AC0
  0000EDD8  2410              add     AC1, AC0
  0000EDDA  900B              mov     AC0, XAR3
  0000EDDC  A461              mov     *AR3, T0
  0000EDDE  08FFAE            call    sub_ED8F  ; XREF OUT: 0x0000ED8F:sub_ED8F
loc_EDE1:
  ; XREF IN: 0x0000EDCF(Data_Informational)
  0000EDE1  401A              add     #1, AR2
loc_EDE3:
  ; XREF IN: 0x0000EDC4(Code_Near_Jump)
  0000EDE3  7600FF48          mov     #0FFh, T0
  0000EDE7  08FFA5            call    sub_ED8F  ; XREF OUT: 0x0000ED8F:sub_ED8F
  0000EDEA  46B3              bset    INTM
  0000EDEC  20                nop
  0000EDED  20                nop
  0000EDEE  20                nop
  0000EDEF  20                nop
  0000EDF0  20                nop
  0000EDF1  A9511C0A          mov     port(#1C0Ah), AR1
  0000EDF5  EC1E90            bset    @0Fh, AR1
  0000EDF8  C9511C0A          mov     AR1, port(#1C0Ah)
  0000EDFC  46B2              bclr    INTM
  0000EDFE  E63104002B05      mov     #4, *(#word_560A)  ; XREF OUT: 0x0000560A:word_560A
  0000EE04  E63101002B04      mov     #1, *(#word_5608)  ; XREF OUT: 0x00005608:word_5608
  0000EE0A  E63101002B06      mov     #1, *(#word_560C)  ; XREF OUT: 0x0000560C:word_560C
  0000EE10  4E01              aadd    #1, SP
  0000EE12  4804              ret
