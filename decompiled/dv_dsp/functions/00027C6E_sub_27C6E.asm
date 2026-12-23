; ============================================================================
; Function: sub_27C6E
; Address:  0x00027C6E - 0x00027D85 (size=279 bytes, chunks=1)
; Callers (1):
;   <- 0x00027EEE (sub_27D85) [Code_Near_Call]
; Callees (6):
;   -> 0x0002A187 (sub_2A187) [Code_Near_Call]
;   -> 0x0002ACCC (sub_2ACCC) [Code_Near_Call]
;   -> 0x0002818E (sub_2818E) [Code_Near_Call]
;   -> 0x0002B1DC (sub_2B1DC) [Code_Near_Call]
;   -> 0x0002B229 (sub_2B229) [Code_Near_Call]
;   -> 0x0002B5D4 (sub_2B5D4) [Code_Near_Call]
; ============================================================================

sub_27C6E:
  ; XREF IN: 0x00027EEE(Code_Near_Call)
  00027C6E  3876              psh     T3, T2
  00027C70  50D5              pshboth XAR5
  00027C72  50E5              pshboth XAR6
  00027C74  50F5              pshboth XAR7
  00027C76  4EA0              aadd    #-60h, SP
  00027C78  EC41DE            amar    *AR2, XAR5
  00027C7B  C4A8              mov     T0, @dword_A8  ; XREF OUT: 0x000000A8:dword_A8
  00027C7D  EBAC95            mov     XAR1, dbl(@dword_AC)  ; XREF OUT: 0x000000AC:dword_AC
  00027C80  EC81EE            amar    *AR4, XAR6
  00027C83  F9A80108          mov     @dword_A8 << #1, AC0  ; XREF OUT: 0x000000A8:dword_A8
  00027C87  EBB085            mov     XAR0, dbl(@dword_B0)  ; XREF OUT: 0x000000B0:dword_B0
  00027C8A  A9CC              mov     @g_dv_dsp_ver_1+0Ch, AR1; DV DSP version string 1 (UTF-16BE): '1.00-0000'  ; XREF OUT: 0x000000CC
  00027C8C  EBA4B5            mov     XAR3, dbl(@dword_A4)  ; XREF OUT: 0x000000A4:dword_A4
  00027C8F  C5A0              mov     T1, @dword_A0  ; XREF OUT: 0x000000A0:dword_A0
  00027C91  8CB4D01404        mov     AC0, @dword_B4  ; XREF OUT: 0x000000B4:dword_B4
  00027C96  6D3900DF          bcc     loc_27D79, AR1 <= #0  ; XREF OUT: 0x00027D79:loc_27D79
  00027C9A  EDACBF            mov     dbl(@dword_AC), XAR3  ; XREF OUT: 0x000000AC:dword_AC
  00027C9D  C9BC              mov     AR1, @word_BC  ; XREF OUT: 0x000000BC:word_BC
  00027C9F  3D09              || mov #0, AR1
  00027CA1  C9BE              mov     AR1, @word_BE  ; XREF OUT: 0x000000BE:word_BE
  00027CA3  8EB8BB14B520      mov     XAR3, dbl(@dword_B8)  ; XREF OUT: 0x000000B8:dword_B8
loc_27CA9:
  ; XREF IN: 0x00027D75(Code_Near_Jump)
  00027CA9  EDACFF            mov     dbl(@dword_AC), XAR7  ; XREF OUT: 0x000000AC:dword_AC
  00027CAC  1450F4            aadd    #50h, AR7
  00027CAF  3D26              || mov #2, T2
