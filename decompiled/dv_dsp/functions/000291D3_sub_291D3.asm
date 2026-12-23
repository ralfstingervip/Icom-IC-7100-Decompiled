; ============================================================================
; Function: sub_291D3
; Address:  0x000291D3 - 0x00029252 (size=127 bytes, chunks=1)
; Callers (2):
;   <- 0x000292B9 (sub_29252) [Code_Near_Call]
;   <- 0x000292FA (sub_29252) [Code_Near_Call]
; Callees (2):
;   -> 0x0002B5E8 (sub_2B5E8) [Code_Near_Call]
;   -> 0x0002B4B1 (sub_2B4B1) [Code_Near_Call]
; ============================================================================

sub_291D3:
  ; XREF IN: 0x000292B9(Code_Near_Call), 0x000292FA(Code_Near_Call)
  000291D3  3876              psh     T3, T2
  000291D5  3CC9              mov     #0Ch, AR1
  000291D7  2396              || mov AR1, T2
  000291D9  A04298            mov     mmap(@T1), AC0  ; XREF OUT: 0x00000042:MMR_T1
  000291DC  3090              min     AR1, AC0
  000291DE  51D5              || pshboth XAR5
  000291E0  50E5              pshboth XAR6
  000291E2  2307              || mov AC0, T3
  000291E4  3C10              mov     #1, AC0
  000291E6  51F5              || pshboth XAR7
  000291E8  4EF8              aadd    #-8, SP
  000291EA  EB00C5            mov     XAR4, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  000291ED  5D0D              || sfts AC0, T3
  000291EF  C006              mov     AC0, ST1_55  ; XREF OUT: 0x00000006:MMR_ST1_55
  000291F1  2775              || sub T3, T1
  000291F3  C504              mov     T1, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
  000291F5  04344E            bcc     loc_29246, T0 <= #0  ; XREF OUT: 0x00029246:loc_29246
  000291F8  C408              mov     T0, ST3_55  ; XREF OUT: 0x00000008:MMR_ST3_55
  000291FA  EC41EE            amar    *AR2, XAR6
  000291FD  EC01DE            amar    *AR0, XAR5
  00029200  EC61FE            amar    *AR3, XAR7
loc_29203:
  ; XREF IN: 0x00029243(Code_Near_Jump)
  00029203  4663              bset    FRCT
  00029205  D3C306            mpym    *AR6+, T2, AC0
  00029208  ED008F            mov     dbl(IER0), XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  0002920B  10053D            sfts    AC0, #-3
  0002920E  2374              || mov T3, T0
  00029210  BC0A              mov     hi(AC0), @MMR_ST3_55+2  ; XREF OUT: 0x0000000A
  00029212  4762              || bclr FRCT
  00029214  6C02B5E8          call    sub_2B5E8  ; XREF OUT: 0x0002B5E8:sub_2B5E8
  00029218  A904              mov     ST0_55, AR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002921A  C40C              mov     T0, ST0  ; XREF OUT: 0x0000000C:dword_C
  0002921C  64B9              bcc     loc_29227, AR1 <= #0  ; XREF OUT: 0x00029227:loc_29227
  0002921E  ED008F            mov     dbl(IER0), XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  00029221  2294              mov     AR1, T0
  00029223  6C02B5E8          call    sub_2B5E8  ; XREF OUT: 0x0002B5E8:sub_2B5E8
loc_29227:
  ; XREF IN: 0x0002921C(Code_Near_Jump)
  00029227  A50A              mov     @MMR_ST3_55+2, T1  ; XREF OUT: 0x0000000A
  00029229  A806              mov     ST1_55, AR0  ; XREF OUT: 0x00000006:MMR_ST1_55
  0002922B  A40C              mov     ST0, T0  ; XREF OUT: 0x0000000C:dword_C
  0002922D  2379              || mov T3, AR1
  0002922F  6C02B4B1          call    sub_2B4B1  ; XREF OUT: 0x0002B4B1:sub_2B4B1
  00029233  2240              mov     T0, AC0
  00029235  D6E300            add     *AR7+, AC0
  00029238  100510            sfts    AC0, #16
  0002923B  BCA3              mov     hi(AC0), *AR5+
  0002923D  F708FFFF          add     #-1, ST3_55  ; XREF OUT: 0x00000008:MMR_ST3_55
  00029241  A908              mov     ST3_55, AR1  ; XREF OUT: 0x00000008:MMR_ST3_55
  00029243  0419BD            bcc     loc_29203, AR1 != #0  ; XREF OUT: 0x00029203:loc_29203
loc_29246:
  ; XREF IN: 0x000291F5(Code_Near_Jump)
  00029246  4E08              aadd    #8, SP
  00029248  50F4              popboth XAR7
  0002924A  50E4              popboth XAR6
  0002924C  50D4              popboth XAR5
  0002924E  3A76              pop     T3, T2
  00029250  4804              ret
