; ============================================================================
; Function: sub_24778
; Address:  0x00024778 - 0x00024802 (size=138 bytes, chunks=1)
; Callers (2):
;   <- 0x000248C0 (sub_24804) [Code_Near_Call]
;   <- 0x00024928 (sub_24804) [Code_Near_Call]
; Callees (2):
;   -> 0x00024488 (sub_24488) [Code_Near_Call]
;   -> 0x00024585 (sub_24585) [Code_Near_Call]
; ============================================================================

sub_24778:
  ; XREF IN: 0x000248C0(Code_Near_Call), 0x00024928(Code_Near_Call)
  00024778  3876              psh     T3, T2
  0002477A  50D5              pshboth XAR5
  0002477C  4EFE              aadd    #-2, SP
  0002477E  A02D009A          mov     *AR1(#9Ah), AC0
  00024782  D62D00009B        add     *AR1(#9Bh), AC0
  00024787  10450F            sfts    AC0, #15, AC1
  0002478A  EC01DE            amar    *AR0, XAR5
  0002478D  1B0001            || or #0, AC1, AC0
  00024790  043410            bcc     loc_247A3, T0 <= #0  ; XREF OUT: 0x000247A3:loc_247A3
  00024793  B02D0089          mov     *AR1(#89h) << #16, AC0
  00024797  10553F            sfts    AC1, #-1
  0002479A  DE2D040091        add     *AR1(#91h) << #16, AC0
  0002479F  2610              sub     AC1, AC0
  000247A1  4450              sfts    AC0, #1
loc_247A3:
  ; XREF IN: 0x00024790(Code_Near_Jump)
  000247A3  7A12001A          mov     #1200h << #16, AC1
  000247A7  2610              sub     AC1, AC0
  000247A9  045044            bcc     loc_247F0, AC0 >= #0  ; XREF OUT: 0x000247F0:loc_247F0
  000247AC  7AAAC01A          mov     #-5540h << #16, AC1
  000247B0  100510            sfts    AC0, #16
  000247B3  4505              || mov hi(AC0), T1
  000247B5  105700            sftl    AC1, #0
  000247B8  100700            sftl    AC0, #0
  000247BB  7902AB00          mpyk    #2ABh, AC0
  000247BF  100536            sfts    AC0, #-10
  000247C2  5614              mac     AC1, T1, AC0, AC0
  000247C4  EC008E            amar    IER0, XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  000247C7  110537            || sfts AC0, #-9
  000247CA  6C024488          call    sub_24488  ; XREF OUT: 0x00024488:sub_24488
  000247CE  100910            mant    AC0, AC0
  000247D1  D60065            add     IER0, T1, T2  ; XREF OUT: 0x00000000:MMR_IER0
  000247D4  4404              mov     hi(AC0), T0
  000247D6  2265              mov     T2, T1
  000247D8  3F69              || mov #-6, AR1
  000247DA  7651EB88          mov     #51EBh, AR0
  000247DE  4507              || mov hi(AC0), T3
  000247E0  6C024585          call    sub_24585  ; XREF OUT: 0x00024585:sub_24585
  000247E4  3E66              mov     #-6, T2
  000247E6  9E94              xccpart T0 != #0
  000247E8  7651EB78          mov     #51EBh, T3
  000247EC  9E94              xccpart T0 != #0
  000247EE  4A06              b       loc_247F6  ; XREF OUT: 0x000247F6:loc_247F6
loc_247F0:
  ; XREF IN: 0x000247A9(Code_Near_Jump)
  000247F0  3C16              mov     #1, T2
  000247F2  76400078          mov     #4000h, T3
loc_247F6:
  ; XREF IN: 0x000247EE(Code_Near_Jump)
  000247F6  C7A1              mov     T3, *AR5
  000247F8  2264              mov     T2, T0
  000247FA  4E02              aadd    #2, SP
  000247FC  50D4              popboth XAR5
  000247FE  3A76              pop     T3, T2
  00024800  4804              ret
