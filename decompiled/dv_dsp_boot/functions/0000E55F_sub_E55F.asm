; ============================================================================
; Function: sub_E55F
; Address:  0x0000E55F - 0x0000E635 (size=214 bytes, chunks=1)
; Callers (1):
;   <- 0x0000E2D5 (sub_E2A6) [Code_Near_Call]
; ============================================================================

sub_E55F:
  ; XREF IN: 0x0000E2D5(Code_Near_Call)
  0000E55F  4EFD              aadd    #-3, SP
  0000E561  760080A8          mov     #80h, AR2
  0000E565  7C000194          sub     #1, T0, AR1
  0000E569  1298A4            cmpu    AR1 >= AR2, TC1
  0000E56C  21                || nop
  0000E56D  6D6400C0          bcc     loc_E631, TC1  ; XREF OUT: 0x0000E631:loc_E631
  0000E571  9081              mov     XAR0, AC1
  0000E573  6D0100BA          bcc     loc_E631, AC1 == #0  ; XREF OUT: 0x0000E631:loc_E631
  0000E577  4409              mov     hi(AC0), AR1
  0000E579  18FF19            and     #0FFh, AR1, AC1
  0000E57C  C100              mov     AC1, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  0000E57E  104738            sftl    AC0, #-8, AC1
  0000E581  18FF11            and     #0FFh, AC1, AC1
  0000E584  C102              mov     AC1, IFR0  ; XREF OUT: 0x00000002:MMR_IFR0
  0000E586  18FF00            and     #0FFh, AC0, AC0
  0000E589  C004              mov     AC0, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
  0000E58B  DC51003006        btst    #0, port(#3006h), TC1
  0000E590  6474              bcc     loc_E59A, !TC1  ; XREF OUT: 0x0000E59A:loc_E59A
loc_E592:
  ; XREF IN: 0x0000E597(Code_Near_Jump)
  0000E592  DC51003006        btst    #0, port(#3006h), TC1
  0000E597  0464F8            bcc     loc_E592, TC1  ; XREF OUT: 0x0000E592:loc_E592
loc_E59A:
  ; XREF IN: 0x0000E590(Code_Near_Jump)
  0000E59A  A9513004          mov     port(#3004h), AR1
  0000E59E  7DF000A9          and     #0F000h, AR1, AR2
  0000E5A2  7B000394          add     #3, T0, AR1
  0000E5A6  7D0FFF99          and     #0FFFh, AR1, AR1
  0000E5AA  2AA9              or      AR2, AR1
  0000E5AC  C9513004          mov     AR1, port(#3004h)
  0000E5B0  FB5102003009      mov     #200h, port(#3009h)
  0000E5B6  E6513A3005        mov     #3Ah, port(#3005h)
loc_E5BB:
  ; XREF IN: 0x0000E5C0(Code_Near_Jump)
  0000E5BB  DC51103006        btst    #1, port(#3006h), TC1
  0000E5C0  0474F8            bcc     loc_E5BB, !TC1  ; XREF OUT: 0x0000E5BB:loc_E5BB
  0000E5C3  DC51003006        btst    #0, port(#3006h), TC1
  0000E5C8  6474              bcc     loc_E5D2, !TC1  ; XREF OUT: 0x0000E5D2:loc_E5D2
loc_E5CA:
  ; XREF IN: 0x0000E5CF(Code_Near_Jump)
  0000E5CA  DC51003006        btst    #0, port(#3006h), TC1
  0000E5CF  0464F8            bcc     loc_E5CA, TC1  ; XREF OUT: 0x0000E5CA:loc_E5CA
loc_E5D2:
  ; XREF IN: 0x0000E5C8(Code_Near_Jump)
  0000E5D2  904B              mov     XSP, XAR3
  0000E5D4  160029            mov     #2, BRC0
  0000E5D7  0E0025            rptb    loc_E5FF  ; XREF OUT: 0x0000E5FF:loc_E5FF
  0000E5DA  A061              mov     *AR3, AC0
  0000E5DC  100708            sftl    AC0, #8
  0000E5DF  C0513009          mov     AC0, port(#3009h)
  0000E5E3  E6513A3005        mov     #3Ah, port(#3005h)
loc_E5E8:
  ; XREF IN: 0x0000E5ED(Code_Near_Jump)
  0000E5E8  DC51103006        btst    #1, port(#3006h), TC1
  0000E5ED  0474F8            bcc     loc_E5E8, !TC1  ; XREF OUT: 0x0000E5E8:loc_E5E8
  0000E5F0  DC51003006        btst    #0, port(#3006h), TC1
  0000E5F5  6474              bcc     loc_E5FF, !TC1  ; XREF OUT: 0x0000E5FF:loc_E5FF
loc_E5F7:
  ; XREF IN: 0x0000E5FC(Code_Near_Jump)
  0000E5F7  DC51003006        btst    #0, port(#3006h), TC1
  0000E5FC  0464F8            bcc     loc_E5F7, TC1  ; XREF OUT: 0x0000E5F7:loc_E5F7
loc_E5FF:
  ; XREF IN: 0x0000E5F5(Code_Near_Jump), 0x0000E5D7(Data_Informational)
  0000E5FF  B463              amar    *AR3+
  0000E601  7C000194          sub     #1, T0, AR1
  0000E605  529E              mov     AR1, BRC0
  0000E607  0E0025            rptb    loc_E62F  ; XREF OUT: 0x0000E62F:loc_E62F
  0000E60A  A001              mov     *AR0, AC0
  0000E60C  100708            sftl    AC0, #8
  0000E60F  C0513009          mov     AC0, port(#3009h)
  0000E613  E6513A3005        mov     #3Ah, port(#3005h)
loc_E618:
  ; XREF IN: 0x0000E61D(Code_Near_Jump)
  0000E618  DC51103006        btst    #1, port(#3006h), TC1
  0000E61D  0474F8            bcc     loc_E618, !TC1  ; XREF OUT: 0x0000E618:loc_E618
  0000E620  DC51003006        btst    #0, port(#3006h), TC1
  0000E625  6474              bcc     loc_E62F, !TC1  ; XREF OUT: 0x0000E62F:loc_E62F
loc_E627:
  ; XREF IN: 0x0000E62C(Code_Near_Jump)
  0000E627  DC51003006        btst    #0, port(#3006h), TC1
  0000E62C  0464F8            bcc     loc_E627, TC1  ; XREF OUT: 0x0000E627:loc_E627
loc_E62F:
  ; XREF IN: 0x0000E625(Code_Near_Jump), 0x0000E607(Data_Informational)
  0000E62F  B403              amar    *AR0+
loc_E631:
  ; XREF IN: 0x0000E56D(Code_Near_Jump), 0x0000E573(Code_Near_Jump)
  0000E631  4E03              aadd    #3, SP
  0000E633  4804              ret
