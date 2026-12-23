; ============================================================================
; Function: sub_13BBC
; Address:  0x00013BBC - 0x00013C83 (size=199 bytes, chunks=1)
; Callers (2):
;   <- 0x00013D26 (sub_13D0B) [Code_Near_Call]
;   <- 0x00013D53 (sub_13D0B) [Code_Near_Call]
; ============================================================================

sub_13BBC:
  ; XREF IN: 0x00013D26(Code_Near_Call), 0x00013D53(Code_Near_Call)
  00013BBC  5066              psh     T2
  00013BBE  5076              psh     T3
  00013BC0  50D5              pshboth XAR5
  00013BC2  EC31BE001924      amar    *(#word_3248), XAR3  ; XREF OUT: 0x00003248:word_3248
  00013BC8  EC61AE            amar    *AR3, XAR2
  00013BCB  B44F13E5          amar    *+AR2(#13E5h)
  00013BCF  6D3400A8          bcc     loc_13C7B, T0 <= #0  ; XREF OUT: 0x00013C7B:loc_13C7B
  00013BD3  7C000194          sub     #1, T0, AR1
  00013BD7  529E              mov     AR1, BRC0
  00013BD9  7600A078          mov     #0A0h, T3
  00013BDD  3E1D              mov     #-1, AR5
  00013BDF  3C06              mov     #0, T2
  00013BE1  7600A048          mov     #0A0h, T0
  00013BE5  0E0091            rptb    loc_13C79  ; XREF OUT: 0x00013C79:loc_13C79
  00013BE8  A931002985        mov     *(#word_530A), AR1  ; XREF OUT: 0x0000530A:word_530A
  00013BED  AC31002DFA        mov     *(#word_5BF4), AR4  ; XREF OUT: 0x00005BF4:word_5BF4
  00013BF2  043C5C            bcc     loc_13C51, AR4 <= #0  ; XREF OUT: 0x00013C51:loc_13C51
  00013BF5  7B0001C9          add     #1, AR1, AR4
  00013BF9  7DFFFF19          and     #0FFFFh, AR1, AC1
  00013BFD  90B0              mov     XAR3, AC0
  00013BFF  CC31002985        mov     AR4, *(#word_530A)  ; XREF OUT: 0x0000530A:word_530A
  00013C04  2410              add     AC1, AC0
  00013C06  900C              mov     AC0, XAR4
  00013C08  A931002DFA        mov     *(#word_5BF4), AR1  ; XREF OUT: 0x00005BF4:word_5BF4
  00013C0D  3495              neg     AR1, T1
  00013C0F  A08D0FC0          mov     *AR4(#0FC0h), AC0
  00013C13  5C05              sfts    AC0, T1
  00013C15  C043              mov     AC0, *AR2+
  00013C17  7B000196          add     #1, T2, AR1
  00013C1B  2290              mov     AR1, AC0
  00013C1D  104521            sfts    AC0, #-31, AC1
  00013C20  5290              mov     AR1, hi(AC0)
  00013C22  79666700          mpyk    #6667h, AC0
  00013C26  10052E            sfts    AC0, #-18
  00013C29  2610              sub     AC1, AC0
  00013C2B  100510            sfts    AC0, #16
  00013C2E  1E0A00            mpyk    #0Ah, AC0
  00013C31  2369              || mov T2, AR1
  00013C33  2609              sub     AC0, AR1
  00013C35  129CD0            cmp     AR1 != AR5, TC1
  00013C38  21                || nop
  00013C39  04642C            bcc     loc_13C68, TC1  ; XREF OUT: 0x00013C68:loc_13C68
  00013C3C  F731FFFF002DFA    add     #-1, *(#word_5BF4)  ; XREF OUT: 0x00005BF4:word_5BF4
  00013C43  A931002985        mov     *(#word_530A), AR1  ; XREF OUT: 0x0000530A:word_530A
  00013C48  129844            cmpu    AR1 >= T0, TC1
  00013C4B  21                || nop
  00013C4C  046424            bcc     loc_13C73, TC1  ; XREF OUT: 0x00013C73:loc_13C73
  00013C4F  4A28              b       loc_13C79  ; XREF OUT: 0x00013C79:loc_13C79
loc_13C51:
  ; XREF IN: 0x00013BF2(Code_Near_Jump)
  00013C51  7DFFFF19          and     #0FFFFh, AR1, AC1
  00013C55  90B0              mov     XAR3, AC0
  00013C57  2410              add     AC1, AC0
  00013C59  900C              mov     AC0, XAR4
  00013C5B  F7310001002985    add     #1, *(#word_530A)  ; XREF OUT: 0x0000530A:word_530A
  00013C62  A98D0FC0          mov     *AR4(#0FC0h), AR1
  00013C66  C943              mov     AR1, *AR2+
loc_13C68:
  ; XREF IN: 0x00013C39(Code_Near_Jump)
  00013C68  A931002985        mov     *(#word_530A), AR1  ; XREF OUT: 0x0000530A:word_530A
  00013C6D  129474            cmpu    AR1 < T3, TC1
  00013C70  21                || nop
  00013C71  6364              bcc     loc_13C79, TC1  ; XREF OUT: 0x00013C79:loc_13C79
loc_13C73:
  ; XREF IN: 0x00013C4C(Code_Near_Jump)
  00013C73  E63100002985      mov     #0, *(#word_530A)  ; XREF OUT: 0x0000530A:word_530A
loc_13C79:
  ; XREF IN: 0x00013C4F(Code_Near_Jump), 0x00013C71(Code_Near_Jump), 0x00013BE5(Data_Informational)
  00013C79  4016              add     #1, T2
loc_13C7B:
  ; XREF IN: 0x00013BCF(Code_Near_Jump)
  00013C7B  50D4              popboth XAR5
  00013C7D  5072              pop     T3
  00013C7F  5062              pop     T2
  00013C81  4804              ret
