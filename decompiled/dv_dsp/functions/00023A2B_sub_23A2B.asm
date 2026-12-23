; ============================================================================
; Function: sub_23A2B
; Address:  0x00023A2B - 0x00023BA2 (size=375 bytes, chunks=1)
; Callers (1):
;   <- 0x00024C9A (sub_24BF4) [Code_Near_Call]
; Callees (6):
;   -> 0x0002B5D4 (sub_2B5D4) [Code_Near_Call]
;   -> 0x0002A24D (sub_2A24D) [Code_Near_Call]
;   -> 0x000245B8 (sub_245B8) [Code_Near_Call]
;   -> 0x00024B1C (sub_24B1C) [Code_Near_Call]
;   -> 0x000249EC (sub_249EC) [Code_Near_Call]
;   -> 0x000238E0 (sub_238E0) [Code_Near_Call]
; ============================================================================

sub_23A2B:
  ; XREF IN: 0x00024C9A(Code_Near_Call)
  00023A2B  3876              psh     T3, T2
  00023A2D  50D5              pshboth XAR5
  00023A2F  50F5              pshboth XAR7
  00023A31  50E5              pshboth XAR6
  00023A33  F79AFEF098        add     #-110h, mmap(@SP)  ; XREF OUT: 0x0000009A:MMR_SP
  00023A38  2247              mov     T0, T3
  00023A3A  EC00EE            amar    IER0, XAR6  ; XREF OUT: 0x00000000:MMR_IER0
  00023A3D  3D26              || mov #2, T2
  00023A3F  EBCD85010C        mov     XAR0, dbl(*AR6(#10Ch))
  00023A44  EDCDBF010C        mov     dbl(*AR6(#10Ch)), XAR3
  00023A49  EDCDFF010C        mov     dbl(*AR6(#10Ch)), XAR7
  00023A4E  EDCDDF010C        mov     dbl(*AR6(#10Ch)), XAR5
  00023A53  EBCD95010A        mov     XAR1, dbl(*AR6(#10Ah))
  00023A58  EBCDA50108        mov     XAR2, dbl(*AR6(#108h))
  00023A5D  B46F0102          amar    *+AR3(#102h)
  00023A61  B4EF0204          amar    *+AR7(#204h)
  00023A65  B4AF0307          amar    *+AR5(#307h)
  00023A69  EBCDB5010E        mov     XAR3, dbl(*AR6(#10Eh))
loc_23A6E:
  ; XREF IN: 0x00023A98(Code_Near_Jump)
  00023A6E  EDCD9F010E        mov     dbl(*AR6(#10Eh)), XAR1
  00023A73  ECE18E            amar    *AR7, XAR0
  00023A76  76010248          mov     #102h, T0
  00023A7A  6C02B5D4          call    sub_2B5D4  ; XREF OUT: 0x0002B5D4:sub_2B5D4
  00023A7E  EDCDBF010E        mov     dbl(*AR6(#10Eh)), XAR3
  00023A83  A9A1              mov     *AR5, AR1
  00023A85  B4EFFEFE          amar    *+AR7(#-102h)
  00023A89  C9B3              mov     AR1, *(AR5+T1)
  00023A8B  B46FFEFE          amar    *+AR3(#-102h)
  00023A8F  B4A5              amar    *AR5-
  00023A91  4316              || sub #1, T2
  00023A93  EBCDB5010E        mov     XAR3, dbl(*AR6(#10Eh))
  00023A98  0416D3            bcc     loc_23A6E, T2 != #0  ; XREF OUT: 0x00023A6E:loc_23A6E
  00023A9B  E60008            mov     #8, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  00023A9E  EDCD9F010A        mov     dbl(*AR6(#10Ah)), XAR1
  00023AA3  EDCD8F010C        mov     dbl(*AR6(#10Ch)), XAR0
  00023AA8  EC31AE00C8DA      amar    *(#word_191B4), XAR2  ; XREF OUT: 0x000191B4:word_191B4
  00023AAE  3C0B              mov     #0, AR3
  00023AB0  76009158          mov     #91h, T1
  00023AB4  EC0CCE            amar    ST0, XAR4  ; XREF OUT: 0x0000000C:dword_C
  00023AB7  3F74              || mov #-7, T0
  00023AB9  8E0296140137      mov     #1, IFR0  ; XREF OUT: 0x00000002:MMR_IFR0
  00023ABF  6C02A24D          call    sub_2A24D  ; XREF OUT: 0x0002A24D:sub_2A24D
  00023AC3  EDCDBF010C        mov     dbl(*AR6(#10Ch)), XAR3
  00023AC8  C46D0306          mov     T0, *AR3(#306h)
  00023ACC  EDCDBF0108        mov     dbl(*AR6(#108h)), XAR3
  00023AD1  160019            mov     #1, BRC0
  00023AD4  B46F00C2          amar    *+AR3(#0C2h)
  00023AD8  4A82              rptblocal loc_23ADC  ; XREF OUT: 0x00023ADC:loc_23ADC
  00023ADA  A973              mov     *(AR3+T1), AR1
loc_23ADC:
  ; XREF IN: 0x00023AD8(Data_Informational)
  00023ADC  C963              mov     AR1, *AR3+
  00023ADE  EDCD9F0108        mov     dbl(*AR6(#108h)), XAR1
  00023AE3  EDCD8F0108        mov     dbl(*AR6(#108h)), XAR0
  00023AE8  76004048          mov     #40h, T0
  00023AEC  B42F0082          amar    *+AR1(#82h)
  00023AF0  146284            aadd    #62h, AR0
  00023AF3  6C02B5D4          call    sub_2B5D4  ; XREF OUT: 0x0002B5D4:sub_2B5D4
  00023AF7  EDCDBF010C        mov     dbl(*AR6(#10Ch)), XAR3
  00023AFC  EDCD8F0108        mov     dbl(*AR6(#108h)), XAR0
  00023B01  A46D0306          mov     *AR3(#306h), T0
  00023B05  B40F00A2          amar    *+AR0(#0A2h)
  00023B09  EC0C9E            amar    ST0, XAR1  ; XREF OUT: 0x0000000C:dword_C
  00023B0C  4544              || sfts T0, #-1
  00023B0E  6C0245B8          call    sub_245B8  ; XREF OUT: 0x000245B8:sub_245B8
  00023B12  EDCDBF0108        mov     dbl(*AR6(#108h)), XAR3
  00023B17  C46D00C4          mov     T0, *AR3(#0C4h)
  00023B1B  043775            bcc     loc_23B93, T3 <= #0  ; XREF OUT: 0x00023B93:loc_23B93
  00023B1E  EDCD9F010C        mov     dbl(*AR6(#10Ch)), XAR1
  00023B23  B42F0311          amar    *+AR1(#311h)
  00023B27  EC218E            amar    *AR1, XAR0
  00023B2A  140584            aadd    #5, AR0
  00023B2D  6C024B1C          call    sub_24B1C  ; XREF OUT: 0x00024B1C:sub_24B1C
  00023B31  EDCDBF010C        mov     dbl(*AR6(#10Ch)), XAR3
  00023B36  EDCD8F010C        mov     dbl(*AR6(#10Ch)), XAR0
  00023B3B  EC08AE            amar    ST3_55, XAR2  ; XREF OUT: 0x00000008:MMR_ST3_55
  00023B3E  EDCD9F010C        mov     dbl(*AR6(#10Ch)), XAR1
  00023B43  A46D0307          mov     *AR3(#307h), T0
  00023B47  A56D0306          mov     *AR3(#306h), T1
  00023B4B  B40F0102          amar    *+AR0(#102h)
  00023B4F  6C0249EC          call    sub_249EC  ; XREF OUT: 0x000249EC:sub_249EC
  00023B53  EDCD8F010C        mov     dbl(*AR6(#10Ch)), XAR0
  00023B58  2249              mov     T0, AR1
  00023B5A  B40F031B          amar    *+AR0(#31Bh)
  00023B5E  A40D0050          mov     *AR0(#50h), T0
  00023B62  EC01BE            amar    *AR0, XAR3
  00023B65  D608A4            add     ST3_55, T0, AR2  ; XREF OUT: 0x00000008:MMR_ST3_55
  00023B68  8E00BB14B538      mov     XAR3, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00023B6E  CA0D0051          mov     AR2, *AR0(#51h)
  00023B72  C904              mov     AR1, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
  00023B74  EC01CE            amar    *AR0, XAR4
  00023B77  EC01BE            amar    *AR0, XAR3
  00023B7A  EC01AE            amar    *AR0, XAR2
  00023B7D  EC019E            amar    *AR0, XAR1
  00023B80  A50D0052          mov     *AR0(#52h), T1
  00023B84  1430C4            aadd    #30h, AR4
  00023B87  1428B4            aadd    #28h, AR3
  00023B8A  1410A4            aadd    #10h, AR2
  00023B8D  140894            aadd    #8, AR1
  00023B90  08FD4D            call    sub_238E0  ; XREF OUT: 0x000238E0:sub_238E0
loc_23B93:
  ; XREF IN: 0x00023B1B(Code_Near_Jump)
  00023B93  F79A011098        add     #110h, mmap(@SP)  ; XREF OUT: 0x0000009A:MMR_SP
  00023B98  50E4              popboth XAR6
  00023B9A  50F4              popboth XAR7
  00023B9C  50D4              popboth XAR5
  00023B9E  3A76              pop     T3, T2
  00023BA0  4804              ret
