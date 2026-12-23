; ============================================================================
; Function: sub_149C0
; Address:  0x000149C0 - 0x00014A30 (size=112 bytes, chunks=1)
; Callers (1):
;   <- 0x00016357 (sub_16355) [Code_Near_Call]
; Callees (1):
;   -> 0x00012737 (sub_12737) [Code_Near_Call]
; ============================================================================

sub_149C0:
  ; XREF IN: 0x00016357(Code_Near_Call)
  000149C0  4EF9              aadd    #-7, SP
  000149C2  A93100190E        mov     *(#word_321C), AR1  ; XREF OUT: 0x0000321C:word_321C
  000149C7  A53100190F        mov     *(#word_321E), T1  ; XREF OUT: 0x0000321E:word_321E
  000149CC  125494            cmpu    T1 < AR1, TC1
  000149CF  21                || nop
  000149D0  046418            bcc     loc_149EB, TC1  ; XREF OUT: 0x000149EB:loc_149EB
  000149D3  129854            cmpu    AR1 >= T1, TC1
  000149D6  21                || nop
  000149D7  046452            bcc     loc_14A2C, TC1  ; XREF OUT: 0x00014A2C:loc_14A2C
  000149DA  3C6A              mov     #6, AR2
  000149DC  2759              || sub T1, AR1
  000149DE  7B040099          add     #400h, AR1
  000149E2  1298A4            cmpu    AR1 >= AR2, TC1
  000149E5  21                || nop
  000149E6  6764              bcc     loc_149F6, TC1  ; XREF OUT: 0x000149F6:loc_149F6
  000149E8  060041            b       loc_14A2C  ; XREF OUT: 0x00014A2C:loc_14A2C
loc_149EB:
  ; XREF IN: 0x000149D0(Code_Near_Jump)
  000149EB  2659              sub     T1, AR1
  000149ED  3D6A              || mov #6, AR2
  000149EF  1294A4            cmpu    AR1 < AR2, TC1
  000149F2  21                || nop
  000149F3  046436            bcc     loc_14A2C, TC1  ; XREF OUT: 0x00014A2C:loc_14A2C
loc_149F6:
  ; XREF IN: 0x000149E6(Code_Near_Jump)
  000149F6  160059            mov     #5, BRC0
  000149F9  EC31BE000100      amar    *(#word_200), XAR3  ; XREF OUT: 0x00000200:word_200
  000149FF  76040098          mov     #400h, AR1
  00014A03  904A              mov     XSP, XAR2
  00014A05  4B96              || rptblocal loc_14A1D  ; XREF OUT: 0x00014A1D:loc_14A1D
  00014A07  7DFFFF15          and     #0FFFFh, T1, AC1
  00014A0B  90B0              mov     XAR3, AC0
  00014A0D  2410              add     AC1, AC0
  00014A0F  900C              mov     AC0, XAR4
  00014A11  AC8D0C00          mov     *AR4(#0C00h), AR4
  00014A15  CC43              mov     AR4, *AR2+
  00014A17  4015              add     #1, T1
  00014A19  125494            cmpu    T1 < AR1, TC1
  00014A1C  21                || nop
loc_14A1D:
  ; XREF IN: 0x00014A05(Data_Informational)
  00014A1D  3C05              mov     #0, T1
  00014A1F  9EF4              xccpart !TC1
  00014A21  C53100190F        mov     T1, *(#word_321E)  ; XREF OUT: 0x0000321E:word_321E
  00014A26  9048              mov     XSP, XAR0
  00014A28  6C012737          call    sub_12737  ; XREF OUT: 0x00012737:sub_12737
loc_14A2C:
  ; XREF IN: 0x000149D7(Code_Near_Jump), 0x000149E8(Code_Near_Jump), 0x000149F3(Code_Near_Jump)
  00014A2C  4E07              aadd    #7, SP
  00014A2E  4804              ret
