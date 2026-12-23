; ============================================================================
; Function: sub_285CD
; Address:  0x000285CD - 0x00028689 (size=188 bytes, chunks=1)
; Callers (2):
;   <- 0x000286F0 (sub_28689) [Code_Near_Call]
;   <- 0x00028731 (sub_28689) [Code_Near_Call]
; Callees (3):
;   -> 0x0002B49E (sub_2B49E) [Code_Near_Call]
;   -> 0x0002B60B (sub_2B60B) [Code_Near_Call]
;   -> 0x0002B4B1 (sub_2B4B1) [Code_Near_Call]
; ============================================================================

sub_285CD:
  ; XREF IN: 0x000286F0(Code_Near_Call), 0x00028731(Code_Near_Call)
  000285CD  3876              psh     T3, T2
  000285CF  3CC9              mov     #0Ch, AR1
  000285D1  2396              || mov AR1, T2
  000285D3  A04298            mov     mmap(@T1), AC0  ; XREF OUT: 0x00000042:MMR_T1
  000285D6  3090              min     AR1, AC0
  000285D8  51D5              || pshboth XAR5
  000285DA  50E5              pshboth XAR6
  000285DC  2307              || mov AC0, T3
  000285DE  3C10              mov     #1, AC0
  000285E0  51F5              || pshboth XAR7
  000285E2  4EF8              aadd    #-8, SP
  000285E4  EB00C5            mov     XAR4, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  000285E7  5D0D              || sfts AC0, T3
  000285E9  C006              mov     AC0, ST1_55  ; XREF OUT: 0x00000006:MMR_ST1_55
  000285EB  2775              || sub T3, T1
  000285ED  C504              mov     T1, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
  000285EF  6D34008A          bcc     loc_2867D, T0 <= #0  ; XREF OUT: 0x0002867D:loc_2867D
  000285F3  EC61FE            amar    *AR3, XAR7
  000285F6  EC01DE            amar    *AR0, XAR5
  000285F9  EC41EE            amar    *AR2, XAR6
  000285FC  C408              mov     T0, ST3_55  ; XREF OUT: 0x00000008:MMR_ST3_55
  000285FE  20                nop
  000285FF  20                nop
loc_28600:
  ; XREF IN: 0x0002867A(Code_Near_Jump)
  00028600  4663              bset    FRCT
  00028602  D3C106            mpym    *AR6, T2, AC0
  00028605  10053D            sfts    AC0, #-3
  00028608  BC0A              mov     hi(AC0), @MMR_ST3_55+2  ; XREF OUT: 0x0000000A
  0002860A  A0E1              mov     *AR7, AC0
  0002860C  D8A100            sub     AC0, *AR5, AC0
  0002860F  100510            sfts    AC0, #16
  00028612  4409              mov     hi(AC0), AR1
  00028614  A90A              mov     @MMR_ST3_55+2, AR1  ; XREF OUT: 0x0000000A
  00028616  5391              || mov AR1, hi(AC1)
  00028618  5290              mov     AR1, hi(AC0)
  0002861A  4440              sfts    AC0, #-1
  0002861C  2410              add     AC1, AC0
  0002861E  440B              mov     hi(AC0), AR3
  00028620  AA06              mov     ST1_55, AR2  ; XREF OUT: 0x00000006:MMR_ST1_55
  00028622  042B17            bcc     loc_2863C, AR3 < #0  ; XREF OUT: 0x0002863C:loc_2863C
  00028625  12B890            cmp     AR3 >= AR1, TC1
  00028628  6664              bcc     loc_28636, TC1  ; XREF OUT: 0x00028636:loc_28636
  0002862A  4662              bclr    FRCT
  0002862C  2294              mov     AR1, T0
  0002862E  2275              mov     T3, T1
  00028630  6C02B49E          call    sub_2B49E  ; XREF OUT: 0x0002B49E:sub_2B49E
  00028634  4A08              b       loc_2863E  ; XREF OUT: 0x0002863E:loc_2863E
loc_28636:
  ; XREF IN: 0x00028628(Code_Near_Jump)
  00028636  7C00014A          sub     #1, AR2, T0
  0002863A  4A02              b       loc_2863E  ; XREF OUT: 0x0002863E:loc_2863E
loc_2863C:
  ; XREF IN: 0x00028622(Code_Near_Jump)
  0002863C  3C04              mov     #0, T0
loc_2863E:
  ; XREF IN: 0x00028634(Code_Near_Jump), 0x0002863A(Code_Near_Jump)
  0002863E  ED008F            mov     dbl(IER0), XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  00028641  C40C              mov     T0, ST0  ; XREF OUT: 0x0000000C:dword_C
  00028643  4762              || bclr FRCT
  00028645  A50C              mov     ST0, T1  ; XREF OUT: 0x0000000C:dword_C
  00028647  2374              || mov T3, T0
  00028649  6C02B60B          call    sub_2B60B  ; XREF OUT: 0x0002B60B:sub_2B60B
  0002864D  A904              mov     ST0_55, AR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002864F  65B9              bcc     loc_2865C, AR1 <= #0  ; XREF OUT: 0x0002865C:loc_2865C
  00028651  ED008F            mov     dbl(IER0), XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  00028654  3C05              mov     #0, T1
  00028656  2394              || mov AR1, T0
  00028658  6C02B60B          call    sub_2B60B  ; XREF OUT: 0x0002B60B:sub_2B60B
loc_2865C:
  ; XREF IN: 0x0002864F(Code_Near_Jump)
  0002865C  A50A              mov     @MMR_ST3_55+2, T1  ; XREF OUT: 0x0000000A
  0002865E  A806              mov     ST1_55, AR0  ; XREF OUT: 0x00000006:MMR_ST1_55
  00028660  A40C              mov     ST0, T0  ; XREF OUT: 0x0000000C:dword_C
  00028662  2379              || mov T3, AR1
  00028664  6C02B4B1          call    sub_2B4B1  ; XREF OUT: 0x0002B4B1:sub_2B4B1
  00028668  2240              mov     T0, AC0
  0002866A  D6E300            add     *AR7+, AC0
  0002866D  100510            sfts    AC0, #16
  00028670  BCA3              mov     hi(AC0), *AR5+
  00028672  F708FFFF          add     #-1, ST3_55  ; XREF OUT: 0x00000008:MMR_ST3_55
  00028676  A908              mov     ST3_55, AR1  ; XREF OUT: 0x00000008:MMR_ST3_55
  00028678  B4C3              amar    *AR6+
  0002867A  041983            bcc     loc_28600, AR1 != #0  ; XREF OUT: 0x00028600:loc_28600
loc_2867D:
  ; XREF IN: 0x000285EF(Code_Near_Jump)
  0002867D  4E08              aadd    #8, SP
  0002867F  50F4              popboth XAR7
  00028681  50E4              popboth XAR6
  00028683  50D4              popboth XAR5
  00028685  3A76              pop     T3, T2
  00028687  4804              ret
