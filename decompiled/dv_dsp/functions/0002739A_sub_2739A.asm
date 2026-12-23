; ============================================================================
; Function: sub_2739A
; Address:  0x0002739A - 0x00027400 (size=102 bytes, chunks=1)
; Callers (1):
;   <- 0x00022F41 (sub_22EE6) [Code_Near_Call]
; Callees (1):
;   -> 0x0002410F (sub_2410F) [Code_Near_Call]
; ============================================================================

sub_2739A:
  ; XREF IN: 0x00022F41(Code_Near_Call)
  0002739A  3876              psh     T3, T2
  0002739C  50D5              pshboth XAR5
  0002739E  50F5              pshboth XAR7
  000273A0  EC01DE            amar    *AR0, XAR5
  000273A3  3D07              || mov #0, T3
  000273A5  EC21FE            amar    *AR1, XAR7
  000273A8  2346              || mov T0, T2
  000273AA  4EFF              aadd    #-1, SP
loc_273AC:
  ; XREF IN: 0x000273F1(Code_Near_Jump)
  000273AC  A4E3              mov     *AR7+, T0
  000273AE  040433            bcc     loc_273E4, T0 == #0  ; XREF OUT: 0x000273E4:loc_273E4
  000273B1  4692              bclr    SATD
  000273B3  3C68              mov     #6, AR0
  000273B5  3C05              mov     #0, T1
  000273B7  6C02410F          call    sub_2410F  ; XREF OUT: 0x0002410F:sub_2410F
  000273BB  7AFB5D0A          mov     #-4A3h << #16, AC0
  000273BF  5341              || mov T0, hi(AC1)
  000273C1  2610              sub     AC1, AC0
  000273C3  6786              bcc     loc_273D4, T2 == #0  ; XREF OUT: 0x000273D4:loc_273D4
  000273C5  3C49              mov     #4, AR1
  000273C7  127490            cmp     T3 < AR1, TC1
  000273CA  7A02001A          mov     #200h << #16, AC1
  000273CE  9EF4              xccpart !TC1
  000273D0  2610              sub     AC1, AC0
  000273D2  9EF4              xccpart !TC1
loc_273D4:
  ; XREF IN: 0x000273C3(Code_Near_Jump)
  000273D4  3C00              mov     #0, AC0
  000273D6  9EA0              xccpart AC0 < #0
  000273D8  100500            sfts    AC0, #0
  000273DB  4793              || bset SATD
  000273DD  100505            sfts    AC0, #5
  000273E0  BCA1              mov     hi(AC0), *AR5
  000273E2  4A04              b       loc_273E8  ; XREF OUT: 0x000273E8:loc_273E8
loc_273E4:
  ; XREF IN: 0x000273AE(Code_Near_Jump)
  000273E4  FBA17FFF          mov     #7FFFh, *AR5
loc_273E8:
  ; XREF IN: 0x000273E2(Code_Near_Jump)
  000273E8  3C89              mov     #8, AR1
  000273EA  4017              add     #1, T3
  000273EC  127490            cmp     T3 < AR1, TC1
  000273EF  B4A3              amar    *AR5+
  000273F1  0464B8            bcc     loc_273AC, TC1  ; XREF OUT: 0x000273AC:loc_273AC
  000273F4  4E01              aadd    #1, SP
  000273F6  50F4              popboth XAR7
  000273F8  50D4              popboth XAR5
  000273FA  3A76              pop     T3, T2
  000273FC  4692              bclr    SATD
  000273FE  4804              ret
