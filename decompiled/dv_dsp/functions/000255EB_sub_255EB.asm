; ============================================================================
; Function: sub_255EB
; Address:  0x000255EB - 0x00025629 (size=62 bytes, chunks=1)
; Callers (2):
;   <- 0x000257C8 (sub_2577F) [Code_Near_Call]
;   <- 0x000257FA (sub_2577F) [Code_Near_Call]
; Callees (1):
;   -> 0x00028272 (sub_28272) [Code_Near_Call]
; ============================================================================

sub_255EB:
  ; XREF IN: 0x000257C8(Code_Near_Call), 0x000257FA(Code_Near_Call)
  000255EB  5066              psh     T2
  000255ED  50D5              pshboth XAR5
  000255EF  50E5              pshboth XAR6
  000255F1  50F5              pshboth XAR7
  000255F3  4EFF              aadd    #-1, SP
  000255F5  EC01DE            amar    *AR0, XAR5
  000255F8  EC41EE            amar    *AR2, XAR6
  000255FB  EC21FE            amar    *AR1, XAR7
  000255FE  ECC18E            amar    *AR6, XAR0
  00025601  2346              || mov T0, T2
  00025603  6C028272          call    sub_28272  ; XREF OUT: 0x00028272:sub_28272
  00025607  043613            bcc     loc_2561D, T2 <= #0  ; XREF OUT: 0x0002561D:loc_2561D
  0002560A  7C000196          sub     #1, T2, AR1
  0002560E  529E              mov     AR1, BRC0
  00025610  4A88              rptblocal loc_2561A  ; XREF OUT: 0x0002561A:loc_2561A
  00025612  D8C354            sub     T0, *AR6+, T1
  00025615  EDE308            mov     dbl(*AR7+), AC0
  00025618  5C05              sfts    AC0, T1
loc_2561A:
  ; XREF IN: 0x00025610(Data_Informational)
  0002561A  EBA308            mov     AC0, dbl(*AR5+)
loc_2561D:
  ; XREF IN: 0x00025607(Code_Near_Jump)
  0002561D  4E01              aadd    #1, SP
  0002561F  50F4              popboth XAR7
  00025621  50E4              popboth XAR6
  00025623  50D4              popboth XAR5
  00025625  5062              pop     T2
  00025627  4804              ret
