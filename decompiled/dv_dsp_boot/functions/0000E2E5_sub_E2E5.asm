; ============================================================================
; Function: sub_E2E5
; Address:  0x0000E2E5 - 0x0000E36F (size=138 bytes, chunks=1)
; Callers (1):
;   <- 0x0000E3B4 (sub_E36F) [Code_Near_Call]
; Callees (2):
;   -> 0x0000E24A (sub_E24A) [Code_Near_Call]
;   -> 0x0000E2A6 (sub_E2A6) [Code_Near_Call]
; ============================================================================

sub_E2E5:
  ; XREF IN: 0x0000E3B4(Code_Near_Call)
  0000E2E5  5066              psh     T2
  0000E2E7  EC318E002C18      amar    *(#word_5830), XAR0  ; XREF OUT: 0x00005830:word_5830
  0000E2ED  A901              mov     *AR0, AR1
  0000E2EF  04093D            bcc     loc_E32F, AR1 == #0  ; XREF OUT: 0x0000E32F:loc_E32F
  0000E2F2  3C1A              mov     #1, AR2
  0000E2F4  1290A4            cmpu    AR1 == AR2, TC1
  0000E2F7  21                || nop
  0000E2F8  047470            bcc     loc_E36B, !TC1  ; XREF OUT: 0x0000E36B:loc_E36B
  0000E2FB  A013              mov     *(AR0+T1), AC0
  0000E2FD  100708            sftl    AC0, #8
  0000E300  D61560            add     *(AR0-T1), AC0, T2
  0000E303  08FF44            call    sub_E24A  ; XREF OUT: 0x0000E24A:sub_E24A
  0000E306  C431002C16        mov     T0, *(#word_582C)  ; XREF OUT: 0x0000582C:word_582C
  0000E30B  126C44            cmpu    T2 != T0, TC1
  0000E30E  21                || nop
  0000E30F  046459            bcc     loc_E36B, TC1  ; XREF OUT: 0x0000E36B:loc_E36B
  0000E312  A931002C9F        mov     *(#word_593E), AR1  ; XREF OUT: 0x0000593E:word_593E
  0000E317  040951            bcc     loc_E36B, AR1 == #0  ; XREF OUT: 0x0000E36B:loc_E36B
  0000E31A  EC31BE03FFFC      amar    *(#3FFFCh), XAR3  ; XREF OUT: 0x0007FFF8
  0000E320  EC318E0079A5      amar    *(#word_F34A), XAR0  ; XREF OUT: 0x0000F34A:word_F34A
  0000E326  3C44              mov     #4, T0
  0000E328  90B0              mov     XAR3, AC0
  0000E32A  08FF79            call    sub_E2A6  ; XREF OUT: 0x0000E2A6:sub_E2A6
  0000E32D  4A3C              b       loc_E36B  ; XREF OUT: 0x0000E36B:loc_E36B
loc_E32F:
  ; XREF IN: 0x0000E2EF(Code_Near_Jump)
  0000E32F  3C01              mov     #0, AC1
  0000E331  ED3108002C14      mov     dbl(*(#dword_5828)), AC0  ; XREF OUT: 0x00005828:dword_5828
  0000E337  7EFFFF11          or      #0FFFFh, AC1, AC1
  0000E33B  121804            cmpu    AC1 >= AC0, TC1
  0000E33E  3D09              || mov #0, AR1
  0000E340  3C19              mov     #1, AR1
  0000E342  9EF4              xccpart !TC1
  0000E344  C931002C9F        mov     AR1, *(#word_593E)  ; XREF OUT: 0x0000593E:word_593E
  0000E349  F0310001002C9F    cmp     *(#word_593E) == #1, TC1  ; XREF OUT: 0x0000593E:word_593E
  0000E350  67F4              bcc     loc_E361, !TC1  ; XREF OUT: 0x0000E361:loc_E361
  0000E352  B403              amar    *AR0+
  0000E354  76008048          mov     #80h, T0
  0000E358  08FF4B            call    sub_E2A6  ; XREF OUT: 0x0000E2A6:sub_E2A6
  0000E35B  ED3108002C14      mov     dbl(*(#dword_5828)), AC0  ; XREF OUT: 0x00005828:dword_5828
loc_E361:
  ; XREF IN: 0x0000E350(Code_Near_Jump)
  0000E361  7B008000          add     #80h, AC0
  0000E365  EB3108002C14      mov     AC0, dbl(*(#dword_5828))  ; XREF OUT: 0x00005828:dword_5828
loc_E36B:
  ; XREF IN: 0x0000E2F8(Code_Near_Jump), 0x0000E30F(Code_Near_Jump), 0x0000E317(Code_Near_Jump), 0x0000E32D(Code_Near_Jump)
  0000E36B  5062              pop     T2
  0000E36D  4804              ret
