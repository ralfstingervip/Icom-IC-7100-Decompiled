; ============================================================================
; Function: sub_24674
; Address:  0x00024674 - 0x00024732 (size=190 bytes, chunks=1)
; Callers (2):
;   <- 0x000248A2 (sub_24804) [Code_Near_Call]
;   <- 0x0002490B (sub_24804) [Code_Near_Call]
; Callees (2):
;   -> 0x00028311 (sub_28311) [Code_Near_Call]
;   -> 0x0002A1F8 (sub_2A1F8) [Code_Near_Call]
; ============================================================================

sub_24674:
  ; XREF IN: 0x000248A2(Code_Near_Call), 0x0002490B(Code_Near_Call)
  00024674  3876              psh     T3, T2
  00024676  50D5              pshboth XAR5
  00024678  50E5              pshboth XAR6
  0002467A  50F5              pshboth XAR7
  0002467C  4EF6              aadd    #-0Ah, SP
  0002467E  2247              mov     T0, T3
  00024680  EB0885            mov     XAR0, dbl(ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  00024683  ED20EF            mov     dbl(AR0), XAR6  ; XREF OUT: 0x00000020:MMR_AR0
  00024686  76003948          mov     #39h, T0
  0002468A  EC41DE            amar    *AR2, XAR5
  0002468D  2356              || mov T1, T2
  0002468F  8E109B10C570      mov     XAR4, dbl(AC0L)  ; XREF OUT: 0x00000010:MMR_AC0L
  00024695  8E0C9B16B509      mov     XAR3, dbl(ST0)  ; XREF OUT: 0x0000000C:dword_C
  0002469B  ECC1BE            amar    *AR6, XAR3
  0002469E  2774              || sub T3, T0
  000246A0  63A4              bcc     loc_246A9, T0 < #0  ; XREF OUT: 0x000246A9:loc_246A9
  000246A2  524C              mov     T0, CSR
  000246A4  4800              rpt     CSR
  000246A6  802594            mov     *AR1+, *AR3+
loc_246A9:
  ; XREF IN: 0x000246A0(Code_Near_Jump)
  000246A9  6737              bcc     loc_246B9, T3 <= #0  ; XREF OUT: 0x000246B9:loc_246B9
  000246AB  7C0001A7          sub     #1, T3, AR2
  000246AF  52AC              mov     AR2, CSR
  000246B1  ECA19E            amar    *AR5, XAR1
  000246B4  4900              || rpt CSR
  000246B6  802594            mov     *AR1+, *AR3+
loc_246B9:
  ; XREF IN: 0x000246A9(Code_Near_Jump)
  000246B9  ED0CDF            mov     dbl(ST0), XAR5  ; XREF OUT: 0x0000000C:dword_C
  000246BC  ED10FF            mov     dbl(AC0L), XAR7  ; XREF OUT: 0x00000010:MMR_AC0L
  000246BF  160059            mov     #5, BRC0
  000246C2  4AA3              rptblocal loc_246E7  ; XREF OUT: 0x000246E7:loc_246E7
  000246C4  AAA3              mov     *AR5+, AR2
  000246C6  8DE708            sub     T2, *AR7+, T1
  000246C9  EC568E            || amar *AR6, XAR0
  000246CC  8DA188            sub     AR2, *AR5, T0
  000246CF  184AA0            || aadd AR2, AR0
  000246D2  043412            bcc     loc_246E7, T0 <= #0  ; XREF OUT: 0x000246E7:loc_246E7
  000246D5  7C0001A4          sub     #1, T0, AR2
  000246D9  EC019E            amar    *AR0, XAR1
  000246DC  53AC              || mov AR2, CSR
  000246DE  B123              mov     *AR1+ << #16, AC1
  000246E0  4900              || rpt CSR
  000246E2  8B24              mov     *AR1+ << #16, AC1
  000246E4  11E758            || mov hi(AC1 << T1), *AR0+
loc_246E7:
  ; XREF IN: 0x000246D2(Code_Near_Jump), 0x000246C2(Data_Informational)
  000246E7  20                nop
  000246E8  AAA1              mov     *AR5, AR2
  000246EA  ECC18E            amar    *AR6, XAR0
  000246ED  76003A48          mov     #3Ah, T0
  000246F1  14A080            aadd    AR2, AR0
  000246F4  EC019E            amar    *AR0, XAR1
  000246F7  27A4              || sub AR2, T0
  000246F9  A5E1              mov     *AR7, T1
  000246FB  236A              || mov T2, AR2
  000246FD  6C028311          call    sub_28311  ; XREF OUT: 0x00028311:sub_28311
  00024701  EB00E5            mov     XAR6, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00024704  76001DC8          mov     #1Dh, AR4
  00024708  76003AB8          mov     #3Ah, AR3
  0002470C  E60406            mov     #6, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002470F  2364              || mov T2, T0
  00024711  EC31AE00CAF0      amar    *(#word_195E0), XAR2  ; XREF OUT: 0x000195E0:word_195E0
  00024717  ECC19E            amar    *AR6, XAR1
  0002471A  3D05              || mov #0, T1
  0002471C  ED088F            mov     dbl(ST3_55), XAR0  ; XREF OUT: 0x00000008:MMR_ST3_55
  0002471F  E60600            mov     #0, ST1_55  ; XREF OUT: 0x00000006:MMR_ST1_55
  00024722  6C02A1F8          call    sub_2A1F8  ; XREF OUT: 0x0002A1F8:sub_2A1F8
  00024726  4E0A              aadd    #0Ah, SP
  00024728  50F4              popboth XAR7
  0002472A  50E4              popboth XAR6
  0002472C  50D4              popboth XAR5
  0002472E  3A76              pop     T3, T2
  00024730  4804              ret
