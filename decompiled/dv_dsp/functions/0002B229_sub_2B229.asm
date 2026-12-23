; ============================================================================
; Function: sub_2B229
; Address:  0x0002B229 - 0x0002B276 (size=77 bytes, chunks=1)
; Callers (1):
;   <- 0x00027D43 (sub_27C6E) [Code_Near_Call]
; ============================================================================

sub_2B229:
  ; XREF IN: 0x00027D43(Code_Near_Call)
  0002B229  3876              psh     T3, T2
  0002B22B  4EFB              aadd    #-5, SP
  0002B22D  EB0095            mov     XAR1, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  0002B230  EB04A5            mov     XAR2, dbl(ST0_55)  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002B233  9089              mov     XAR0, XAR1
  0002B235  76200018          mov     #2000h, AC1
  0002B239  1600F9            mov     #0Fh, BRC0
  0002B23C  ED0428            mov     dbl(ST0_55), AC2  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002B23F  4763              || bset FRCT
  0002B241  ED00AF            mov     dbl(IER0), XAR2  ; XREF OUT: 0x00000000:MMR_IER0
  0002B244  47A3              || bset M40
  0002B246  76001058          mov     #10h, T1
  0002B24A  3C66              mov     #6, T2
  0002B24C  526D              mov     T2, BRC1
  0002B24E  0E0017            rptb    loc_2B268  ; XREF OUT: 0x0002B268:loc_2B268
  0002B251  902B              mov     AC2, XAR3
  0002B253  4112              || add #1, AC2
  0002B255  4A84              rptblocal loc_2B25D  ; XREF OUT: 0x0002B25D:loc_2B25D
  0002B257  2310              || mov AC1, AC0
  0002B259  86711300          mpym    *(AR3+T1), *AR2+, AC3
loc_2B25D:
  ; XREF IN: 0x0002B255(Data_Informational)
  0002B25D  10333D            add     AC3 >> #3, AC0
  0002B260  100502            sfts    AC0, #2
  0002B263  ED00AF            mov     dbl(IER0), XAR2  ; XREF OUT: 0x00000000:MMR_IER0
  0002B266  550C              || sat AC0
loc_2B268:
  ; XREF IN: 0x0002B24E(Data_Informational)
  0002B268  BC23              mov     hi(AC0), *AR1+
  0002B26A  536D              || mov T2, BRC1
  0002B26C  46A2              bclr    M40
  0002B26E  4662              bclr    FRCT
  0002B270  4E05              aadd    #5, SP
  0002B272  3A76              pop     T3, T2
  0002B274  4804              ret
