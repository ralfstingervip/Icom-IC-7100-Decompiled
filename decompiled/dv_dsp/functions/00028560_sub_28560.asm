; ============================================================================
; Function: sub_28560
; Address:  0x00028560 - 0x000285CD (size=109 bytes, chunks=1)
; Callers (1):
;   <- 0x000230AA (sub_22FE6) [Code_Near_Call]
; Callees (2):
;   -> 0x0002839E (sub_2839E) [Code_Near_Call]
;   -> 0x0002AFD2 (sub_2AFD2) [Code_Near_Call]
; ============================================================================

sub_28560:
  ; XREF IN: 0x000230AA(Code_Near_Call)
  00028560  3876              psh     T3, T2
  00028562  50D5              pshboth XAR5
  00028564  50E5              pshboth XAR6
  00028566  50F5              pshboth XAR7
  00028568  EC21FE            amar    *AR1, XAR7
  0002856B  4EFE              aadd    #-2, SP
  0002856D  EC01DE            amar    *AR0, XAR5
  00028570  3D19              || mov #1, AR1
  00028572  EB0008            mov     AC0, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00028575  134090            || cmp T0 == AR1, TC1
  00028578  A710              mov     AC0L, T3  ; XREF OUT: 0x00000010:MMR_AC0L
  0002857A  2356              || mov T1, T2
  0002857C  046416            bcc     loc_28595, TC1  ; XREF OUT: 0x00028595:loc_28595
  0002857F  7C000756          sub     #7, T2, T1
  00028583  76004008          mov     #40h, AC0
  00028587  5C05              sfts    AC0, T1
  00028589  3C00              mov     #0, AC0
  0002858B  230E              || mov AC0, AR6
  0002858D  EBE108            mov     AC0, dbl(*AR7)
  00028590  EBA108            mov     AC0, dbl(*AR5)
  00028593  4A2A              b       loc_285BF  ; XREF OUT: 0x000285BF:loc_285BF
loc_28595:
  ; XREF IN: 0x0002857C(Code_Near_Jump)
  00028595  EC418E            amar    *AR2, XAR0
  00028598  ED0008            mov     dbl(IER0), AC0  ; XREF OUT: 0x00000000:MMR_IER0
  0002859B  EC619E            amar    *AR3, XAR1
  0002859E  2364              || mov T2, T0
  000285A0  EC81AE            amar    *AR4, XAR2
  000285A3  2375              || mov T3, T1
  000285A5  08FDF6            call    sub_2839E  ; XREF OUT: 0x0002839E:sub_2839E
  000285A8  220E              mov     AC0, AR6
  000285AA  2265              mov     T2, T1
  000285AC  ED0008            mov     dbl(IER0), AC0  ; XREF OUT: 0x00000000:MMR_IER0
  000285AF  3D14              || mov #1, T0
  000285B1  ECE19E            amar    *AR7, XAR1
  000285B4  237A              || mov T3, AR2
  000285B6  ECA18E            amar    *AR5, XAR0
  000285B9  23EB              || mov AR6, AR3
  000285BB  6C02AFD2          call    sub_2AFD2  ; XREF OUT: 0x0002AFD2:sub_2AFD2
loc_285BF:
  ; XREF IN: 0x00028593(Code_Near_Jump)
  000285BF  4E02              aadd    #2, SP
  000285C1  50F4              popboth XAR7
  000285C3  23E4              || mov AR6, T0
  000285C5  50E4              popboth XAR6
  000285C7  50D4              popboth XAR5
  000285C9  3A76              pop     T3, T2
  000285CB  4804              ret
