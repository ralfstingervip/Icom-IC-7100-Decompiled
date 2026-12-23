; ============================================================================
; Function: sub_2839E
; Address:  0x0002839E - 0x00028560 (size=450 bytes, chunks=1)
; Callers (1):
;   <- 0x000285A5 (sub_28560) [Code_Near_Call]
; Strings referenced (1):
;   0x000000C0: '1.00-0000'
; ============================================================================

sub_2839E:
  ; XREF IN: 0x000285A5(Code_Near_Call)
  0002839E  EC31BE00C26E      amar    *(#word_184DC), XAR3  ; XREF OUT: 0x000184DC:word_184DC
  000283A4  1600F9            mov     #0Fh, BRC0
  000283A7  3976              || psh T3, T2
  000283A9  140F84            aadd    #0Fh, AR0
  000283AC  2346              || mov T0, T2
  000283AE  7C000645          sub     #6, T1, T0
  000283B2  51D5              || pshboth XAR5
  000283B4  140FA4            aadd    #0Fh, AR2
  000283B7  51E5              || pshboth XAR6
  000283B9  140F94            aadd    #0Fh, AR1
  000283BC  51F5              || pshboth XAR7
  000283BE  4E9A              aadd    #-66h, SP
  000283C0  EBC008            mov     AC0, dbl(@g_dv_dsp_ver_1); DV DSP version string 1 (UTF-16BE): '1.00-0000'  ; XREF OUT: 0x000000C0:g_dv_dsp_ver_1
  000283C3  4763              || bset FRCT
  000283C5  AE6B              mov     *AR3(T0), AR6
  000283C7  3D10              || mov #1, AC0
  000283C9  5C09              sfts    AC0, T2
  000283CB  3D7B              || mov #7, AR3
  000283CD  EC40CE            amar    T0, XAR4  ; XREF OUT: 0x00000040:MMR_T0
  000283D0  1358B0            || cmp T1 >= AR3, TC1
  000283D3  3C4F              mov     #4, AR7
  000283D5  9EF4              xccpart !TC1
  000283D7  EC80DE            amar    RSA1H, XAR5  ; XREF OUT: 0x00000080:MMR_RSA1H
  000283DA  2304              || mov AC0, T0
  000283DC  3C2F              mov     #2, AR7
  000283DE  9EE4              xccpart TC1
  000283E0  EC00BE            amar    IER0, XAR3  ; XREF OUT: 0x00000000:MMR_IER0
  000283E3  0F0063            || rptb loc_28449  ; XREF OUT: 0x00028449:loc_28449
  000283E6  7A7FFF0A          mov     #7FFFh << #16, AC0
  000283EA  DE0105            sub     *AR0 << #16, AC0
  000283ED  7A7FFF1A          mov     #7FFFh << #16, AC1
  000283F1  5508              || sqr AC0
  000283F3  D34100            mpym    *AR2, AC0
  000283F6  B221              mov     *AR1 << #16, AC2
  000283F8  11053C            || sfts AC0, #-4
  000283FB  8D0193            sqrm    *AR0, AC3
  000283FE  EB3808            || mov AC0, dbl(*AR3+)
  00028401  7A7FFF0A          mov     #7FFFh << #16, AC0
  00028405  2721              || sub AC2, AC1
  00028407  7EFFFF00          or      #0FFFFh, AC0, AC0
  0002840B  108500            sfts    AC0, #0, AC2
  0002840E  5458              sqr     AC1
  00028410  2630              sub     AC3, AC0
  00028412  4407              mov     hi(AC0), T3
  00028414  11F530            || sfts AC3, #-16
  00028417  581C              mpy     T3, AC1, AC0
  00028419  10052F            sfts    AC0, #-17
  0002841C  2403              add     AC0, AC3
  0002841E  103510            sfts    AC3, #16, AC0
  00028421  D34100            mpym    *AR2, AC0
  00028424  10053C            sfts    AC0, #-4
  00028427  8D0A13            sqrm    *AR0-, AC1
  0002842A  EB1808            || mov AC0, dbl(*AR4+)
  0002842D  2612              sub     AC1, AC2
  0002842F  4425              mov     hi(AC2), T1
  00028431  115530            || sfts AC1, #-16
  00028434  D32108            sqrm    *AR1, AC0
  00028437  5804              mpy     T1, AC0
  00028439  10052F            sfts    AC0, #-17
  0002843C  2401              add     AC0, AC1
  0002843E  101510            sfts    AC1, #16, AC0
  00028441  D34500            mpym    *AR2-, AC0
  00028444  B425              amar    *AR1-
  00028446  11053C            || sfts AC0, #-4
loc_28449:
  ; XREF IN: 0x000283E3(Data_Informational)
  00028449  EBA308            mov     AC0, dbl(*AR5+)
  0002844C  7A7FFF0A          mov     #7FFFh << #16, AC0
  00028450  7EFFFF00          or      #0FFFFh, AC0, AC0
  00028454  EBC408            mov     AC0, dbl(@g_dv_dsp_ver_1+4); DV DSP version string 1 (UTF-16BE): '1.00-0000'  ; XREF OUT: 0x000000C4
  00028457  3D09              || mov #0, AR1
  00028459  043E4B            bcc     loc_284A7, AR6 <= #0  ; XREF OUT: 0x000284A7:loc_284A7
  0002845C  7C0001BE          sub     #1, AR6, AR3
  00028460  52BE              mov     AR3, BRC0
  00028462  EC31AE00C272      amar    *(#word_184E4), XAR2  ; XREF OUT: 0x000184E4:word_184E4
  00028468  3E1C              mov     #-1, AR4
  0002846A  3C25              mov     #2, T1
  0002846C  1600FA            mov     #0Fh, BRC1
  0002846F  2247              mov     T0, T3
  00028471  3C24              mov     #2, T0
  00028473  4AAE              rptblocal loc_284A3  ; XREF OUT: 0x000284A3:loc_284A3
  00028475  8E41AD1828F0      mov     dbl(*AR2), AC2
  0002847B  EC408E            amar    T0, XAR0  ; XREF OUT: 0x00000040:MMR_T0
  0002847E  EC80DE            amar    RSA1H, XAR5  ; XREF OUT: 0x00000080:MMR_RSA1H
  00028481  4A91              rptblocal loc_28496  ; XREF OUT: 0x00028496:loc_28496
  00028483  3D03              || mov #0, AC3
  00028485  1803B2            and     #3, AC2, AR3
  00028488  11A53E            || sfts AC2, #-2
  0002848B  ED0318            mov     dbl(*AR0+), AC1
  0002848E  13B050            || cmp AR3 == T1, TC1
  00028491  EDA118            mov     dbl(*AR5), AC1
  00028494  9EF4              xccpart !TC1
loc_28496:
  ; XREF IN: 0x00028481(Data_Informational)
  00028496  B4A7              amar    *(AR5+T0)
  00028498  2513              || add AC1, AC3
  0002849A  123800            cmp     AC3 >= AC0, TC1
  0002849D  411C              || add #1, AR4
  0002849F  22C9              mov     AR4, AR1
  000284A1  9EF4              xccpart !TC1
loc_284A3:
  ; XREF IN: 0x00028473(Data_Informational)
  000284A3  2230              mov     AC3, AC0
  000284A5  9EF4              xccpart !TC1
loc_284A7:
  ; XREF IN: 0x00028459(Code_Near_Jump)
  000284A7  EBC408            mov     AC0, dbl(@g_dv_dsp_ver_1+4); DV DSP version string 1 (UTF-16BE): '1.00-0000'  ; XREF OUT: 0x000000C4
  000284AA  3C4A              mov     #4, AR2
  000284AC  1260A0            cmp     T2 == AR2, TC1
  000284AF  046425            bcc     loc_284D7, TC1  ; XREF OUT: 0x000284D7:loc_284D7
  000284B2  3C5A              mov     #5, AR2
  000284B4  1260A0            cmp     T2 == AR2, TC1
  000284B7  046415            bcc     loc_284CF, TC1  ; XREF OUT: 0x000284CF:loc_284CF
  000284BA  3C6A              mov     #6, AR2
  000284BC  1260A0            cmp     T2 == AR2, TC1
  000284BF  EC31AE00C16A      amar    *(#word_182D4), XAR2  ; XREF OUT: 0x000182D4:word_182D4
  000284C5  9664              xcc     TC1
  000284C7  EC31AE00C12A      amar    *(#word_18254), XAR2  ; XREF OUT: 0x00018254:word_18254
  000284CD  4A0E              b       loc_284DD  ; XREF OUT: 0x000284DD:loc_284DD
loc_284CF:
  ; XREF IN: 0x000284B7(Code_Near_Jump)
  000284CF  EC31AE00C10A      amar    *(#word_18214), XAR2  ; XREF OUT: 0x00018214:word_18214
  000284D5  4A06              b       loc_284DD  ; XREF OUT: 0x000284DD:loc_284DD
loc_284D7:
  ; XREF IN: 0x000284AF(Code_Near_Jump)
  000284D7  EC31AE00C0FA      amar    *(#word_181F4), XAR2  ; XREF OUT: 0x000181F4:word_181F4
loc_284DD:
  ; XREF IN: 0x000284CD(Code_Near_Jump), 0x000284D5(Code_Near_Jump)
  000284DD  76555518          mov     #5555h, AC1
  000284E1  EDC008            mov     dbl(@g_dv_dsp_ver_1), AC0; DV DSP version string 1 (UTF-16BE): '1.00-0000'  ; XREF OUT: 0x000000C0:g_dv_dsp_ver_1
  000284E4  2810              and     AC1, AC0
  000284E6  EBC008            mov     AC0, dbl(@g_dv_dsp_ver_1); DV DSP version string 1 (UTF-16BE): '1.00-0000'  ; XREF OUT: 0x000000C0:g_dv_dsp_ver_1
  000284E9  043764            bcc     loc_28550, T3 <= #0  ; XREF OUT: 0x00028550:loc_28550
  000284EC  7C0001B7          sub     #1, T3, AR3
  000284F0  52BE              mov     AR3, BRC0
  000284F2  3C0C              mov     #0, AR4
  000284F4  1600FA            mov     #0Fh, BRC1
  000284F7  0E0050            rptb    loc_2854C  ; XREF OUT: 0x0002854C:loc_2854C
  000284FA  3D15              || mov #1, T1
  000284FC  AB41              mov     *AR2, AR3
  000284FE  7DFFFF2B          and     #0FFFFh, AR3, AC2
  00028502  EDC018            mov     dbl(@g_dv_dsp_ver_1), AC1; DV DSP version string 1 (UTF-16BE): '1.00-0000'  ; XREF OUT: 0x000000C0:g_dv_dsp_ver_1
  00028505  1B0002            || or #0, AC2, AC0
  00028508  EC008E            amar    IER0, XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  0002850B  2D10              || xor AC1, AC0
  0002850D  EC80DE            amar    RSA1H, XAR5  ; XREF OUT: 0x00000080:MMR_RSA1H
  00028510  114502            || sfts AC0, #2, AC1
  00028513  2801              and     AC0, AC1
  00028515  102510            sfts    AC2, #16, AC0
  00028518  3D03              || mov #0, AC3
  0002851A  EDC008            mov     dbl(@g_dv_dsp_ver_1), AC0; DV DSP version string 1 (UTF-16BE): '1.00-0000'  ; XREF OUT: 0x000000C0:g_dv_dsp_ver_1
  0002851D  2B01              || or AC0, AC1
  0002851F  3C00              mov     #0, AC0
  00028521  2902              || and AC0, AC2
  00028523  4A91              rptblocal loc_28538  ; XREF OUT: 0x00028538:loc_28538
  00028525  2B12              || or AC1, AC2
  00028527  1803B2            and     #3, AC2, AR3
  0002852A  11A53E            || sfts AC2, #-2
  0002852D  ED0318            mov     dbl(*AR0+), AC1
  00028530  13B050            || cmp AR3 == T1, TC1
  00028533  EDA118            mov     dbl(*AR5), AC1
  00028536  9EF4              xccpart !TC1
loc_28538:
  ; XREF IN: 0x00028523(Data_Informational)
  00028538  B4A7              amar    *(AR5+T0)
  0002853A  2513              || add AC1, AC3
  0002853C  EDC4C2            sub     dbl(@g_dv_dsp_ver_1+4), AC3, AC0; DV DSP version string 1 (UTF-16BE): '1.00-0000'  ; XREF OUT: 0x000000C4
  0002853F  22E9              mov     AR6, AR1
  00028541  9EA0              xccpart AC0 < #0
  00028543  EBC438            mov     AC3, dbl(@g_dv_dsp_ver_1+4); DV DSP version string 1 (UTF-16BE): '1.00-0000'  ; XREF OUT: 0x000000C4
  00028546  9EA0              xccpart AC0 < #0
  00028548  24C9              add     AR4, AR1
  0002854A  9EA0              xccpart AC0 < #0
loc_2854C:
  ; XREF IN: 0x000284F7(Data_Informational)
  0002854C  B443              amar    *AR2+
  0002854E  411C              || add #1, AR4
loc_28550:
  ; XREF IN: 0x000284E9(Code_Near_Jump)
  00028550  4E66              aadd    #66h, SP
  00028552  50F4              popboth XAR7
  00028554  50E4              popboth XAR6
  00028556  50D4              popboth XAR5
  00028558  3A76              pop     T3, T2
  0002855A  2290              mov     AR1, AC0
  0002855C  4662              bclr    FRCT
  0002855E  4804              ret
