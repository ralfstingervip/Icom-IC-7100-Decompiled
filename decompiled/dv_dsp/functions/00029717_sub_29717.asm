; ============================================================================
; Function: sub_29717
; Address:  0x00029717 - 0x000298B1 (size=410 bytes, chunks=1)
; Callers (1):
;   <- 0x000254B2 (sub_253D6) [Code_Near_Call]
; Callees (6):
;   -> 0x0002410F (sub_2410F) [Code_Near_Call]
;   -> 0x00024538 (sub_24538) [Code_Near_Call]
;   -> 0x000244D7 (sub_244D7) [Code_Near_Call]
;   -> 0x00028327 (sub_28327) [Code_Near_Call]
;   -> 0x00024152 (sub_24152) [Code_Near_Call]
;   -> 0x00028338 (sub_28338) [Code_Near_Call]
; ============================================================================

sub_29717:
  ; XREF IN: 0x000254B2(Code_Near_Call)
  00029717  5066              psh     T2
  00029719  50D5              pshboth XAR5
  0002971B  50E5              pshboth XAR6
  0002971D  50F5              pshboth XAR7
  0002971F  EC01DE            amar    *AR0, XAR5
  00029722  EC21EE            amar    *AR1, XAR6
  00029725  4EFB              aadd    #-5, SP
  00029727  EC41FE            amar    *AR2, XAR7
  0002972A  6D040116          bcc     loc_29844, T0 == #0  ; XREF OUT: 0x00029844:loc_29844
  0002972E  A9F3              mov     *AR7(short(#1)), AR1
  00029730  AAE1              mov     *AR7, AR2
  00029732  1294A0            cmp     AR1 < AR2, TC1
  00029735  67E4              bcc     loc_29746, TC1  ; XREF OUT: 0x00029746:loc_29746
  00029737  F8F70300          mpymk   *AR7(short(#3)), #3, AC0
  0002973B  AAFB              mov     *AR7(short(#5)), AR2
  0002973D  2309              || mov AC0, AR1
  0002973F  1294A0            cmp     AR1 < AR2, TC1
  00029742  6D6400FE          bcc     loc_29844, TC1  ; XREF OUT: 0x00029844:loc_29844
loc_29746:
  ; XREF IN: 0x00029735(Code_Near_Jump)
  00029746  7B001E55          add     #1Eh, T1
  0002974A  3C58              mov     #5, AR0
  0002974C  6C02410F          call    sub_2410F  ; XREF OUT: 0x0002410F:sub_2410F
  00029750  2240              mov     T0, AC0
  00029752  10450D            sfts    AC0, #13, AC1
  00029755  10430E            add     AC0 << #14, AC1
  00029758  7A16000A          mov     #1600h << #16, AC0
  0002975C  2410              add     AC1, AC0
  0002975E  EB0408            mov     AC0, dbl(ST0_55)  ; XREF OUT: 0x00000004:MMR_ST0_55
  00029761  A0E1              mov     *AR7, AC0
  00029763  10450D            sfts    AC0, #13, AC1
  00029766  10430F            add     AC0 << #15, AC1
  00029769  A9F3              mov     *AR7(short(#1)), AR1
  0002976B  451A              || mov hi(AC1), AR2
  0002976D  1294A0            cmp     AR1 < AR2, TC1
  00029770  04642C            bcc     loc_2979F, TC1  ; XREF OUT: 0x0002979F:loc_2979F
  00029773  A2FB              mov     *AR7(short(#5)), AC2
  00029775  AAF7              mov     *AR7(short(#3)), AR2
  00029777  102501            sfts    AC2, #1, AC0
  0002977A  52A0              mov     AR2, hi(AC0)
  0002977C  2309              || mov AC0, AR1
  0002977E  1E0310            mpyk    #3, AC0, AC1
  00029781  221B              mov     AC1, AR3
  00029783  12B890            cmp     AR3 >= AR1, TC1
  00029786  046416            bcc     loc_2979F, TC1  ; XREF OUT: 0x0002979F:loc_2979F
  00029789  22A9              mov     AR2, AR1
  0002978B  2291              mov     AR1, AC1
  0002978D  10150B            sfts    AC1, #11, AC0
  00029790  10130D            add     AC1 << #13, AC0
  00029793  2324              || mov AC2, T0
  00029795  6C024538          call    sub_24538  ; XREF OUT: 0x00024538:sub_24538
  00029799  2209              mov     AC0, AR1
  0002979B  4A04              b       loc_297A3  ; XREF OUT: 0x000297A3:loc_297A3
  0002979D  5391              || mov AR1, hi(AC1)
loc_2979F:
  ; XREF IN: 0x00029770(Code_Near_Jump), 0x00029786(Code_Near_Jump)
  0002979F  7A14001A          mov     #1400h << #16, AC1
loc_297A3:
  ; XREF IN: 0x0002979B(Code_Near_Jump)
  000297A3  ED0408            mov     dbl(ST0_55), AC0  ; XREF OUT: 0x00000004:MMR_ST0_55
  000297A6  2610              sub     AC1, AC0
  000297A8  EB0408            mov     AC0, dbl(ST0_55)  ; XREF OUT: 0x00000004:MMR_ST0_55
  000297AB  ED0408            mov     dbl(ST0_55), AC0  ; XREF OUT: 0x00000004:MMR_ST0_55
  000297AE  763C00A8          mov     #3C00h, AR2
  000297B2  550B              || round AC0
  000297B4  EB0408            mov     AC0, dbl(ST0_55)  ; XREF OUT: 0x00000004:MMR_ST0_55
  000297B7  A904              mov     ST0_55, AR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  000297B9  1298A0            cmp     AR1 >= AR2, TC1
  000297BC  6564              bcc     loc_297C8, TC1  ; XREF OUT: 0x000297C8:loc_297C8
  000297BE  76C40198          mov     #-3BFFh, AR1
  000297C2  2394              || mov AR1, T0
  000297C4  4A04              b       loc_297CC  ; XREF OUT: 0x000297CC:loc_297CC
  000297C6  2F94              || max AR1, T0
loc_297C8:
  ; XREF IN: 0x000297BC(Code_Near_Jump)
  000297C8  763BFF48          mov     #3BFFh, T0
loc_297CC:
  ; XREF IN: 0x000297C4(Code_Near_Jump)
  000297CC  3CF8              mov     #0Fh, AR0
  000297CE  3C55              mov     #5, T1
  000297D0  6C0244D7          call    sub_244D7  ; XREF OUT: 0x000244D7:sub_244D7
  000297D4  A0DD              mov     *AR6(short(#6)), AC0
  000297D6  AAB5              mov     *AR5(short(#2)), AR2
  000297D8  110506            || sfts AC0, #6
  000297DB  A9D5              mov     *AR6(short(#2)), AR1
  000297DD  11053C            || sfts AC0, #-4
  000297E0  10C53F            sfts    AC0, #-1, AC3
  000297E3  31A9              || min AR2, AR1
  000297E5  1A0013            or      #0, AC3, AC1
  000297E8  043959            bcc     loc_29844, AR1 <= #0  ; XREF OUT: 0x00029844:loc_29844
  000297EB  4219              sub     #1, AR1
  000297ED  529E              mov     AR1, BRC0
  000297EF  A6AD0042          mov     *AR5(#42h), T2
  000297F3  ECA1BE            amar    *AR5, XAR3
  000297F6  1408B4            aadd    #8, AR3
  000297F9  0F0046            || rptb loc_29842  ; XREF OUT: 0x00029842:loc_29842
  000297FC  76001098          mov     #10h, AR1
  00029800  B063              mov     *AR3+ << #16, AC0
  00029802  4515              || mov hi(AC1), T1
  00029804  5C09              sfts    AC0, T2
  00029806  135490            || cmp T1 < AR1, TC1
  00029809  3CF5              mov     #0Fh, T1
  0002980B  9EF4              xccpart !TC1
  0002980D  4409              mov     hi(AC0), AR1
  0002980F  124890            cmp     T0 >= AR1, TC1
  00029812  5050              sftl    T1, #1
  00029814  04642B            bcc     loc_29842, TC1  ; XREF OUT: 0x00029842:loc_29842
  00029817  3C10              mov     #1, AC0
  00029819  5C05              sfts    AC0, T1
  0002981B  EDD928            mov     dbl(*AR6(short(#4))), AC2
  0002981E  A01098            mov     mmap(@AC0L), AC0  ; XREF OUT: 0x00000010:MMR_AC0L
  00029821  2820              and     AC2, AC0
  00029823  04001C            bcc     loc_29842, AC0 == #0  ; XREF OUT: 0x00029842:loc_29842
  00029826  3C30              mov     #3, AC0
  00029828  5C05              sfts    AC0, T1
  0002982A  3609              not     AC0, AR1
  0002982C  EDB928            mov     dbl(*AR5(short(#4))), AC2
  0002982F  2390              || mov AR1, AC0
  00029831  2820              and     AC2, AC0
  00029833  EBB908            mov     AC0, dbl(*AR5(short(#4)))
  00029836  3D10              || mov #1, AC0
  00029838  EDB928            mov     dbl(*AR5(short(#4))), AC2
  0002983B  5D05              || sfts AC0, T1
  0002983D  2A20              or      AC2, AC0
  0002983F  EBB908            mov     AC0, dbl(*AR5(short(#4)))
loc_29842:
  ; XREF IN: 0x00029814(Code_Near_Jump), 0x00029823(Code_Near_Jump), 0x000297F9(Data_Informational)
  00029842  2431              add     AC3, AC1
loc_29844:
  ; XREF IN: 0x0002972A(Code_Near_Jump), 0x00029742(Code_Near_Jump), 0x000297E8(Code_Near_Jump)
  00029844  ECA1FE            amar    *AR5, XAR7
  00029847  8AB5              mov     *AR5(short(#2)), T0
  00029849  F41C08            || aadd #8, AR7
  0002984C  ECE18E            amar    *AR7, XAR0
  0002984F  6C028327          call    sub_28327  ; XREF OUT: 0x00028327:sub_28327
  00029853  A5AD0042          mov     *AR5(#42h), T1
  00029857  40A5              add     #0Ah, T1
  00029859  5C05              sfts    AC0, T1
  0002985B  760140A8          mov     #140h, AR2
  0002985F  4509              || mov hi(AC0), AR1
  00029861  12A890            cmp     AR2 >= AR1, TC1
  00029864  04643E            bcc     loc_298A5, TC1  ; XREF OUT: 0x000298A5:loc_298A5
  00029867  3C64              mov     #6, T0
  00029869  114500            || sfts AC0, #0, AC1
  0002986C  101820            exp     AC1, T2
  0002986F  3D68              || mov #6, AR0
  00029871  7A01401A          mov     #140h << #16, AC1
  00029875  EC009E            amar    IER0, XAR1  ; XREF OUT: 0x00000000:MMR_IER0
  00029878  111810            || exp AC1, T1
  0002987B  5C09              sfts    AC0, T2
  0002987D  2754              || sub T1, T0
  0002987F  2668              sub     T2, AR0
  00029881  5D55              || sfts AC1, T1
  00029883  1A0001            or      #0, AC1, AC0
  00029886  4505              || mov hi(AC0), T1
  00029888  6C024152          call    sub_24152  ; XREF OUT: 0x00024152:sub_24152
  0002988C  A4B5              mov     *AR5(short(#2)), T0
  0002988E  2345              || mov T0, T1
  00029890  ECE19E            amar    *AR7, XAR1
  00029893  ECE18E            amar    *AR7, XAR0
  00029896  6C028338          call    sub_28338  ; XREF OUT: 0x00028338:sub_28338
  0002989A  A900              mov     IER0, AR1  ; XREF OUT: 0x00000000:MMR_IER0
  0002989C  D6AD990042        add     *AR5(#42h), AR1
  000298A1  C9AD0042          mov     AR1, *AR5(#42h)
loc_298A5:
  ; XREF IN: 0x00029864(Code_Near_Jump)
  000298A5  4E05              aadd    #5, SP
  000298A7  50F4              popboth XAR7
  000298A9  50E4              popboth XAR6
  000298AB  50D4              popboth XAR5
  000298AD  5062              pop     T2
  000298AF  4804              ret
