; ============================================================================
; Function: sub_2931F
; Address:  0x0002931F - 0x000293A1 (size=130 bytes, chunks=1)
; Callers (4):
;   <- 0x00029C39 (sub_29BCB) [Code_Near_Call]
;   <- 0x00029C5A (sub_29BCB) [Code_Near_Call]
;   <- 0x00029CB3 (sub_29BCB) [Code_Near_Call]
;   <- 0x0002B391 (sub_2B371) [Code_Near_Call]
; Callees (3):
;   -> 0x0002B5E8 (sub_2B5E8) [Code_Near_Call]
;   -> 0x0002B5D4 (sub_2B5D4) [Code_Near_Call]
;   -> 0x00029252 (sub_29252) [Code_Near_Call]
; ============================================================================

sub_2931F:
  ; XREF IN: 0x00029C39(Code_Near_Call), 0x00029C5A(Code_Near_Call), 0x00029CB3(Code_Near_Call), 0x0002B391(Code_Near_Call)
  0002931F  3876              psh     T3, T2
  00029321  50D5              pshboth XAR5
  00029323  50E5              pshboth XAR6
  00029325  50F5              pshboth XAR7
  00029327  4EFC              aadd    #-4, SP
  00029329  EC21DE            amar    *AR1, XAR5
  0002932C  EC01FE            amar    *AR0, XAR7
  0002932F  23A7              || mov AR2, T3
  00029331  ED14EF            mov     dbl(AC0G), XAR6  ; XREF OUT: 0x00000014:MMR_AC0G
  00029334  CB06              mov     AR3, ST1_55  ; XREF OUT: 0x00000006:MMR_ST1_55
  00029336  2356              || mov T1, T2
  00029338  C404              mov     T0, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002933A  136870            || cmp T2 >= T3, TC1
  0002933D  EB00C5            mov     XAR4, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00029340  046411            bcc     loc_29354, TC1  ; XREF OUT: 0x00029354:loc_29354
  00029343  2275              mov     T3, T1
  00029345  2665              sub     T2, T1
  00029347  3C10              mov     #1, AC0
  00029349  5C05              sfts    AC0, T1
  0002934B  2205              mov     AC0, T1
  0002934D  D30605            mpym    ST1_55, T1, AC0  ; XREF OUT: 0x00000006:MMR_ST1_55
  00029350  C006              mov     AC0, ST1_55  ; XREF OUT: 0x00000006:MMR_ST1_55
  00029352  2267              mov     T2, T3
loc_29354:
  ; XREF IN: 0x00029340(Code_Near_Jump)
  00029354  ECC18E            amar    *AR6, XAR0
  00029357  2374              || mov T3, T0
  00029359  6C02B5E8          call    sub_2B5E8  ; XREF OUT: 0x0002B5E8:sub_2B5E8
  0002935D  2676              sub     T3, T2
  0002935F  5240              mov     T0, hi(AC0)
  00029361  041616            bcc     loc_2937A, T2 != #0  ; XREF OUT: 0x0002937A:loc_2937A
  00029364  D30600            mpym    ST1_55, AC0  ; XREF OUT: 0x00000006:MMR_ST1_55
  00029367  2209              mov     AC0, AR1
  00029369  ECE18E            amar    *AR7, XAR0
  0002936C  8A04D41890        mov     ST0_55, T0  ; XREF OUT: 0x00000004:MMR_ST0_55
  00029371  ECA19E            amar    *AR5, XAR1
  00029374  6C02B5D4          call    sub_2B5D4  ; XREF OUT: 0x0002B5D4:sub_2B5D4
  00029378  4A1B              b       loc_29395  ; XREF OUT: 0x00029395:loc_29395
loc_2937A:
  ; XREF IN: 0x00029361(Code_Near_Jump)
  0002937A  D30600            mpym    ST1_55, AC0  ; XREF OUT: 0x00000006:MMR_ST1_55
  0002937D  2209              mov     AC0, AR1
  0002937F  ED00AF            mov     dbl(IER0), XAR2  ; XREF OUT: 0x00000000:MMR_IER0
  00029382  ECC1BE            amar    *AR6, XAR3
  00029385  ECE18E            amar    *AR7, XAR0
  00029388  8A04D41890        mov     ST0_55, T0  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002938D  ECA19E            amar    *AR5, XAR1
  00029390  2365              || mov T2, T1
  00029392  08FEBD            call    sub_29252  ; XREF OUT: 0x00029252:sub_29252
loc_29395:
  ; XREF IN: 0x00029378(Code_Near_Jump)
  00029395  4E04              aadd    #4, SP
  00029397  50F4              popboth XAR7
  00029399  50E4              popboth XAR6
  0002939B  50D4              popboth XAR5
  0002939D  3A76              pop     T3, T2
  0002939F  4804              ret
