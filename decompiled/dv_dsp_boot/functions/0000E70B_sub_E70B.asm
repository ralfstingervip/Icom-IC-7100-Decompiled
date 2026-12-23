; ============================================================================
; Function: sub_E70B
; Address:  0x0000E70B - 0x0000E7E9 (size=222 bytes, chunks=1)
; Callers (4):
;   <- 0x0000E041 (sub_E000) [Code_Near_Call]
;   <- 0x0000E26D (sub_E24A) [Code_Near_Call]
;   <- 0x0000E3DC (sub_E3CE) [Code_Near_Call]
;   <- 0x0000E43F (sub_E406) [Code_Near_Call]
; ============================================================================

sub_E70B:
  ; XREF IN: 0x0000E041(Code_Near_Call), 0x0000E26D(Code_Near_Call), 0x0000E3DC(Code_Near_Call), 0x0000E43F(Code_Near_Call)
  0000E70B  4EFD              aadd    #-3, SP
  0000E70D  760080A8          mov     #80h, AR2
  0000E711  7C000194          sub     #1, T0, AR1
  0000E715  1298A4            cmpu    AR1 >= AR2, TC1
  0000E718  21                || nop
  0000E719  6D6400C8          bcc     loc_E7E5, TC1  ; XREF OUT: 0x0000E7E5:loc_E7E5
  0000E71D  9081              mov     XAR0, AC1
  0000E71F  6D0100C2          bcc     loc_E7E5, AC1 == #0  ; XREF OUT: 0x0000E7E5:loc_E7E5
  0000E723  4409              mov     hi(AC0), AR1
  0000E725  18FF19            and     #0FFh, AR1, AC1
  0000E728  C100              mov     AC1, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  0000E72A  104738            sftl    AC0, #-8, AC1
  0000E72D  18FF11            and     #0FFh, AC1, AC1
  0000E730  C102              mov     AC1, IFR0  ; XREF OUT: 0x00000002:MMR_IFR0
  0000E732  18FF00            and     #0FFh, AC0, AC0
  0000E735  C004              mov     AC0, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
  0000E737  DC51003006        btst    #0, port(#3006h), TC1
  0000E73C  6474              bcc     loc_E746, !TC1  ; XREF OUT: 0x0000E746:loc_E746
loc_E73E:
  ; XREF IN: 0x0000E743(Code_Near_Jump)
  0000E73E  DC51003006        btst    #0, port(#3006h), TC1
  0000E743  0464F8            bcc     loc_E73E, TC1  ; XREF OUT: 0x0000E73E:loc_E73E
loc_E746:
  ; XREF IN: 0x0000E73C(Code_Near_Jump)
  0000E746  A9513004          mov     port(#3004h), AR1
  0000E74A  7DF000A9          and     #0F000h, AR1, AR2
  0000E74E  7B000394          add     #3, T0, AR1
  0000E752  7D0FFF99          and     #0FFFh, AR1, AR1
  0000E756  2AA9              or      AR2, AR1
  0000E758  C9513004          mov     AR1, port(#3004h)
  0000E75C  FB5103003009      mov     #300h, port(#3009h)
  0000E762  E6513A3005        mov     #3Ah, port(#3005h)
loc_E767:
  ; XREF IN: 0x0000E76C(Code_Near_Jump)
  0000E767  DC51103006        btst    #1, port(#3006h), TC1
  0000E76C  0474F8            bcc     loc_E767, !TC1  ; XREF OUT: 0x0000E767:loc_E767
  0000E76F  DC51003006        btst    #0, port(#3006h), TC1
  0000E774  6474              bcc     loc_E77E, !TC1  ; XREF OUT: 0x0000E77E:loc_E77E
loc_E776:
  ; XREF IN: 0x0000E77B(Code_Near_Jump)
  0000E776  DC51003006        btst    #0, port(#3006h), TC1
  0000E77B  0464F8            bcc     loc_E776, TC1  ; XREF OUT: 0x0000E776:loc_E776
loc_E77E:
  ; XREF IN: 0x0000E774(Code_Near_Jump)
  0000E77E  904B              mov     XSP, XAR3
  0000E780  160029            mov     #2, BRC0
  0000E783  0E0025            rptb    loc_E7AB  ; XREF OUT: 0x0000E7AB:loc_E7AB
  0000E786  A061              mov     *AR3, AC0
  0000E788  100708            sftl    AC0, #8
  0000E78B  C0513009          mov     AC0, port(#3009h)
  0000E78F  E6513A3005        mov     #3Ah, port(#3005h)
loc_E794:
  ; XREF IN: 0x0000E799(Code_Near_Jump)
  0000E794  DC51103006        btst    #1, port(#3006h), TC1
  0000E799  0474F8            bcc     loc_E794, !TC1  ; XREF OUT: 0x0000E794:loc_E794
  0000E79C  DC51003006        btst    #0, port(#3006h), TC1
  0000E7A1  6474              bcc     loc_E7AB, !TC1  ; XREF OUT: 0x0000E7AB:loc_E7AB
loc_E7A3:
  ; XREF IN: 0x0000E7A8(Code_Near_Jump)
  0000E7A3  DC51003006        btst    #0, port(#3006h), TC1
  0000E7A8  0464F8            bcc     loc_E7A3, TC1  ; XREF OUT: 0x0000E7A3:loc_E7A3
loc_E7AB:
  ; XREF IN: 0x0000E7A1(Code_Near_Jump), 0x0000E783(Data_Informational)
  0000E7AB  B463              amar    *AR3+
  0000E7AD  7C000194          sub     #1, T0, AR1
  0000E7B1  529E              mov     AR1, BRC0
  0000E7B3  0E002D            rptb    loc_E7E3  ; XREF OUT: 0x0000E7E3:loc_E7E3
  0000E7B6  E651003008        mov     #0, port(#3008h)
  0000E7BB  E651003009        mov     #0, port(#3009h)
  0000E7C0  E651393005        mov     #39h, port(#3005h)
loc_E7C5:
  ; XREF IN: 0x0000E7CA(Code_Near_Jump)
  0000E7C5  DC51103006        btst    #1, port(#3006h), TC1
  0000E7CA  0474F8            bcc     loc_E7C5, !TC1  ; XREF OUT: 0x0000E7C5:loc_E7C5
  0000E7CD  DC51003006        btst    #0, port(#3006h), TC1
  0000E7D2  6474              bcc     loc_E7DC, !TC1  ; XREF OUT: 0x0000E7DC:loc_E7DC
loc_E7D4:
  ; XREF IN: 0x0000E7D9(Code_Near_Jump)
  0000E7D4  DC51003006        btst    #0, port(#3006h), TC1
  0000E7D9  0464F8            bcc     loc_E7D4, TC1  ; XREF OUT: 0x0000E7D4:loc_E7D4
loc_E7DC:
  ; XREF IN: 0x0000E7D2(Code_Near_Jump)
  0000E7DC  A9513008          mov     port(#3008h), AR1
  0000E7E0  18FF09            and     #0FFh, AR1, AC0
loc_E7E3:
  ; XREF IN: 0x0000E7B3(Data_Informational)
  0000E7E3  C003              mov     AC0, *AR0+
loc_E7E5:
  ; XREF IN: 0x0000E719(Code_Near_Jump), 0x0000E71F(Code_Near_Jump)
  0000E7E5  4E03              aadd    #3, SP
  0000E7E7  4804              ret
