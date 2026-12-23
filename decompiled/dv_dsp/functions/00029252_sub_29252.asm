; ============================================================================
; Function: sub_29252
; Address:  0x00029252 - 0x0002931F (size=205 bytes, chunks=1)
; Callers (1):
;   <- 0x00029392 (sub_2931F) [Code_Near_Call]
; Callees (3):
;   -> 0x0002B49E (sub_2B49E) [Code_Near_Call]
;   -> 0x000291D3 (sub_291D3) [Code_Near_Call]
;   -> 0x0002B5D4 (sub_2B5D4) [Code_Near_Call]
; ============================================================================

sub_29252:
  ; XREF IN: 0x00029392(Code_Near_Call)
  00029252  3876              psh     T3, T2
  00029254  50D5              pshboth XAR5
  00029256  50E5              pshboth XAR6
  00029258  50F5              pshboth XAR7
  0002925A  4EFA              aadd    #-6, SP
  0002925C  EC21DE            amar    *AR1, XAR5
  0002925F  5350              || mov T1, hi(AC0)
  00029261  EB0408            mov     AC0, dbl(ST0_55)  ; XREF OUT: 0x00000004:MMR_ST0_55
  00029264  EC41EE            amar    *AR2, XAR6
  00029267  ED0408            mov     dbl(ST0_55), AC0  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002926A  3D55              || mov #5, T1
  0002926C  EC01FE            amar    *AR0, XAR7
  0002926F  2346              || mov T0, T2
  00029271  EB00B5            mov     XAR3, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00029274  11053B            || sfts AC0, #-5
  00029277  6C02B49E          call    sub_2B49E  ; XREF OUT: 0x0002B49E:sub_2B49E
  0002927B  C408              mov     T0, ST3_55  ; XREF OUT: 0x00000008:MMR_ST3_55
  0002927D  20                nop
  0002927E  D30806            mpym    ST3_55, T2, AC0  ; XREF OUT: 0x00000008:MMR_ST3_55
  00029281  2209              mov     AC0, AR1
  00029283  ED0408            mov     dbl(ST0_55), AC0  ; XREF OUT: 0x00000004:MMR_ST0_55
  00029286  5391              || mov AR1, hi(AC1)
  00029288  2610              sub     AC1, AC0
  0002928A  4407              mov     hi(AC0), T3
  0002928C  04372D            bcc     loc_292BC, T3 <= #0  ; XREF OUT: 0x000292BC:loc_292BC
  0002928F  2249              mov     T0, AR1
  00029291  3D8A              || mov #8, AR2
  00029293  1298A0            cmp     AR1 >= AR2, TC1
  00029296  7B000159          add     #1, AR1, T1
  0002929A  6564              bcc     loc_292A6, TC1  ; XREF OUT: 0x000292A6:loc_292A6
  0002929C  EC31BE00B7D0      amar    *(#word_16FA0), XAR3  ; XREF OUT: 0x00016FA0:word_16FA0
  000292A2  A96B              mov     *AR3(T0), AR1
  000292A4  4A05              b       loc_292AB  ; XREF OUT: 0x000292AB:loc_292AB
loc_292A6:
  ; XREF IN: 0x0002929A(Code_Near_Jump)
  000292A6  A93100B7D7        mov     *(#word_16FAE), AR1  ; XREF OUT: 0x00016FAE:word_16FAE
loc_292AB:
  ; XREF IN: 0x000292A4(Code_Near_Jump)
  000292AB  ED00CF            mov     dbl(IER0), XAR4  ; XREF OUT: 0x00000000:MMR_IER0
  000292AE  ECC1AE            amar    *AR6, XAR2
  000292B1  ECE18E            amar    *AR7, XAR0
  000292B4  ECA1BE            amar    *AR5, XAR3
  000292B7  2374              || mov T3, T0
  000292B9  08FF17            call    sub_291D3  ; XREF OUT: 0x000291D3:sub_291D3
loc_292BC:
  ; XREF IN: 0x0002928C(Code_Near_Jump)
  000292BC  F708FFFF          add     #-1, ST3_55  ; XREF OUT: 0x00000008:MMR_ST3_55
  000292C0  A908              mov     ST3_55, AR1  ; XREF OUT: 0x00000008:MMR_ST3_55
  000292C2  04293A            bcc     loc_292FF, AR1 < #0  ; XREF OUT: 0x000292FF:loc_292FF
  000292C5  3C8A              mov     #8, AR2
  000292C7  1298A0            cmp     AR1 >= AR2, TC1
  000292CA  7B000159          add     #1, AR1, T1
  000292CE  6664              bcc     loc_292DC, TC1  ; XREF OUT: 0x000292DC:loc_292DC
  000292D0  2294              mov     AR1, T0
  000292D2  EC31BE00B7D0      amar    *(#word_16FA0), XAR3  ; XREF OUT: 0x00016FA0:word_16FA0
  000292D8  A96B              mov     *AR3(T0), AR1
  000292DA  4A05              b       loc_292E1  ; XREF OUT: 0x000292E1:loc_292E1
loc_292DC:
  ; XREF IN: 0x000292CE(Code_Near_Jump)
  000292DC  A93100B7D7        mov     *(#word_16FAE), AR1  ; XREF OUT: 0x00016FAE:word_16FAE
loc_292E1:
  ; XREF IN: 0x000292DA(Code_Near_Jump)
  000292E1  1470E0            aadd    T3, AR6
  000292E4  1570D8            || aadd T3, AR5
  000292E7  ECE18E            amar    *AR7, XAR0
  000292EA  ED00CF            mov     dbl(IER0), XAR4  ; XREF OUT: 0x00000000:MMR_IER0
  000292ED  ECA1BE            amar    *AR5, XAR3
  000292F0  ECC1AE            amar    *AR6, XAR2
  000292F3  2364              || mov T2, T0
  000292F5  147080            aadd    T3, AR0
  000292F8  2774              || sub T3, T0
  000292FA  08FED6            call    sub_291D3  ; XREF OUT: 0x000291D3:sub_291D3
  000292FD  4A14              b       loc_29313  ; XREF OUT: 0x00029313:loc_29313
loc_292FF:
  ; XREF IN: 0x000292C2(Code_Near_Jump)
  000292FF  1470D0            aadd    T3, AR5
  00029302  ECE18E            amar    *AR7, XAR0
  00029305  ECA19E            amar    *AR5, XAR1
  00029308  2364              || mov T2, T0
  0002930A  147080            aadd    T3, AR0
  0002930D  2774              || sub T3, T0
  0002930F  6C02B5D4          call    sub_2B5D4  ; XREF OUT: 0x0002B5D4:sub_2B5D4
loc_29313:
  ; XREF IN: 0x000292FD(Code_Near_Jump)
  00029313  4E06              aadd    #6, SP
  00029315  50F4              popboth XAR7
  00029317  50E4              popboth XAR6
  00029319  50D4              popboth XAR5
  0002931B  3A76              pop     T3, T2
  0002931D  4804              ret
