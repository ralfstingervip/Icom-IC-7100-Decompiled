; ============================================================================
; Function: sub_2A476
; Address:  0x0002A476 - 0x0002A4E5 (size=111 bytes, chunks=1)
; Callers (1):
;   <- 0x0002A4FE (sub_2A4E5) [Code_Near_Call]
; Callees (2):
;   -> 0x0002A45C (sub_2A3E6) [Code_Near_Jump]
;   -> 0x0002B5C0 (sub_2B5C0) [Code_Near_Call]
; ============================================================================

sub_2A476:
  ; XREF IN: 0x0002A4FE(Code_Near_Call)
  0002A476  3876              psh     T3, T2
  0002A478  4EFD              aadd    #-3, SP
  0002A47A  2246              mov     T0, T2
  0002A47C  EB0085            mov     XAR0, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  0002A47F  0436DA            bcc     loc_2A45C, T2 <= #0  ; XREF OUT: 0x0002A45C:loc_2A45C
  0002A482  909A              mov     XAR1, XAR2
  0002A484  7B001599          add     #15h, AR1
  0002A488  7B0013AA          add     #13h, AR2
  0002A48C  7C000176          sub     #1, T2, T3
  0002A490  527E              mov     T3, BRC0
  0002A492  4663              bset    FRCT
  0002A494  4617              bset    SMUL
  0002A496  3CE5              mov     #0Eh, T1
  0002A498  3C24              mov     #2, T0
  0002A49A  4AA7              rptblocal loc_2A4C5  ; XREF OUT: 0x0002A4C5:loc_2A4C5
  0002A49C  3D01              || mov #0, AC1
  0002A49E  EC317E00CBAD      amar    *(#word_1975A), XCDP  ; XREF OUT: 0x0001975A:word_1975A
  0002A4A4  4C09              rpt     #9
  0002A4A6  3D00              || mov #0, AC0
  0002A4A8  832D5104          mac     *(AR1+T0), *CDP+, AC0
  0002A4AC  7C001399          sub     #13h, AR1
  0002A4B0  2710              || sub AC1, AC0
  0002A4B2  104532            sfts    AC0, #-14, AC1
  0002A4B5  441B              mov     hi(AC1), AR3
  0002A4B7  7B0015AA          add     #15h, AR2
  0002A4BB  53B2              || mov AR3, hi(AC2)
  0002A4BD  7A0001A0          add     #1 << #16, AC2
  0002A4C1  9EA2              xccpart AC2 < #0
  0002A4C3  5A25              sub     AC2 << T1, AC0
loc_2A4C5:
  ; XREF IN: 0x0002A49A(Data_Informational)
  0002A4C5  EA0301            mov     hi(AC0 << #1), *AR0+
  0002A4C8  3D01              || mov #0, AC1
  0002A4CA  4616              bclr    SMUL
  0002A4CC  4662              bclr    FRCT
  0002A4CE  ED008F            mov     dbl(IER0), XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  0002A4D1  76003858          mov     #38h, T1
  0002A4D5  2468              add     T2, AR0
  0002A4D7  3D04              || mov #0, T0
  0002A4D9  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  0002A4DD  2765              || sub T2, T1
  0002A4DF  4E03              aadd    #3, SP
  0002A4E1  3A76              pop     T3, T2
  0002A4E3  4804              ret
