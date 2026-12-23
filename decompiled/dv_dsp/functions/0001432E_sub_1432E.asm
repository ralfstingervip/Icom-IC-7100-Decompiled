; ============================================================================
; Function: sub_1432E
; Address:  0x0001432E - 0x000143A1 (size=115 bytes, chunks=1)
; Callers (2):
;   <- 0x000122A8 (sub_1228B) [Code_Near_Call]
;   <- 0x000157D9 (sub_157BB) [Code_Near_Call]
; Callees (6):
;   -> 0x00016D03 (sub_16D03) [Code_Near_Call]
;   -> 0x00016D94 (sub_16D94) [Code_Near_Call]
;   -> 0x000142E0 (sub_142E0) [Code_Near_Call]
;   -> 0x000142FA (sub_142FA) [Code_Near_Call]
;   -> 0x00014314 (sub_14314) [Code_Near_Call]
;   -> 0x0001414E (sub_1414E) [Code_Near_Call]
; ============================================================================

sub_1432E:
  ; XREF IN: 0x000122A8(Code_Near_Call), 0x000157D9(Code_Near_Call)
  0001432E  50D5              pshboth XAR5
  00014330  A931002DF7        mov     *(#word_5BEE), AR1  ; XREF OUT: 0x00005BEE:word_5BEE
  00014335  041965            bcc     loc_1439D, AR1 != #0  ; XREF OUT: 0x0001439D:loc_1439D
  00014338  EC31DE001924      amar    *(#word_3248), XAR5  ; XREF OUT: 0x00003248:word_3248
  0001433E  3C14              mov     #1, T0
  00014340  ECA18E            amar    *AR5, XAR0
  00014343  3D15              || mov #1, T1
  00014345  6C016D03          call    sub_16D03  ; XREF OUT: 0x00016D03:sub_16D03
  00014349  ECA18E            amar    *AR5, XAR0
  0001434C  3D14              || mov #1, T0
  0001434E  B40F0BE2          amar    *+AR0(#0BE2h)
  00014352  6C016D94          call    sub_16D94  ; XREF OUT: 0x00016D94:sub_16D94
  00014356  ECA1BE            amar    *AR5, XAR3
  00014359  EC61AE            amar    *AR3, XAR2
  0001435C  B44F12E9          amar    *+AR2(#12E9h)
  00014360  4CF3              rpt     #0F3h
  00014362  E64300            mov     #0, *AR2+
  00014365  B46F0FC0          amar    *+AR3(#0FC0h)
  00014369  4CA1              rpt     #0A1h
  0001436B  E66300            mov     #0, *AR3+
  0001436E  FB311840002DF6    mov     #1840h, *(#word_5BEC)  ; XREF OUT: 0x00005BEC:word_5BEC
  00014375  E6310F002DFA      mov     #0Fh, *(#word_5BF4)  ; XREF OUT: 0x00005BF4:word_5BF4
  0001437B  DC3100002D01      btst    #0, *(#word_5A02), TC1  ; XREF OUT: 0x00005A02:word_5A02
  00014381  64F4              bcc     loc_1438C, !TC1  ; XREF OUT: 0x0001438C:loc_1438C
  00014383  08FF5A            call    sub_142E0  ; XREF OUT: 0x000142E0:sub_142E0
  00014386  08FF71            call    sub_142FA  ; XREF OUT: 0x000142FA:sub_142FA
  00014389  08FF88            call    sub_14314  ; XREF OUT: 0x00014314:sub_14314
loc_1438C:
  ; XREF IN: 0x00014381(Code_Near_Jump)
  0001438C  3C04              mov     #0, T0
  0001438E  08FDBD            call    sub_1414E  ; XREF OUT: 0x0001414E:sub_1414E
  00014391  E63100002DF8      mov     #0, *(#word_5BF0)  ; XREF OUT: 0x00005BF0:word_5BF0
  00014397  E63101002DF7      mov     #1, *(#word_5BEE)  ; XREF OUT: 0x00005BEE:word_5BEE
loc_1439D:
  ; XREF IN: 0x00014335(Code_Near_Jump)
  0001439D  50D4              popboth XAR5
  0001439F  4804              ret
