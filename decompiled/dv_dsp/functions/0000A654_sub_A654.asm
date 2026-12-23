; ============================================================================
; Function: sub_A654
; Address:  0x0000A654 - 0x0000A6DF (size=139 bytes, chunks=1)
; Callers (4):
;   <- 0x0001275C (sub_12737) [Code_Near_Call]
;   <- 0x00012A57 (sub_12A38) [Code_Near_Call]
;   <- 0x00012DC0 (sub_12D5C) [Code_Near_Call]
;   <- 0x00014EDE (sub_14E87) [Code_Near_Call]
; ============================================================================

sub_A654:
  ; XREF IN: 0x0001275C(Code_Near_Call), 0x00012A57(Code_Near_Call), 0x00012DC0(Code_Near_Call), 0x00014EDE(Code_Near_Call)
  0000A654  F40401FF98        and     #1FFh, mmap(@ST0_55)  ; XREF OUT: 0x00000004:MMR_ST0_55
  0000A659  F506414098        or      #4140h, mmap(@ST1_55)  ; XREF OUT: 0x00000006:MMR_ST1_55
  0000A65E  F406F9DF98        and     #0F9DFh, mmap(@ST1_55)  ; XREF OUT: 0x00000006:MMR_ST1_55
  0000A663  F4967A0098        and     #7A00h, mmap(@ST2_55)  ; XREF OUT: 0x00000096:MMR_ST2_55
  0000A668  F408FFDD98        and     #0FFDDh, mmap(@ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  0000A66D  9097              mov     XAR1, XCDP
  0000A66F  78000004          mov     #0, CDP
  0000A673  DC226298          mov     mmap(@AR1), BSAC  ; XREF OUT: 0x00000022:MMR_AR1
  0000A677  DC42B298          mov     mmap(@T1), BKC  ; XREF OUT: 0x00000042:MMR_T1
  0000A67B  90BC              mov     XAR3, XAR4
  0000A67D  90C9              mov     XAR4, XAR1
  0000A67F  A981              mov     *AR4, AR1
  0000A681  AB83              mov     *AR4+, AR3
  0000A683  DC282298          mov     mmap(@AR4), BSA01  ; XREF OUT: 0x00000028:MMR_AR4
  0000A687  DC283298          mov     mmap(@AR4), BSA23  ; XREF OUT: 0x00000028:MMR_AR4
  0000A68B  F596010A98        or      #10Ah, mmap(@ST2_55)  ; XREF OUT: 0x00000096:MMR_ST2_55
  0000A690  DC429298          mov     mmap(@T1), BK03  ; XREF OUT: 0x00000042:MMR_T1
  0000A694  F732000198        add     #1, mmap(@BK03)  ; XREF OUT: 0x00000032:MMR_BK03
  0000A699  B465              amar    *AR3-
  0000A69B  4544              || sfts T0, #-1
  0000A69D  4214              sub     #1, T0
  0000A69F  524E              mov     T0, BRC0
  0000A6A1  7C000345          sub     #3, T1, T0
  0000A6A5  524C              mov     T0, CSR
  0000A6A7  4015              add     #1, T1
  0000A6A9  800484            mov     *AR0+, *AR1
  0000A6AC  800584            mov     *AR0+, *AR3
  0000A6AF  4B94              || rptblocal loc_A6C5  ; XREF OUT: 0x0000A6C5:loc_A6C5
  0000A6B1  82259104          mpy     *AR1+, *CDP+, AC0
  0000A6B5  4900              || rpt CSR
  0000A6B7  83259104          mac     *AR1+, *CDP+, AC0
  0000A6BB  8339E105          macr    *(AR1-T1), *CDP+, AC0
  0000A6BF  800484            mov     *AR0+, *AR1
  0000A6C2  800584            mov     *AR0+, *AR3
loc_A6C5:
  ; XREF IN: 0x0000A6AF(Data_Informational)
  0000A6C5  EB430E            mov     pair(hi(AC0)), dbl(*AR2+)
  0000A6C8  C99B              mov     AR1, -AR4
  0000A6CA  3D04              || mov #0, T0
  0000A6CC  3C14              mov     #1, T0
  0000A6CE  9EE0              xccpart overflow(AC0)
  0000A6D0  3C14              mov     #1, T0
  0000A6D2  9EE1              xccpart overflow(AC1)
  0000A6D4  4662              bclr    FRCT
  0000A6D6  F496FE0098        and     #0FE00h, mmap(@ST2_55)  ; XREF OUT: 0x00000096:MMR_ST2_55
  0000A6DB  46F5              bset    ARMS
  0000A6DD  4904              || ret
