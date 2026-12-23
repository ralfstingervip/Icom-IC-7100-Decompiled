; ============================================================================
; Function: sub_270E2
; Address:  0x000270E2 - 0x00027148 (size=102 bytes, chunks=1)
; Callers (1):
;   <- 0x00027348 (sub_27260) [Code_Near_Call]
; ============================================================================

sub_270E2:
  ; XREF IN: 0x00027348(Code_Near_Call)
  000270E2  2257              mov     T1, T3
  000270E4  3976              || psh T3, T2
  000270E6  24C7              add     AR4, T3
  000270E8  4027              add     #2, T3
  000270EA  3C10              mov     #1, AC0
  000270EC  5C0D              sfts    AC0, T3
  000270EE  2840              and     T0, AC0
  000270F0  2206              mov     AC0, T2
  000270F2  EC21BE            amar    *AR1, XAR3
  000270F5  9E06              || xcc T2 == #0
  000270F7  22C6              mov     AR4, T2
  000270F9  2656              sub     T1, T2
  000270FB  4026              add     #2, T2
  000270FD  3C10              mov     #1, AC0
  000270FF  5C09              sfts    AC0, T2
  00027101  2840              and     T0, AC0
  00027103  220C              mov     AC0, AR4
  00027105  160079            mov     #7, BRC0
  00027108  4EFF              aadd    #-1, SP
  0002710A  EC21AE            amar    *AR1, XAR2
  0002710D  9E0C              || xcc AR4 == #0
  0002710F  0E002E            rptb    loc_27140  ; XREF OUT: 0x00027140:loc_27140
  00027112  8A4185AC          mov     *AR2, T1
  00027116  12C850            cmp     AR4 >= T1, TC1
  00027119  6464              bcc     loc_27123, TC1  ; XREF OUT: 0x00027123:loc_27123
  0002711B  A621              mov     *AR1, T2
  0002711D  125460            cmp     T1 < T2, TC1
  00027120  046414            bcc     loc_27137, TC1  ; XREF OUT: 0x00027137:loc_27137
loc_27123:
  ; XREF IN: 0x00027119(Code_Near_Jump)
  00027123  12C450            cmp     AR4 < T1, TC1
  00027126  65E4              bcc     loc_27133, TC1  ; XREF OUT: 0x00027133:loc_27133
  00027128  A521              mov     *AR1, T1
  0002712A  12C850            cmp     AR4 >= T1, TC1
  0002712D  B061              mov     *AR3 << #16, AC0
  0002712F  9E74              || xcc !TC1
  00027131  6374              bcc     loc_27139, !TC1  ; XREF OUT: 0x00027139:loc_27139
loc_27133:
  ; XREF IN: 0x00027126(Code_Near_Jump)
  00027133  B021              mov     *AR1 << #16, AC0
  00027135  4A02              b       loc_27139  ; XREF OUT: 0x00027139:loc_27139
loc_27137:
  ; XREF IN: 0x00027120(Code_Near_Jump)
  00027137  B041              mov     *AR2 << #16, AC0
loc_27139:
  ; XREF IN: 0x00027131(Code_Near_Jump), 0x00027135(Code_Near_Jump)
  00027139  B423              amar    *AR1+
  0002713B  EB0308            mov     AC0, dbl(*AR0+)
  0002713E  B463              amar    *AR3+
loc_27140:
  ; XREF IN: 0x0002710F(Data_Informational)
  00027140  B443              amar    *AR2+
  00027142  4E01              aadd    #1, SP
  00027144  3A76              pop     T3, T2
  00027146  4804              ret
