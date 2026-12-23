; ============================================================================
; Function: sub_1638A
; Address:  0x0001638A - 0x00016413 (size=137 bytes, chunks=1)
; Callers (1):
;   <- 0x00019913 (sub_198D0) [Code_Near_Call]
; Callees (18):
;   -> 0x000161FC (sub_161FC) [Code_Near_Call]
;   -> 0x0001618D (sub_1618D) [Code_Near_Call]
;   -> 0x00016C1E (sub_16C1E) [Code_Near_Call]
;   -> 0x00016C3E (sub_16C3E) [Code_Near_Call]
;   -> 0x00016995 (sub_16995) [Code_Near_Call]
;   -> 0x00014EE6 (sub_14EE6) [Code_Near_Call]
;   -> 0x00011ED0 (sub_11ED0) [Code_Near_Call]
;   -> 0x000122B8 (sub_122B8) [Code_Near_Call]
;   -> 0x00012AEA (sub_12AEA) [Code_Near_Call]
;   -> 0x000140ED (sub_140ED) [Code_Near_Call]
;   -> 0x000138F1 (sub_138F1) [Code_Near_Call]
;   -> 0x0001619A (sub_1619A) [Code_Near_Call]
;   -> 0x000138FE (sub_138FE) [Code_Near_Call]
;   -> 0x0001623F (sub_1623F) [Code_Near_Call]
;   -> 0x00016355 (sub_16355) [Code_Near_Call]
;   -> 0x000138CF (sub_138CF) [Code_Near_Call]
;   -> 0x0001695C (sub_1695C) [Code_Near_Call]
;   -> 0x00014A30 (sub_14A30) [Code_Near_Call]
; ============================================================================

sub_1638A:
  ; XREF IN: 0x00019913(Code_Near_Call)
  0001638A  4EFF              aadd    #-1, SP
  0001638C  46B3              bset    INTM
  0001638E  20                nop
  0001638F  20                nop
  00016390  20                nop
  00016391  20                nop
  00016392  20                nop
  00016393  08FE66            call    sub_161FC  ; XREF OUT: 0x000161FC:sub_161FC
  00016396  6394              bcc     loc_1639F, T0 != #0  ; XREF OUT: 0x0001639F:loc_1639F
  00016398  3C24              mov     #2, T0
  0001639A  08FDF0            call    sub_1618D  ; XREF OUT: 0x0001618D:sub_1618D
  0001639D  4A05              b       loc_163A4  ; XREF OUT: 0x000163A4:loc_163A4
loc_1639F:
  ; XREF IN: 0x00016396(Code_Near_Jump)
  0001639F  3C04              mov     #0, T0
  000163A1  08FDE9            call    sub_1618D  ; XREF OUT: 0x0001618D:sub_1618D
loc_163A4:
  ; XREF IN: 0x0001639D(Code_Near_Jump)
  000163A4  6C016C1E          call    sub_16C1E  ; XREF OUT: 0x00016C1E:sub_16C1E
  000163A8  6C016C3E          call    sub_16C3E  ; XREF OUT: 0x00016C3E:sub_16C3E
  000163AC  6C016995          call    sub_16995  ; XREF OUT: 0x00016995:sub_16995
  000163B0  6C014EE6          call    sub_14EE6  ; XREF OUT: 0x00014EE6:sub_14EE6
  000163B4  6C011ED0          call    sub_11ED0  ; XREF OUT: 0x00011ED0:sub_11ED0
  000163B8  6C0122B8          call    sub_122B8  ; XREF OUT: 0x000122B8:sub_122B8
  000163BC  6C012AEA          call    sub_12AEA  ; XREF OUT: 0x00012AEA:sub_12AEA
  000163C0  6C0140ED          call    sub_140ED  ; XREF OUT: 0x000140ED:sub_140ED
  000163C4  6C0138F1          call    sub_138F1  ; XREF OUT: 0x000138F1:sub_138F1
  000163C8  E63100004A2E      mov     #0, *(#word_945C)  ; XREF OUT: 0x0000945C:word_945C
  000163CE  E63100004A2F      mov     #0, *(#word_945E)  ; XREF OUT: 0x0000945E:word_945E
  000163D4  F0310002004A30    cmp     *(#word_9460) == #2, TC1  ; XREF OUT: 0x00009460:word_9460
  000163DB  66F4              bcc     loc_163EA, !TC1  ; XREF OUT: 0x000163EA:loc_163EA
  000163DD  E63101004A1E      mov     #1, *(#word_943C)  ; XREF OUT: 0x0000943C:word_943C
  000163E3  08FDB4            call    sub_1619A  ; XREF OUT: 0x0001619A:sub_1619A
  000163E6  6C0138FE          call    sub_138FE  ; XREF OUT: 0x000138FE:sub_138FE
loc_163EA:
  ; XREF IN: 0x000163DB(Code_Near_Jump)
  000163EA  46B2              bclr    INTM
  000163EC  F0310001004A30    cmp     *(#word_9460) == #1, TC1  ; XREF OUT: 0x00009460:word_9460
  000163F3  6374              bcc     loc_163FB, !TC1  ; XREF OUT: 0x000163FB:loc_163FB
loc_163F5:
  ; XREF IN: 0x00016411(Code_Near_Jump)
  000163F5  08FE47            call    sub_1623F  ; XREF OUT: 0x0001623F:sub_1623F
  000163F8  08FF5A            call    sub_16355  ; XREF OUT: 0x00016355:sub_16355
loc_163FB:
  ; XREF IN: 0x000163F3(Code_Near_Jump), 0x0001640E(Code_Near_Jump)
  000163FB  6C0138CF          call    sub_138CF  ; XREF OUT: 0x000138CF:sub_138CF
  000163FF  6C01695C          call    sub_1695C  ; XREF OUT: 0x0001695C:sub_1695C
  00016403  6C014A30          call    sub_14A30  ; XREF OUT: 0x00014A30:sub_14A30
  00016407  F0310001004A30    cmp     *(#word_9460) == #1, TC1  ; XREF OUT: 0x00009460:word_9460
  0001640E  0474EA            bcc     loc_163FB, !TC1  ; XREF OUT: 0x000163FB:loc_163FB
  00016411  4A62              b       loc_163F5  ; XREF OUT: 0x000163F5:loc_163F5
