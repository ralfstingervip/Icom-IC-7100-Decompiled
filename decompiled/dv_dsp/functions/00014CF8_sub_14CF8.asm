; ============================================================================
; Function: sub_14CF8
; Address:  0x00014CF8 - 0x00014E58 (size=352 bytes, chunks=1)
; Callers (1):
;   <- 0x00016382 (sub_16355) [Code_Near_Call]
; Callees (8):
;   -> 0x0001457D (sub_1457D) [Code_Near_Call]
;   -> 0x00014515 (sub_14515) [Code_Near_Call]
;   -> 0x00012B3D (sub_12B3D) [Code_Near_Call]
;   -> 0x000124F9 (sub_124F9) [Code_Near_Call]
;   -> 0x000123F7 (sub_123F7) [Code_Near_Call]
;   -> 0x00012482 (sub_12482) [Code_Near_Call]
;   -> 0x00012D5C (sub_12D5C) [Code_Near_Call]
;   -> 0x0001339B (sub_1339B) [Code_Near_Call]
; ============================================================================

sub_14CF8:
  ; XREF IN: 0x00016382(Code_Near_Call)
  00014CF8  5066              psh     T2
  00014CFA  5076              psh     T3
  00014CFC  50D5              pshboth XAR5
  00014CFE  4EFA              aadd    #-6, SP
  00014D00  A931001910        mov     *(#word_3220), AR1  ; XREF OUT: 0x00003220:word_3220
  00014D05  AA31001911        mov     *(#word_3222), AR2  ; XREF OUT: 0x00003222:word_3222
  00014D0A  3C07              mov     #0, T3
  00014D0C  3C06              mov     #0, T2
  00014D0E  12A494            cmpu    AR2 < AR1, TC1
  00014D11  21                || nop
  00014D12  04642C            bcc     loc_14D41, TC1  ; XREF OUT: 0x00014D41:loc_14D41
  00014D15  1294A4            cmpu    AR1 < AR2, TC1
  00014D18  21                || nop
  00014D19  046411            bcc     loc_14D2D, TC1  ; XREF OUT: 0x00014D2D:loc_14D2D
  00014D1C  A931004A24        mov     *(#word_9448), AR1  ; XREF OUT: 0x00009448:word_9448
  00014D21  DA3199004A1E      or      *(#word_943C), AR1, AR1  ; XREF OUT: 0x0000943C:word_943C
  00014D27  041933            bcc     loc_14D5D, AR1 != #0  ; XREF OUT: 0x00014D5D:loc_14D5D
  00014D2A  060042            b       loc_14D6F  ; XREF OUT: 0x00014D6F:loc_14D6F
loc_14D2D:
  ; XREF IN: 0x00014D19(Code_Near_Jump)
  00014D2D  7607F4A8          mov     #7F4h, AR2
  00014D31  27A9              || sub AR2, AR1
  00014D33  7B080099          add     #800h, AR1
  00014D37  1294A4            cmpu    AR1 < AR2, TC1
  00014D3A  21                || nop
  00014D3B  046411            bcc     loc_14D4F, TC1  ; XREF OUT: 0x00014D4F:loc_14D4F
  00014D3E  0600DF            b       loc_14E20  ; XREF OUT: 0x00014E20:loc_14E20
loc_14D41:
  ; XREF IN: 0x00014D12(Code_Near_Jump)
  00014D41  7607F4A8          mov     #7F4h, AR2
  00014D45  27A9              || sub AR2, AR1
  00014D47  1298A4            cmpu    AR1 >= AR2, TC1
  00014D4A  21                || nop
  00014D4B  6D6400D1          bcc     loc_14E20, TC1  ; XREF OUT: 0x00014E20:loc_14E20
loc_14D4F:
  ; XREF IN: 0x00014D3B(Code_Near_Jump)
  00014D4F  A931004A24        mov     *(#word_9448), AR1  ; XREF OUT: 0x00009448:word_9448
  00014D54  DA3199004A1E      or      *(#word_943C), AR1, AR1  ; XREF OUT: 0x0000943C:word_943C
  00014D5A  040912            bcc     loc_14D6F, AR1 == #0  ; XREF OUT: 0x00014D6F:loc_14D6F
loc_14D5D:
  ; XREF IN: 0x00014D27(Code_Near_Jump)
  00014D5D  6C01457D          call    sub_1457D  ; XREF OUT: 0x0001457D:sub_1457D
  00014D61  6604              bcc     loc_14D6F, T0 == #0  ; XREF OUT: 0x00014D6F:loc_14D6F
  00014D63  6C014515          call    sub_14515  ; XREF OUT: 0x00014515:sub_14515
  00014D67  6C012B3D          call    sub_12B3D  ; XREF OUT: 0x00012B3D:sub_12B3D
  00014D6B  2247              mov     T0, T3
  00014D6D  3C16              mov     #1, T2
loc_14D6F:
  ; XREF IN: 0x00014D2A(Code_Near_Jump), 0x00014D5A(Code_Near_Jump), 0x00014D61(Code_Near_Jump)
  00014D6F  A931004A21        mov     *(#word_9442), AR1  ; XREF OUT: 0x00009442:word_9442
  00014D74  6389              bcc     loc_14D7D, AR1 == #0  ; XREF OUT: 0x00014D7D:loc_14D7D
  00014D76  A931004A22        mov     *(#word_9444), AR1  ; XREF OUT: 0x00009444:word_9444
  00014D7B  6319              bcc     loc_14D83, AR1 != #0  ; XREF OUT: 0x00014D83:loc_14D83
loc_14D7D:
  ; XREF IN: 0x00014D74(Code_Near_Jump)
  00014D7D  04161B            bcc     loc_14D9B, T2 != #0  ; XREF OUT: 0x00014D9B:loc_14D9B
  00014D80  06009D            b       loc_14E20  ; XREF OUT: 0x00014E20:loc_14E20
loc_14D83:
  ; XREF IN: 0x00014D7B(Code_Near_Jump)
  00014D83  6C0124F9          call    sub_124F9  ; XREF OUT: 0x000124F9:sub_124F9
  00014D87  6414              bcc     loc_14D91, T0 != #0  ; XREF OUT: 0x00014D91:loc_14D91
  00014D89  6D060093          bcc     loc_14E20, T2 == #0  ; XREF OUT: 0x00014E20:loc_14E20
  00014D8D  4A0A              b       loc_14D9B  ; XREF OUT: 0x00014D9B:loc_14D9B
  00014D8F  3D07              || mov #0, T3
loc_14D91:
  ; XREF IN: 0x00014D87(Code_Near_Jump)
  00014D91  6C0123F7          call    sub_123F7  ; XREF OUT: 0x000123F7:sub_123F7
  00014D95  2247              mov     T0, T3
  00014D97  6C012482          call    sub_12482  ; XREF OUT: 0x00012482:sub_12482
loc_14D9B:
  ; XREF IN: 0x00014D7D(Code_Near_Jump), 0x00014D8D(Code_Near_Jump)
  00014D9B  9048              mov     XSP, XAR0
  00014D9D  2274              mov     T3, T0
  00014D9F  6C012D5C          call    sub_12D5C  ; XREF OUT: 0x00012D5C:sub_12D5C
  00014DA3  7607D068          mov     #7D0h, T2
  00014DA7  160059            mov     #5, BRC0
  00014DAA  7607D078          mov     #7D0h, T3
  00014DAE  EC31BE000100      amar    *(#word_200), XAR3  ; XREF OUT: 0x00000200:word_200
  00014DB4  76080048          mov     #800h, T0
  00014DB8  A531001910        mov     *(#word_3220), T1  ; XREF OUT: 0x00003220:word_3220
  00014DBD  904A              mov     XSP, XAR2
  00014DBF  0F0057            || rptb loc_14E19  ; XREF OUT: 0x00014E19:loc_14E19
  00014DC2  7DFFFF15          and     #0FFFFh, T1, AC1
  00014DC6  90B0              mov     XAR3, AC0
  00014DC8  2410              add     AC1, AC0
  00014DCA  900C              mov     AC0, XAR4
  00014DCC  A941              mov     *AR2, AR1
  00014DCE  AD31001912        mov     *(#word_3224), AR5  ; XREF OUT: 0x00003224:word_3224
  00014DD3  C98D1000          mov     AR1, *AR4(#1000h)
  00014DD7  7B000195          add     #1, T1, AR1
  00014DDB  129444            cmpu    AR1 < T0, TC1
  00014DDE  21                || nop
  00014DDF  3C09              mov     #0, AR1
  00014DE1  9EF4              xccpart !TC1
  00014DE3  2295              mov     AR1, T1
  00014DE5  225C              mov     T1, AR4
  00014DE7  041D2F            bcc     loc_14E19, AR5 != #0  ; XREF OUT: 0x00014E19:loc_14E19
  00014DEA  AD31001911        mov     *(#word_3222), AR5  ; XREF OUT: 0x00003222:word_3222
  00014DEF  12D4C4            cmpu    AR5 < AR4, TC1
  00014DF2  21                || nop
  00014DF3  046415            bcc     loc_14E0B, TC1  ; XREF OUT: 0x00014E0B:loc_14E0B
  00014DF6  12C8D4            cmpu    AR4 >= AR5, TC1
  00014DF9  21                || nop
  00014DFA  04641C            bcc     loc_14E19, TC1  ; XREF OUT: 0x00014E19:loc_14E19
  00014DFD  26D9              sub     AR5, AR1
  00014DFF  7B080099          add     #800h, AR1
  00014E03  127494            cmpu    T3 < AR1, TC1
  00014E06  21                || nop
  00014E07  6564              bcc     loc_14E13, TC1  ; XREF OUT: 0x00014E13:loc_14E13
  00014E09  4A0E              b       loc_14E19  ; XREF OUT: 0x00014E19:loc_14E19
loc_14E0B:
  ; XREF IN: 0x00014DF3(Code_Near_Jump)
  00014E0B  26D9              sub     AR5, AR1
  00014E0D  126894            cmpu    T2 >= AR1, TC1
  00014E10  21                || nop
  00014E11  6364              bcc     loc_14E19, TC1  ; XREF OUT: 0x00014E19:loc_14E19
loc_14E13:
  ; XREF IN: 0x00014E07(Code_Near_Jump)
  00014E13  E63101001912      mov     #1, *(#word_3224)  ; XREF OUT: 0x00003224:word_3224
loc_14E19:
  ; XREF IN: 0x00014DE7(Code_Near_Jump), 0x00014DFA(Code_Near_Jump), 0x00014E09(Code_Near_Jump), 0x00014E11(Code_Near_Jump), 0x00014DBF(Data_Informational)
  00014E19  B443              amar    *AR2+
  00014E1B  CC31001910        mov     AR4, *(#word_3220)  ; XREF OUT: 0x00003220:word_3220
loc_14E20:
  ; XREF IN: 0x00014D3E(Code_Near_Jump), 0x00014D4B(Code_Near_Jump), 0x00014D80(Code_Near_Jump), 0x00014D89(Code_Near_Jump)
  00014E20  A931001912        mov     *(#word_3224), AR1  ; XREF OUT: 0x00003224:word_3224
  00014E25  041926            bcc     loc_14E4E, AR1 != #0  ; XREF OUT: 0x00014E4E:loc_14E4E
  00014E28  A931004A1D        mov     *(#word_943A), AR1  ; XREF OUT: 0x0000943A:word_943A
  00014E2D  9619              xcc     AR1 != #0
  00014E2F  E63100004A1D      mov     #0, *(#word_943A)  ; XREF OUT: 0x0000943A:word_943A
  00014E35  A931001913        mov     *(#word_3226), AR1  ; XREF OUT: 0x00003226:word_3226
  00014E3A  040911            bcc     loc_14E4E, AR1 == #0  ; XREF OUT: 0x00014E4E:loc_14E4E
  00014E3D  E63100001913      mov     #0, *(#word_3226)  ; XREF OUT: 0x00003226:word_3226
  00014E43  A931004A24        mov     *(#word_9448), AR1  ; XREF OUT: 0x00009448:word_9448
  00014E48  6209              bcc     loc_14E4E, AR1 == #0  ; XREF OUT: 0x00014E4E:loc_14E4E
  00014E4A  6C01339B          call    sub_1339B  ; XREF OUT: 0x0001339B:sub_1339B
loc_14E4E:
  ; XREF IN: 0x00014E25(Code_Near_Jump), 0x00014E3A(Code_Near_Jump), 0x00014E48(Code_Near_Jump)
  00014E4E  4E06              aadd    #6, SP
  00014E50  50D4              popboth XAR5
  00014E52  5072              pop     T3
  00014E54  5062              pop     T2
  00014E56  4804              ret
