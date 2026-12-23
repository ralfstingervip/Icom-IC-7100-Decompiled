; ============================================================================
; Function: sub_28689
; Address:  0x00028689 - 0x00028756 (size=205 bytes, chunks=1)
; Callers (1):
;   <- 0x000287D8 (sub_28756) [Code_Near_Call]
; Callees (3):
;   -> 0x0002B49E (sub_2B49E) [Code_Near_Call]
;   -> 0x000285CD (sub_285CD) [Code_Near_Call]
;   -> 0x0002B5D4 (sub_2B5D4) [Code_Near_Call]
; ============================================================================

sub_28689:
  ; XREF IN: 0x000287D8(Code_Near_Call)
  00028689  3876              psh     T3, T2
  0002868B  50D5              pshboth XAR5
  0002868D  50E5              pshboth XAR6
  0002868F  50F5              pshboth XAR7
  00028691  4EFA              aadd    #-6, SP
  00028693  EC21DE            amar    *AR1, XAR5
  00028696  5350              || mov T1, hi(AC0)
  00028698  EB0408            mov     AC0, dbl(ST0_55)  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002869B  EC41EE            amar    *AR2, XAR6
  0002869E  ED0408            mov     dbl(ST0_55), AC0  ; XREF OUT: 0x00000004:MMR_ST0_55
  000286A1  3D55              || mov #5, T1
  000286A3  EC01FE            amar    *AR0, XAR7
  000286A6  2346              || mov T0, T2
  000286A8  EB00B5            mov     XAR3, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  000286AB  11053B            || sfts AC0, #-5
  000286AE  6C02B49E          call    sub_2B49E  ; XREF OUT: 0x0002B49E:sub_2B49E
  000286B2  C408              mov     T0, ST3_55  ; XREF OUT: 0x00000008:MMR_ST3_55
  000286B4  20                nop
  000286B5  D30806            mpym    ST3_55, T2, AC0  ; XREF OUT: 0x00000008:MMR_ST3_55
  000286B8  2209              mov     AC0, AR1
  000286BA  ED0408            mov     dbl(ST0_55), AC0  ; XREF OUT: 0x00000004:MMR_ST0_55
  000286BD  5391              || mov AR1, hi(AC1)
  000286BF  2610              sub     AC1, AC0
  000286C1  4407              mov     hi(AC0), T3
  000286C3  04372D            bcc     loc_286F3, T3 <= #0  ; XREF OUT: 0x000286F3:loc_286F3
  000286C6  2249              mov     T0, AR1
  000286C8  3D8A              || mov #8, AR2
  000286CA  1298A0            cmp     AR1 >= AR2, TC1
  000286CD  7B000159          add     #1, AR1, T1
  000286D1  6564              bcc     loc_286DD, TC1  ; XREF OUT: 0x000286DD:loc_286DD
  000286D3  EC31BE00B7D0      amar    *(#word_16FA0), XAR3  ; XREF OUT: 0x00016FA0:word_16FA0
  000286D9  A96B              mov     *AR3(T0), AR1
  000286DB  4A05              b       loc_286E2  ; XREF OUT: 0x000286E2:loc_286E2
loc_286DD:
  ; XREF IN: 0x000286D1(Code_Near_Jump)
  000286DD  A93100B7D7        mov     *(#word_16FAE), AR1  ; XREF OUT: 0x00016FAE:word_16FAE
loc_286E2:
  ; XREF IN: 0x000286DB(Code_Near_Jump)
  000286E2  ED00CF            mov     dbl(IER0), XAR4  ; XREF OUT: 0x00000000:MMR_IER0
  000286E5  ECC1AE            amar    *AR6, XAR2
  000286E8  ECE18E            amar    *AR7, XAR0
  000286EB  ECA1BE            amar    *AR5, XAR3
  000286EE  2374              || mov T3, T0
  000286F0  08FEDA            call    sub_285CD  ; XREF OUT: 0x000285CD:sub_285CD
loc_286F3:
  ; XREF IN: 0x000286C3(Code_Near_Jump)
  000286F3  F708FFFF          add     #-1, ST3_55  ; XREF OUT: 0x00000008:MMR_ST3_55
  000286F7  A908              mov     ST3_55, AR1  ; XREF OUT: 0x00000008:MMR_ST3_55
  000286F9  04293A            bcc     loc_28736, AR1 < #0  ; XREF OUT: 0x00028736:loc_28736
  000286FC  3C8A              mov     #8, AR2
  000286FE  1298A0            cmp     AR1 >= AR2, TC1
  00028701  7B000159          add     #1, AR1, T1
  00028705  6664              bcc     loc_28713, TC1  ; XREF OUT: 0x00028713:loc_28713
  00028707  2294              mov     AR1, T0
  00028709  EC31BE00B7D0      amar    *(#word_16FA0), XAR3  ; XREF OUT: 0x00016FA0:word_16FA0
  0002870F  A96B              mov     *AR3(T0), AR1
  00028711  4A05              b       loc_28718  ; XREF OUT: 0x00028718:loc_28718
loc_28713:
  ; XREF IN: 0x00028705(Code_Near_Jump)
  00028713  A93100B7D7        mov     *(#word_16FAE), AR1  ; XREF OUT: 0x00016FAE:word_16FAE
loc_28718:
  ; XREF IN: 0x00028711(Code_Near_Jump)
  00028718  1470E0            aadd    T3, AR6
  0002871B  1570D8            || aadd T3, AR5
  0002871E  ECE18E            amar    *AR7, XAR0
  00028721  ED00CF            mov     dbl(IER0), XAR4  ; XREF OUT: 0x00000000:MMR_IER0
  00028724  ECA1BE            amar    *AR5, XAR3
  00028727  ECC1AE            amar    *AR6, XAR2
  0002872A  2364              || mov T2, T0
  0002872C  147080            aadd    T3, AR0
  0002872F  2774              || sub T3, T0
  00028731  08FE99            call    sub_285CD  ; XREF OUT: 0x000285CD:sub_285CD
  00028734  4A14              b       loc_2874A  ; XREF OUT: 0x0002874A:loc_2874A
loc_28736:
  ; XREF IN: 0x000286F9(Code_Near_Jump)
  00028736  1470D0            aadd    T3, AR5
  00028739  ECE18E            amar    *AR7, XAR0
  0002873C  ECA19E            amar    *AR5, XAR1
  0002873F  2364              || mov T2, T0
  00028741  147080            aadd    T3, AR0
  00028744  2774              || sub T3, T0
  00028746  6C02B5D4          call    sub_2B5D4  ; XREF OUT: 0x0002B5D4:sub_2B5D4
loc_2874A:
  ; XREF IN: 0x00028734(Code_Near_Jump)
  0002874A  4E06              aadd    #6, SP
  0002874C  50F4              popboth XAR7
  0002874E  50E4              popboth XAR6
  00028750  50D4              popboth XAR5
  00028752  3A76              pop     T3, T2
  00028754  4804              ret
