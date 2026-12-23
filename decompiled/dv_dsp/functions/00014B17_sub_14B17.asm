; ============================================================================
; Function: sub_14B17
; Address:  0x00014B17 - 0x00014CEA (size=467 bytes, chunks=1)
; Callers (1):
;   <- 0x0001637E (sub_16355) [Code_Near_Call]
; Callees (5):
;   -> 0x00012A5F (sub_12A5F) [Code_Near_Call]
;   -> 0x00015091 (sub_15091) [Code_Near_Call]
;   -> 0x00014F21 (sub_14F21) [Code_Near_Call]
;   -> 0x00015A70 (sub_15A70) [Code_Near_Call]
;   -> 0x0001215D (sub_1215D) [Code_Near_Call]
; ============================================================================

sub_14B17:
  ; XREF IN: 0x0001637E(Code_Near_Call)
  00014B17  5066              psh     T2
  00014B19  5076              psh     T3
  00014B1B  50D5              pshboth XAR5
  00014B1D  50E5              pshboth XAR6
  00014B1F  50F5              pshboth XAR7
  00014B21  4EFE              aadd    #-2, SP
  00014B23  E6310000191F      mov     #0, *(#word_323E)  ; XREF OUT: 0x0000323E:word_323E
  00014B29  A631001909        mov     *(#word_3212), T2  ; XREF OUT: 0x00003212:word_3212
  00014B2E  A931001908        mov     *(#word_3210), AR1  ; XREF OUT: 0x00003210:word_3210
  00014B33  129064            cmpu    AR1 == T2, TC1
  00014B36  21                || nop
  00014B37  6D640137          bcc     loc_14C72, TC1  ; XREF OUT: 0x00014C72:loc_14C72
  00014B3B  EC31DE000100      amar    *(#word_200), XAR5  ; XREF OUT: 0x00000200:word_200
  00014B41  76003078          mov     #30h, T3
  00014B45  760030E8          mov     #30h, AR6
  00014B49  760030F8          mov     #30h, AR7
loc_14B4D:
  ; XREF IN: 0x00014C6E(Code_Near_Jump)
  00014B4D  7DFFFF16          and     #0FFFFh, T2, AC1
  00014B51  90D0              mov     XAR5, AC0
  00014B53  2410              add     AC1, AC0
  00014B55  900B              mov     AC0, XAR3
  00014B57  A46D0400          mov     *AR3(#400h), T0
  00014B5B  A931004A1E        mov     *(#word_943C), AR1  ; XREF OUT: 0x0000943C:word_943C
  00014B60  760400A8          mov     #400h, AR2
  00014B64  4016              add     #1, T2
  00014B66  1264A4            cmpu    T2 < AR2, TC1
  00014B69  21                || nop
  00014B6A  3C06              mov     #0, T2
  00014B6C  9EF4              xccpart !TC1
  00014B6E  041921            bcc     loc_14B92, AR1 != #0  ; XREF OUT: 0x00014B92:loc_14B92
  00014B71  A931004A1C        mov     *(#word_9438), AR1  ; XREF OUT: 0x00009438:word_9438
  00014B76  6D1900E0          bcc     loc_14C5A, AR1 != #0  ; XREF OUT: 0x00014C5A:loc_14C5A
  00014B7A  6C012A5F          call    sub_12A5F  ; XREF OUT: 0x00012A5F:sub_12A5F
  00014B7E  760030A8          mov     #30h, AR2
  00014B82  A93100191F        mov     *(#word_323E), AR1  ; XREF OUT: 0x0000323E:word_323E
  00014B87  1294A4            cmpu    AR1 < AR2, TC1
  00014B8A  21                || nop
  00014B8B  6D6400D6          bcc     loc_14C65, TC1  ; XREF OUT: 0x00014C65:loc_14C65
  00014B8F  0600E0            b       loc_14C72  ; XREF OUT: 0x00014C72:loc_14C72
loc_14B92:
  ; XREF IN: 0x00014B6E(Code_Near_Jump)
  00014B92  C400              mov     T0, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  00014B94  A931004A26        mov     *(#word_944C), AR1  ; XREF OUT: 0x0000944C:word_944C
  00014B99  6799              bcc     loc_14BAA, AR1 != #0  ; XREF OUT: 0x00014BAA:loc_14BAA
  00014B9B  2240              mov     T0, AC0
  00014B9D  76800040          bfxtr   #8000h, AC0, T0
  00014BA1  D60044            add     IER0, T0  ; XREF OUT: 0x00000000:MMR_IER0
  00014BA4  4444              sfts    T0, #-1
  00014BA6  2240              mov     T0, AC0
  00014BA8  C000              mov     AC0, IER0  ; XREF OUT: 0x00000000:MMR_IER0
loc_14BAA:
  ; XREF IN: 0x00014B99(Code_Near_Jump)
  00014BAA  6C015091          call    sub_15091  ; XREF OUT: 0x00015091:sub_15091
  00014BAE  6404              bcc     loc_14BB8, T0 == #0  ; XREF OUT: 0x00014BB8:loc_14BB8
  00014BB0  6C014F21          call    sub_14F21  ; XREF OUT: 0x00014F21:sub_14F21
  00014BB4  6C015A70          call    sub_15A70  ; XREF OUT: 0x00015A70:sub_15A70
loc_14BB8:
  ; XREF IN: 0x00014BAE(Code_Near_Jump)
  00014BB8  A931004A1C        mov     *(#word_9438), AR1  ; XREF OUT: 0x00009438:word_9438
  00014BBD  6D190099          bcc     loc_14C5A, AR1 != #0  ; XREF OUT: 0x00014C5A:loc_14C5A
  00014BC1  A931004A20        mov     *(#word_9440), AR1  ; XREF OUT: 0x00009440:word_9440
  00014BC6  6D090090          bcc     loc_14C5A, AR1 == #0  ; XREF OUT: 0x00014C5A:loc_14C5A
  00014BCA  A931004A22        mov     *(#word_9444), AR1  ; XREF OUT: 0x00009444:word_9444
  00014BCF  6D090087          bcc     loc_14C5A, AR1 == #0  ; XREF OUT: 0x00014C5A:loc_14C5A
  00014BD3  A931004A1F        mov     *(#word_943E), AR1  ; XREF OUT: 0x0000943E:word_943E
  00014BD8  04197F            bcc     loc_14C5A, AR1 != #0  ; XREF OUT: 0x00014C5A:loc_14C5A
  00014BDB  A931004A26        mov     *(#word_944C), AR1  ; XREF OUT: 0x0000944C:word_944C
  00014BE0  041964            bcc     loc_14C47, AR1 != #0  ; XREF OUT: 0x00014C47:loc_14C47
  00014BE3  A931001912        mov     *(#word_3224), AR1  ; XREF OUT: 0x00003224:word_3224
  00014BE8  6409              bcc     loc_14BF2, AR1 == #0  ; XREF OUT: 0x00014BF2:loc_14BF2
  00014BEA  A931004A1D        mov     *(#word_943A), AR1  ; XREF OUT: 0x0000943A:word_943A
  00014BEF  040968            bcc     loc_14C5A, AR1 == #0  ; XREF OUT: 0x00014C5A:loc_14C5A
loc_14BF2:
  ; XREF IN: 0x00014BE8(Code_Near_Jump)
  00014BF2  AA3100190D        mov     *(#word_321A), AR2  ; XREF OUT: 0x0000321A:word_321A
  00014BF7  AB3100190C        mov     *(#word_3218), AR3  ; XREF OUT: 0x00003218:word_3218
  00014BFC  12B0A4            cmpu    AR3 == AR2, TC1
  00014BFF  21                || nop
  00014C00  046457            bcc     loc_14C5A, TC1  ; XREF OUT: 0x00014C5A:loc_14C5A
  00014C03  A931001917        mov     *(#word_322E), AR1  ; XREF OUT: 0x0000322E:word_322E
loc_14C08:
  ; XREF IN: 0x00014C31(Code_Near_Jump)
  00014C08  401A              add     #1, AR2
  00014C0A  CA3100190D        mov     AR2, *(#word_321A)  ; XREF OUT: 0x0000321A:word_321A
  00014C0F  041919            bcc     loc_14C2B, AR1 != #0  ; XREF OUT: 0x00014C2B:loc_14C2B
  00014C12  E63106001917      mov     #6, *(#word_322E)  ; XREF OUT: 0x0000322E:word_322E
  00014C18  6C01215D          call    sub_1215D  ; XREF OUT: 0x0001215D:sub_1215D
  00014C1C  AB3100190C        mov     *(#word_3218), AR3  ; XREF OUT: 0x00003218:word_3218
  00014C21  AA3100190D        mov     *(#word_321A), AR2  ; XREF OUT: 0x0000321A:word_321A
  00014C26  A931001917        mov     *(#word_322E), AR1  ; XREF OUT: 0x0000322E:word_322E
loc_14C2B:
  ; XREF IN: 0x00014C0F(Code_Near_Jump)
  00014C2B  4219              sub     #1, AR1
  00014C2D  12BCA4            cmpu    AR3 != AR2, TC1
  00014C30  21                || nop
  00014C31  0464D4            bcc     loc_14C08, TC1  ; XREF OUT: 0x00014C08:loc_14C08
  00014C34  C931001917        mov     AR1, *(#word_322E)  ; XREF OUT: 0x0000322E:word_322E
  00014C39  A93100191F        mov     *(#word_323E), AR1  ; XREF OUT: 0x0000323E:word_323E
  00014C3E  1294F4            cmpu    AR1 < AR7, TC1
  00014C41  21                || nop
  00014C42  046420            bcc     loc_14C65, TC1  ; XREF OUT: 0x00014C65:loc_14C65
  00014C45  4A2B              b       loc_14C72  ; XREF OUT: 0x00014C72:loc_14C72
loc_14C47:
  ; XREF IN: 0x00014BE0(Code_Near_Jump)
  00014C47  A400              mov     IER0, T0  ; XREF OUT: 0x00000000:MMR_IER0
  00014C49  6C012A5F          call    sub_12A5F  ; XREF OUT: 0x00012A5F:sub_12A5F
  00014C4D  A93100191F        mov     *(#word_323E), AR1  ; XREF OUT: 0x0000323E:word_323E
  00014C52  1294E4            cmpu    AR1 < AR6, TC1
  00014C55  21                || nop
  00014C56  66E4              bcc     loc_14C65, TC1  ; XREF OUT: 0x00014C65:loc_14C65
  00014C58  4A18              b       loc_14C72  ; XREF OUT: 0x00014C72:loc_14C72
loc_14C5A:
  ; XREF IN: 0x00014B76(Code_Near_Jump), 0x00014BBD(Code_Near_Jump), 0x00014BC6(Code_Near_Jump), 0x00014BCF(Code_Near_Jump), 0x00014BD8(Code_Near_Jump), 0x00014BEF(Code_Near_Jump), 0x00014C00(Code_Near_Jump)
  00014C5A  A93100191F        mov     *(#word_323E), AR1  ; XREF OUT: 0x0000323E:word_323E
  00014C5F  129874            cmpu    AR1 >= T3, TC1
  00014C62  21                || nop
  00014C63  66E4              bcc     loc_14C72, TC1  ; XREF OUT: 0x00014C72:loc_14C72
loc_14C65:
  ; XREF IN: 0x00014B8B(Code_Near_Jump), 0x00014C42(Code_Near_Jump), 0x00014C56(Code_Near_Jump)
  00014C65  A931001908        mov     *(#word_3210), AR1  ; XREF OUT: 0x00003210:word_3210
  00014C6A  129C64            cmpu    AR1 != T2, TC1
  00014C6D  21                || nop
  00014C6E  6D64FEDB          bcc     loc_14B4D, TC1  ; XREF OUT: 0x00014B4D:loc_14B4D
loc_14C72:
  ; XREF IN: 0x00014B37(Code_Near_Jump), 0x00014B8F(Code_Near_Jump), 0x00014C45(Code_Near_Jump), 0x00014C58(Code_Near_Jump), 0x00014C63(Code_Near_Jump)
  00014C72  C631001909        mov     T2, *(#word_3212)  ; XREF OUT: 0x00003212:word_3212
  00014C77  A931004A1C        mov     *(#word_9438), AR1  ; XREF OUT: 0x00009438:word_9438
  00014C7C  04095D            bcc     loc_14CDC, AR1 == #0  ; XREF OUT: 0x00014CDC:loc_14CDC
  00014C7F  A63100190B        mov     *(#word_3216), T2  ; XREF OUT: 0x00003216:word_3216
  00014C84  E6310000191F      mov     #0, *(#word_323E)  ; XREF OUT: 0x0000323E:word_323E
  00014C8A  A93100190A        mov     *(#word_3214), AR1  ; XREF OUT: 0x00003214:word_3214
  00014C8F  129064            cmpu    AR1 == T2, TC1
  00014C92  21                || nop
  00014C93  046441            bcc     loc_14CD7, TC1  ; XREF OUT: 0x00014CD7:loc_14CD7
  00014C96  EC31DE000100      amar    *(#word_200), XAR5  ; XREF OUT: 0x00000200:word_200
  00014C9C  76003078          mov     #30h, T3
  00014CA0  760400E8          mov     #400h, AR6
loc_14CA4:
  ; XREF IN: 0x00014CD4(Code_Near_Jump)
  00014CA4  7DFFFF16          and     #0FFFFh, T2, AC1
  00014CA8  90D0              mov     XAR5, AC0
  00014CAA  2410              add     AC1, AC0
  00014CAC  900B              mov     AC0, XAR3
  00014CAE  A46D0800          mov     *AR3(#800h), T0
  00014CB2  4016              add     #1, T2
  00014CB4  1264E4            cmpu    T2 < AR6, TC1
  00014CB7  21                || nop
  00014CB8  3C06              mov     #0, T2
  00014CBA  9EF4              xccpart !TC1
  00014CBC  6C012A5F          call    sub_12A5F  ; XREF OUT: 0x00012A5F:sub_12A5F
  00014CC0  A93100191F        mov     *(#word_323E), AR1  ; XREF OUT: 0x0000323E:word_323E
  00014CC5  129874            cmpu    AR1 >= T3, TC1
  00014CC8  21                || nop
  00014CC9  6664              bcc     loc_14CD7, TC1  ; XREF OUT: 0x00014CD7:loc_14CD7
  00014CCB  A93100190A        mov     *(#word_3214), AR1  ; XREF OUT: 0x00003214:word_3214
  00014CD0  129C64            cmpu    AR1 != T2, TC1
  00014CD3  21                || nop
  00014CD4  0464CD            bcc     loc_14CA4, TC1  ; XREF OUT: 0x00014CA4:loc_14CA4
loc_14CD7:
  ; XREF IN: 0x00014C93(Code_Near_Jump), 0x00014CC9(Code_Near_Jump)
  00014CD7  C63100190B        mov     T2, *(#word_3216)  ; XREF OUT: 0x00003216:word_3216
loc_14CDC:
  ; XREF IN: 0x00014C7C(Code_Near_Jump)
  00014CDC  4E02              aadd    #2, SP
  00014CDE  50F4              popboth XAR7
  00014CE0  50E4              popboth XAR6
  00014CE2  50D4              popboth XAR5
  00014CE4  5072              pop     T3
  00014CE6  5062              pop     T2
  00014CE8  4804              ret