loc_27CB1:
  ; XREF IN: 0x00027D33(Code_Near_Jump)
  00027CB1  EC608E            amar    BK47, XAR0  ; XREF OUT: 0x00000060:MMR_BK47
  00027CB4  EC31AE00CAD9      amar    *(#word_195B2), XAR2  ; XREF OUT: 0x000195B2:word_195B2
  00027CBA  ECC19E            amar    *AR6, XAR1
  00027CBD  760020B8          mov     #20h, AR3
  00027CC1  76001058          mov     #10h, T1
  00027CC5  76002048          mov     #20h, T0
  00027CC9  6C02A187          call    sub_2A187  ; XREF OUT: 0x0002A187:sub_2A187
  00027CCD  EC608E            amar    BK47, XAR0  ; XREF OUT: 0x00000060:MMR_BK47
  00027CD0  6C02ACCC          call    sub_2ACCC  ; XREF OUT: 0x0002ACCC:sub_2ACCC
  00027CD4  A760              mov     BK47, T3  ; XREF OUT: 0x00000060:MMR_BK47
  00027CD6  EC208E            amar    AR0, XAR0  ; XREF OUT: 0x00000020:MMR_AR0
  00027CD9  EC609E            amar    BK47, XAR1  ; XREF OUT: 0x00000060:MMR_BK47
  00027CDC  76001048          mov     #10h, T0
  00027CE0  6C02818E          call    sub_2818E  ; XREF OUT: 0x0002818E:sub_2818E
  00027CE4  A5B4              mov     @dword_B4, T1  ; XREF OUT: 0x000000B4:dword_B4
  00027CE6  EDA4BF            mov     dbl(@dword_A4), XAR3  ; XREF OUT: 0x000000A4:dword_A4
  00027CE9  EC20AE            amar    AR0, XAR2  ; XREF OUT: 0x00000020:MMR_AR0
  00027CEC  1700F9            || mov #0Fh, BRC0
  00027CEF  D7A055            sub     @dword_A0, T1  ; XREF OUT: 0x000000A0:dword_A0
  00027CF2  4B88              || rptblocal loc_27CFC  ; XREF OUT: 0x00027CFC:loc_27CFC
  00027CF4  ED4308            mov     dbl(*AR2+), AC0
  00027CF7  5C05              sfts    AC0, T1
  00027CF9  ED6100            add     dbl(*AR3), AC0
loc_27CFC:
  ; XREF IN: 0x00027CF2(Data_Informational)
  00027CFC  EB6308            mov     AC0, dbl(*AR3+)
  00027CFF  3C09              mov     #0, AR1
  00027D01  7DFFFF99          and     #0FFFFh, AR1, AR1
  00027D05  ECE18E            amar    *AR7, XAR0
  00027D08  2F79              || max T3, AR1
  00027D0A  C9E1              mov     AR1, *AR7
  00027D0C  A4A8              mov     @dword_A8, T0  ; XREF OUT: 0x000000A8:dword_A8
  00027D0E  A5B4              mov     @dword_B4, T1  ; XREF OUT: 0x000000B4:dword_B4
  00027D10  B403              amar    *AR0+
  00027D12  EC249E            amar    AR2, XAR1  ; XREF OUT: 0x00000024:MMR_AR2
  00027D15  6C02B1DC          call    sub_2B1DC  ; XREF OUT: 0x0002B1DC:sub_2B1DC
  00027D19  1600F9            mov     #0Fh, BRC0
  00027D1C  ECE1BE            amar    *AR7, XAR3
  00027D1F  4B83              || rptblocal loc_27D24  ; XREF OUT: 0x00027D24:loc_27D24
  00027D21  806684            mov     *AR3+, *AR5
loc_27D24:
  ; XREF IN: 0x00027D1F(Data_Informational)
  00027D24  141AD4            aadd    #1Ah, AR5
  00027D27  1404E4            aadd    #4, AR6
  00027D2A  1410F4            aadd    #10h, AR7
  00027D2D  4316              || sub #1, T2
  00027D2F  B4AFFE61          amar    *+AR5(#-19Fh)
  00027D33  6D16FF7A          bcc     loc_27CB1, T2 != #0  ; XREF OUT: 0x00027CB1:loc_27CB1
  00027D37  EC008E            amar    IER0, XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  00027D3A  EDACAF            mov     dbl(@dword_AC), XAR2  ; XREF OUT: 0x000000AC:dword_AC
  00027D3D  EC319E00CAE9      amar    *(#word_195D2), XAR1  ; XREF OUT: 0x000195D2:word_195D2
  00027D43  6C02B229          call    sub_2B229  ; XREF OUT: 0x0002B229:sub_2B229
  00027D47  EDAC8F            mov     dbl(@dword_AC), XAR0  ; XREF OUT: 0x000000AC:dword_AC
  00027D4A  EDB89F            mov     dbl(@dword_B8), XAR1  ; XREF OUT: 0x000000B8:dword_B8
  00027D4D  76005048          mov     #50h, T0
  00027D51  6C02B5D4          call    sub_2B5D4  ; XREF OUT: 0x0002B5D4:sub_2B5D4
  00027D55  A9BE              mov     @word_BE, AR1  ; XREF OUT: 0x000000BE:word_BE
  00027D57  EDB0BF            mov     dbl(@dword_B0), XAR3  ; XREF OUT: 0x000000B0:dword_B0
  00027D5A  EC00AE            amar    IER0, XAR2  ; XREF OUT: 0x00000000:MMR_IER0
  00027D5D  1700F9            || mov #0Fh, BRC0
  00027D60  1490B0            aadd    AR1, AR3
  00027D63  4B83              || rptblocal loc_27D68  ; XREF OUT: 0x00027D68:loc_27D68
  00027D65  804584            mov     *AR2+, *AR3
loc_27D68:
  ; XREF IN: 0x00027D63(Data_Informational)
  00027D68  140BB4            aadd    #0Bh, AR3
  00027D6B  F7BCFFFF          add     #-1, @word_BC  ; XREF OUT: 0x000000BC:word_BC
  00027D6F  A9BC              mov     @word_BC, AR1  ; XREF OUT: 0x000000BC:word_BC
  00027D71  F7BE0001          add     #1, @word_BE  ; XREF OUT: 0x000000BE:word_BE
  00027D75  6D19FF30          bcc     loc_27CA9, AR1 != #0  ; XREF OUT: 0x00027CA9:loc_27CA9
loc_27D79:
  ; XREF IN: 0x00027C96(Code_Near_Jump)
  00027D79  4E60              aadd    #60h, SP
  00027D7B  50F4              popboth XAR7
  00027D7D  50E4              popboth XAR6
  00027D7F  50D4              popboth XAR5
  00027D81  3A76              pop     T3, T2
  00027D83  4804              ret
