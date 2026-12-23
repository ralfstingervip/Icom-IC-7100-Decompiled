; ============================================================================
; Function: sub_2B303
; Address:  0x0002B303 - 0x0002B371 (size=110 bytes, chunks=1)
; Callers (2):
;   <- 0x00022C3A (sub_22BEB) [Code_Near_Call]
;   <- 0x000230ED (sub_22FE6) [Code_Near_Call]
; Callees (1):
;   -> 0x000294E6 (sub_294E6) [Code_Near_Call]
; ============================================================================

sub_2B303:
  ; XREF IN: 0x00022C3A(Code_Near_Call), 0x000230ED(Code_Near_Call)
  0002B303  3876              psh     T3, T2
  0002B305  50D5              pshboth XAR5
  0002B307  2256              mov     T1, T2
  0002B309  2245              mov     T0, T1
  0002B30B  EC41DE            amar    *AR2, XAR5
  0002B30E  236A              || mov T2, AR2
  0002B310  7C000665          sub     #6, T1, T2
  0002B314  76003E08          mov     #3Eh, AC0
  0002B318  5C09              sfts    AC0, T2
  0002B31A  2207              mov     AC0, T3
  0002B31C  EC21CE            amar    *AR1, XAR4
  0002B31F  13B470            || cmp AR3 < T3, TC1
  0002B322  ECA19E            amar    *AR5, XAR1
  0002B325  046437            bcc     loc_2B35F, TC1  ; XREF OUT: 0x0002B35F:loc_2B35F
  0002B328  220A              mov     AC0, AR2
  0002B32A  12B0A0            cmp     AR3 == AR2, TC1
  0002B32D  04641F            bcc     loc_2B34F, TC1  ; XREF OUT: 0x0002B34F:loc_2B34F
  0002B330  76003F08          mov     #3Fh, AC0
  0002B334  5C09              sfts    AC0, T2
  0002B336  220A              mov     AC0, AR2
  0002B338  12B0A0            cmp     AR3 == AR2, TC1
  0002B33B  3D04              || mov #0, T0
  0002B33D  E60100            mov     #0, *AR0
  0002B340  9EF4              xccpart !TC1
  0002B342  E60103            mov     #3, *AR0
  0002B345  9EE4              xccpart TC1
  0002B347  E68100            mov     #0, *AR4
  0002B34A  E62100            mov     #0, *AR1
  0002B34D  4A1C              b       loc_2B36B  ; XREF OUT: 0x0002B36B:loc_2B36B
loc_2B34F:
  ; XREF IN: 0x0002B32D(Code_Near_Jump)
  0002B34F  FB814000          mov     #4000h, *AR4
  0002B353  E60102            mov     #2, *AR0
  0002B356  76601448          mov     #6014h, T0
  0002B35A  E6210E            mov     #0Eh, *AR1
  0002B35D  4A0C              b       loc_2B36B  ; XREF OUT: 0x0002B36B:loc_2B36B
loc_2B35F:
  ; XREF IN: 0x0002B325(Code_Near_Jump)
  0002B35F  E60101            mov     #1, *AR0
  0002B362  EC818E            amar    *AR4, XAR0
  0002B365  23B4              || mov AR3, T0
  0002B367  6C0294E6          call    sub_294E6  ; XREF OUT: 0x000294E6:sub_294E6
loc_2B36B:
  ; XREF IN: 0x0002B34D(Code_Near_Jump), 0x0002B35D(Code_Near_Jump)
  0002B36B  50D4              popboth XAR5
  0002B36D  3A76              pop     T3, T2
  0002B36F  4804              ret
