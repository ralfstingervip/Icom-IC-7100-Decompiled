; ============================================================================
; Function: sub_A6DF
; Address:  0x0000A6DF - 0x0000A74A (size=107 bytes, chunks=1)
; Callers (4):
;   <- 0x00012A84 (sub_12A5F) [Code_Near_Call]
;   <- 0x00012BAD (sub_12B3D) [Code_Near_Call]
;   <- 0x00012BFE (sub_12B3D) [Code_Near_Call]
;   <- 0x000150BE (sub_15091) [Code_Near_Call]
; ============================================================================

sub_A6DF:
  ; XREF IN: 0x00012A84(Code_Near_Call), 0x00012BAD(Code_Near_Call), 0x00012BFE(Code_Near_Call), 0x000150BE(Code_Near_Call)
  0000A6DF  F40401FF98        and     #1FFh, mmap(@ST0_55)  ; XREF OUT: 0x00000004:MMR_ST0_55
  0000A6E4  F506414098        or      #4140h, mmap(@ST1_55)  ; XREF OUT: 0x00000006:MMR_ST1_55
  0000A6E9  F406F9DF98        and     #0F9DFh, mmap(@ST1_55)  ; XREF OUT: 0x00000006:MMR_ST1_55
  0000A6EE  F4967A0098        and     #7A00h, mmap(@ST2_55)  ; XREF OUT: 0x00000096:MMR_ST2_55
  0000A6F3  F408FFDD98        and     #0FFDDh, mmap(@ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  0000A6F8  DC222298          mov     mmap(@AR1), BSA01  ; XREF OUT: 0x00000022:MMR_AR1
  0000A6FC  3C09              mov     #0, AR1
  0000A6FE  DC429298          mov     mmap(@T1), BK03  ; XREF OUT: 0x00000042:MMR_T1
  0000A702  90BC              mov     XAR3, XAR4
  0000A704  AC63              mov     *AR3+, AR4
  0000A706  DC264298          mov     mmap(@AR3), BSA45  ; XREF OUT: 0x00000026:MMR_AR3
  0000A70A  DC42A298          mov     mmap(@T1), BK47  ; XREF OUT: 0x00000042:MMR_T1
  0000A70E  F760000198        add     #1, mmap(@BK47)  ; XREF OUT: 0x00000060:MMR_BK47
  0000A713  F596001298        or      #12h, mmap(@ST2_55)  ; XREF OUT: 0x00000096:MMR_ST2_55
  0000A718  4214              sub     #1, T0
  0000A71A  524E              mov     T0, BRC0
  0000A71C  7C000345          sub     #3, T1, T0
  0000A720  524C              mov     T0, CSR
  0000A722  4B91              || rptblocal loc_A735  ; XREF OUT: 0x0000A735:loc_A735
  0000A724  800604            mov     *AR0+, *AR4
  0000A727  86261000          mpym    *AR1+, *AR4+, AC0
  0000A72B  4900              || rpt CSR
  0000A72D  86261020          macm    *AR1+, *AR4+, AC0
  0000A731  86266021          macmr   *AR1+, *(AR4-T1), AC0
loc_A735:
  ; XREF IN: 0x0000A722(Data_Informational)
  0000A735  BC43              mov     hi(AC0), *AR2+
  0000A737  CC7B              mov     AR4, *AR3(short(#5))
  0000A739  3D04              || mov #0, T0
  0000A73B  3C14              mov     #1, T0
  0000A73D  9EE0              xccpart overflow(AC0)
  0000A73F  4662              bclr    FRCT
  0000A741  F496FE0098        and     #0FE00h, mmap(@ST2_55)  ; XREF OUT: 0x00000096:MMR_ST2_55
  0000A746  46F5              bset    ARMS
  0000A748  4904              || ret
