; ============================================================================
; Function: sub_2772B
; Address:  0x0002772B - 0x000277B7 (size=140 bytes, chunks=1)
; Callers (3):
;   <- 0x000277E5 (sub_277D8) [Code_Near_Call]
;   <- 0x0002AC95 (sub_2AC80) [Code_Near_Call]
;   <- 0x0002ACA3 (sub_2AC80) [Code_Near_Call]
; Callees (1):
;   -> 0x00024538 (sub_24538) [Code_Near_Call]
; ============================================================================

sub_2772B:
  ; XREF IN: 0x000277E5(Code_Near_Call), 0x0002AC95(Code_Near_Call), 0x0002ACA3(Code_Near_Call)
  0002772B  3876              psh     T3, T2
  0002772D  50D5              pshboth XAR5
  0002772F  50F5              pshboth XAR7
  00027731  4EFD              aadd    #-3, SP
  00027733  EC31BE080000      amar    *(#80000h), XAR3  ; XREF OUT: 0x00100000
  00027739  90B0              mov     XAR3, AC0
  0002773B  EC21DE            amar    *AR1, XAR5
  0002773E  2347              || mov T0, T3
  00027740  EC01FE            amar    *AR0, XAR7
  00027743  2356              || mov T1, T2
  00027745  6C024538          call    sub_24538  ; XREF OUT: 0x00024538:sub_24538
  00027749  2209              mov     AC0, AR1
  0002774B  5290              mov     AR1, hi(AC0)
  0002774D  5260              mov     T2, hi(AC0)
  0002774F  4505              || mov hi(AC0), T1
  00027751  100509            sfts    AC0, #9
  00027754  100500            sfts    AC0, #0
  00027757  4763              || bset FRCT
  00027759  5804              mpy     T1, AC0
  0002775B  100534            sfts    AC0, #-12
  0002775E  EB0008            mov     AC0, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00027761  3C00              mov     #0, AC0
  00027763  ED0038            mov     dbl(IER0), AC3  ; XREF OUT: 0x00000000:MMR_IER0
  00027766  043742            bcc     loc_277AB, T3 <= #0  ; XREF OUT: 0x000277AB:loc_277AB
  00027769  7C000197          sub     #1, T3, AR1
  0002776D  529E              mov     AR1, BRC0
  0002776F  ECE1BE            amar    *AR7, XAR3
  00027772  0F0034            || rptb loc_277A9  ; XREF OUT: 0x000277A9:loc_277A9
  00027775  760037A8          mov     #37h, AR2
  00027779  4539              || mov hi(AC3), AR1
  0002777B  30A9              min     AR2, AR1
  0002777D  B1A1              mov     *AR5 << #16, AC1
  0002777F  9E89              xccpart AR1 == #0
  00027781  04091D            bcc     loc_277A1, AR1 == #0  ; XREF OUT: 0x000277A1:loc_277A1
  00027784  ECA1AE            amar    *AR5, XAR2
  00027787  1490A0            aadd    AR1, AR2
  0002778A  2339              || mov AC3, AR1
  0002778C  5292              mov     AR1, hi(AC2)
  0002778E  5021              sftl    AC2, #-1
  00027790  A54DFFFF          mov     *AR2(#-1), T1
  00027794  4426              mov     hi(AC2), T2
  00027796  5251              mov     T1, hi(AC1)
  00027798  D44129            macm    *AR2, T2, AC1, AC2
  0002779B  5858              mpy     T2, AC1
  0002779D  3411              neg     AC1
  0002779F  2421              add     AC2, AC1
loc_277A1:
  ; XREF IN: 0x00027781(Code_Near_Jump)
  000277A1  ED00F0            add     dbl(IER0), AC3  ; XREF OUT: 0x00000000:MMR_IER0
  000277A4  BD63              mov     hi(AC1), *AR3+
  000277A6  11553A            || sfts AC1, #-6
loc_277A9:
  ; XREF IN: 0x00027772(Data_Informational)
  000277A9  2410              add     AC1, AC0
loc_277AB:
  ; XREF IN: 0x00027766(Code_Near_Jump)
  000277AB  4662              bclr    FRCT
  000277AD  4E03              aadd    #3, SP
  000277AF  50F4              popboth XAR7
  000277B1  50D4              popboth XAR5
  000277B3  3A76              pop     T3, T2
  000277B5  4804              ret
