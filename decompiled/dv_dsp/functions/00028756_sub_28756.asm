; ============================================================================
; Function: sub_28756
; Address:  0x00028756 - 0x000287E7 (size=145 bytes, chunks=1)
; Callers (4):
;   <- 0x00026B87 (sub_26B22) [Code_Near_Call]
;   <- 0x00026C7C (sub_26BD1) [Code_Near_Call]
;   <- 0x00026C9A (sub_26BD1) [Code_Near_Call]
;   <- 0x0002AEA6 (sub_2AE60) [Code_Near_Call]
; Callees (4):
;   -> 0x0002B3CB (sub_2B3CB) [Code_Near_Call]
;   -> 0x0002B60B (sub_2B60B) [Code_Near_Call]
;   -> 0x0002B5D4 (sub_2B5D4) [Code_Near_Call]
;   -> 0x00028689 (sub_28689) [Code_Near_Call]
; ============================================================================

sub_28756:
  ; XREF IN: 0x00026B87(Code_Near_Call), 0x00026C7C(Code_Near_Call), 0x00026C9A(Code_Near_Call), 0x0002AEA6(Code_Near_Call)
  00028756  3876              psh     T3, T2
  00028758  50D5              pshboth XAR5
  0002875A  50E5              pshboth XAR6
  0002875C  50F5              pshboth XAR7
  0002875E  4EFA              aadd    #-6, SP
  00028760  EC21DE            amar    *AR1, XAR5
  00028763  EC01FE            amar    *AR0, XAR7
  00028766  CB06              mov     AR3, ST1_55  ; XREF OUT: 0x00000006:MMR_ST1_55
  00028768  2357              || mov T1, T3
  0002876A  C404              mov     T0, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002876C  23A6              || mov AR2, T2
  0002876E  EB00C5            mov     XAR4, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00028771  137860            || cmp T3 >= T2, TC1
  00028774  ED18EF            mov     dbl(AC1H), XAR6  ; XREF OUT: 0x00000018:MMR_AC1H
  00028777  67E4              bcc     loc_28788, TC1  ; XREF OUT: 0x00028788:loc_28788
  00028779  2676              sub     T3, T2
  0002877B  3C10              mov     #1, AC0
  0002877D  5C09              sfts    AC0, T2
  0002877F  2205              mov     AC0, T1
  00028781  D30605            mpym    ST1_55, T1, AC0  ; XREF OUT: 0x00000006:MMR_ST1_55
  00028784  C006              mov     AC0, ST1_55  ; XREF OUT: 0x00000006:MMR_ST1_55
  00028786  2276              mov     T3, T2
loc_28788:
  ; XREF IN: 0x00028777(Code_Near_Jump)
  00028788  3C10              mov     #1, AC0
  0002878A  5C09              sfts    AC0, T2
  0002878C  AA06              mov     ST1_55, AR2  ; XREF OUT: 0x00000006:MMR_ST1_55
  0002878E  2305              || mov AC0, T1
  00028790  6C02B3CB          call    sub_2B3CB  ; XREF OUT: 0x0002B3CB:sub_2B3CB
  00028794  C408              mov     T0, ST3_55  ; XREF OUT: 0x00000008:MMR_ST3_55
  00028796  ECC18E            amar    *AR6, XAR0
  00028799  A508              mov     ST3_55, T1  ; XREF OUT: 0x00000008:MMR_ST3_55
  0002879B  2364              || mov T2, T0
  0002879D  6C02B60B          call    sub_2B60B  ; XREF OUT: 0x0002B60B:sub_2B60B
  000287A1  2667              sub     T2, T3
  000287A3  041718            bcc     loc_287BE, T3 != #0  ; XREF OUT: 0x000287BE:loc_287BE
  000287A6  B008              mov     ST3_55 << #16, AC0  ; XREF OUT: 0x00000008:MMR_ST3_55
  000287A8  D30600            mpym    ST1_55, AC0  ; XREF OUT: 0x00000006:MMR_ST1_55
  000287AB  2209              mov     AC0, AR1
  000287AD  ECE18E            amar    *AR7, XAR0
  000287B0  8A04D41890        mov     ST0_55, T0  ; XREF OUT: 0x00000004:MMR_ST0_55
  000287B5  ECA19E            amar    *AR5, XAR1
  000287B8  6C02B5D4          call    sub_2B5D4  ; XREF OUT: 0x0002B5D4:sub_2B5D4
  000287BC  4A1D              b       loc_287DB  ; XREF OUT: 0x000287DB:loc_287DB
loc_287BE:
  ; XREF IN: 0x000287A3(Code_Near_Jump)
  000287BE  B008              mov     ST3_55 << #16, AC0  ; XREF OUT: 0x00000008:MMR_ST3_55
  000287C0  D30600            mpym    ST1_55, AC0  ; XREF OUT: 0x00000006:MMR_ST1_55
  000287C3  2209              mov     AC0, AR1
  000287C5  ED00AF            mov     dbl(IER0), XAR2  ; XREF OUT: 0x00000000:MMR_IER0
  000287C8  ECC1BE            amar    *AR6, XAR3
  000287CB  ECE18E            amar    *AR7, XAR0
  000287CE  8A04D41890        mov     ST0_55, T0  ; XREF OUT: 0x00000004:MMR_ST0_55
  000287D3  ECA19E            amar    *AR5, XAR1
  000287D6  2375              || mov T3, T1
  000287D8  08FEAE            call    sub_28689  ; XREF OUT: 0x00028689:sub_28689
loc_287DB:
  ; XREF IN: 0x000287BC(Code_Near_Jump)
  000287DB  4E06              aadd    #6, SP
  000287DD  50F4              popboth XAR7
  000287DF  50E4              popboth XAR6
  000287E1  50D4              popboth XAR5
  000287E3  3A76              pop     T3, T2
  000287E5  4804              ret
