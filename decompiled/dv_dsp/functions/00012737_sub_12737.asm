; ============================================================================
; Function: sub_12737
; Address:  0x00012737 - 0x0001295E (size=551 bytes, chunks=1)
; Callers (1):
;   <- 0x00014A28 (sub_149C0) [Code_Near_Call]
; Callees (8):
;   -> 0x0000A654 (sub_A654) [Code_Near_Call]
;   -> 0x00011F4C (sub_11F4C) [Code_Near_Call]
;   -> 0x0001991B (sub_1991B) [Code_Near_Call]
;   -> 0x000124DB (sub_124DB) [Code_Near_Call]
;   -> 0x0001238E (sub_1238E) [Code_Near_Call]
;   -> 0x0001219D (sub_1219D) [Code_Near_Call]
;   -> 0x000126D3 (sub_126D3) [Code_Near_Call]
;   -> 0x000143A1 (sub_143A1) [Code_Near_Call]
; ============================================================================

sub_12737:
  ; XREF IN: 0x00014A28(Code_Near_Call)
  00012737  5066              psh     T2
  00012739  5076              psh     T3
  0001273B  50D5              pshboth XAR5
  0001273D  4EF8              aadd    #-8, SP
  0001273F  904A              mov     XSP, XAR2
  00012741  EC319E005032      amar    *(#word_A064), XAR1  ; XREF OUT: 0x0000A064:word_A064
  00012747  76005B58          mov     #5Bh, T1
  0001274B  EC31DE018000      amar    *(#word_30000), XAR5  ; XREF OUT: 0x00030000:word_30000
  00012751  ECA1BE            amar    *AR5, XAR3
  00012754  B46F0172          amar    *+AR3(#172h)
  00012758  B443              amar    *AR2+
  0001275A  3D64              || mov #6, T0
  0001275C  6C00A654          call    sub_A654  ; XREF OUT: 0x0000A654:sub_A654
  00012760  A531004A0F        mov     *(#word_941E), T1  ; XREF OUT: 0x0000941E:word_941E
  00012765  A402              mov     IFR0, T0  ; XREF OUT: 0x00000002:MMR_IFR0
  00012767  08F7E2            call    sub_11F4C  ; XREF OUT: 0x00011F4C:sub_11F4C
  0001276A  2247              mov     T0, T3
  0001276C  A931018CAF        mov     *(#word_3195E), AR1  ; XREF OUT: 0x0003195E:word_3195E
  00012771  9609              xcc     AR1 == #0
  00012773  E63164018CAF      mov     #64h, *(#word_3195E)  ; XREF OUT: 0x0003195E:word_3195E
  00012779  A631018CAF        mov     *(#word_3195E), T2  ; XREF OUT: 0x0003195E:word_3195E
  0001277E  5270              mov     T3, hi(AC0)
  00012780  76006418          mov     #64h, AC1
  00012784  5908              || mpy T2, AC0
  00012786  6C01991B          call    sub_1991B  ; XREF OUT: 0x0001991B:sub_1991B
  0001278A  2204              mov     AC0, T0
  0001278C  761B7AA8          mov     #1B7Ah, AR2
  00012790  3349              || abs T0, AR1
  00012792  1298A0            cmp     AR1 >= AR2, TC1
  00012795  21                || nop
  00012796  046451            bcc     loc_127EA, TC1  ; XREF OUT: 0x000127EA:loc_127EA
  00012799  A931018CAD        mov     *(#word_3195A), AR1  ; XREF OUT: 0x0003195A:word_3195A
  0001279E  04095C            bcc     loc_127FD, AR1 == #0  ; XREF OUT: 0x000127FD:loc_127FD
  000127A1  761B7998          mov     #1B79h, AR1
  000127A5  337A              || abs T3, AR2
  000127A7  12A890            cmp     AR2 >= AR1, TC1
  000127AA  21                || nop
  000127AB  04644F            bcc     loc_127FD, TC1  ; XREF OUT: 0x000127FD:loc_127FD
  000127AE  7600F0A8          mov     #0F0h, AR2
  000127B2  A931018CAE        mov     *(#word_3195C), AR1  ; XREF OUT: 0x0003195C:word_3195C
  000127B7  1294A4            cmpu    AR1 < AR2, TC1
  000127BA  21                || nop
  000127BB  046423            bcc     loc_127E1, TC1  ; XREF OUT: 0x000127E1:loc_127E1
  000127BE  7B000196          add     #1, T2, AR1
  000127C2  C931018CAF        mov     AR1, *(#word_3195E)  ; XREF OUT: 0x0003195E:word_3195E
  000127C7  760064A8          mov     #64h, AR2
  000127CB  1294A0            cmp     AR1 < AR2, TC1
  000127CE  21                || nop
  000127CF  9674              xcc     !TC1
  000127D1  E63100018CAF      mov     #0, *(#word_3195E)  ; XREF OUT: 0x0003195E:word_3195E
  000127D7  9674              xcc     !TC1
  000127D9  E63100018CAD      mov     #0, *(#word_3195A)  ; XREF OUT: 0x0003195A:word_3195A
  000127DF  4A1C              b       loc_127FD  ; XREF OUT: 0x000127FD:loc_127FD
loc_127E1:
  ; XREF IN: 0x000127BB(Code_Near_Jump)
  000127E1  F7310001018CAE    add     #1, *(#word_3195C)  ; XREF OUT: 0x0003195C:word_3195C
  000127E8  4A13              b       loc_127FD  ; XREF OUT: 0x000127FD:loc_127FD
loc_127EA:
  ; XREF IN: 0x00012796(Code_Near_Jump)
  000127EA  E63101018CAD      mov     #1, *(#word_3195A)  ; XREF OUT: 0x0003195A:word_3195A
  000127F0  E63100018CAE      mov     #0, *(#word_3195C)  ; XREF OUT: 0x0003195C:word_3195C
  000127F6  F731FFFE018CAF    add     #-2, *(#word_3195E)  ; XREF OUT: 0x0003195E:word_3195E
loc_127FD:
  ; XREF IN: 0x0001279E(Code_Near_Jump), 0x000127AB(Code_Near_Jump), 0x000127DF(Code_Near_Jump), 0x000127E8(Code_Near_Jump)
  000127FD  3C45              mov     #4, T1
  000127FF  08F74A            call    sub_11F4C  ; XREF OUT: 0x00011F4C:sub_11F4C
  00012802  2246              mov     T0, T2
  00012804  2260              mov     T2, AC0
  00012806  76800090          bfxtr   #8000h, AC0, AR1
  0001280A  2469              add     T2, AR1
  0001280C  4449              sfts    AR1, #-1
  0001280E  2290              mov     AR1, AC0
  00012810  A931004A2C        mov     *(#word_9458), AR1  ; XREF OUT: 0x00009458:word_9458
  00012815  04091E            bcc     loc_12836, AR1 == #0  ; XREF OUT: 0x00012836:loc_12836
  00012818  A931004A21        mov     *(#word_9442), AR1  ; XREF OUT: 0x00009442:word_9442
  0001281D  040916            bcc     loc_12836, AR1 == #0  ; XREF OUT: 0x00012836:loc_12836
  00012820  A931004A22        mov     *(#word_9444), AR1  ; XREF OUT: 0x00009444:word_9444
  00012825  6789              bcc     loc_12836, AR1 == #0  ; XREF OUT: 0x00012836:loc_12836
  00012827  08FCB1            call    sub_124DB  ; XREF OUT: 0x000124DB:sub_124DB
  0001282A  6504              bcc     loc_12836, T0 == #0  ; XREF OUT: 0x00012836:loc_12836
  0001282C  08FB5F            call    sub_1238E  ; XREF OUT: 0x0001238E:sub_1238E
  0001282F  2240              mov     T0, AC0
  00012831  104501            sfts    AC0, #1, AC1
  00012834  2216              mov     AC1, T2
loc_12836:
  ; XREF IN: 0x00012815(Code_Near_Jump), 0x0001281D(Code_Near_Jump), 0x00012825(Code_Near_Jump), 0x0001282A(Code_Near_Jump)
  00012836  A931004A20        mov     *(#word_9440), AR1  ; XREF OUT: 0x00009440:word_9440
  0001283B  040913            bcc     loc_12851, AR1 == #0  ; XREF OUT: 0x00012851:loc_12851
  0001283E  A931004A22        mov     *(#word_9444), AR1  ; XREF OUT: 0x00009444:word_9444
  00012843  6609              bcc     loc_12851, AR1 == #0  ; XREF OUT: 0x00012851:loc_12851
  00012845  A931004A1F        mov     *(#word_943E), AR1  ; XREF OUT: 0x0000943E:word_943E
  0001284A  6289              bcc     loc_12851, AR1 == #0  ; XREF OUT: 0x00012851:loc_12851
  0001284C  2204              mov     AC0, T0
  0001284E  08F94C            call    sub_1219D  ; XREF OUT: 0x0001219D:sub_1219D
loc_12851:
  ; XREF IN: 0x0001283B(Code_Near_Jump), 0x00012843(Code_Near_Jump), 0x0001284A(Code_Near_Jump)
  00012851  A931004A2C        mov     *(#word_9458), AR1  ; XREF OUT: 0x00009458:word_9458
  00012856  AA31004A1E        mov     *(#word_943C), AR2  ; XREF OUT: 0x0000943C:word_943C
  0001285B  041A48            bcc     loc_128A6, AR2 != #0  ; XREF OUT: 0x000128A6:loc_128A6
  0001285E  6D0900F2          bcc     loc_12954, AR1 == #0  ; XREF OUT: 0x00012954:loc_12954
  00012862  760140A8          mov     #140h, AR2
  00012866  A931018CA7        mov     *(#word_3194E), AR1  ; XREF OUT: 0x0003194E:word_3194E
  0001286B  1294A4            cmpu    AR1 < AR2, TC1
  0001286E  21                || nop
  0001286F  3C09              mov     #0, AR1
  00012871  9EF4              xccpart !TC1
  00012873  90D0              mov     XAR5, AC0
  00012875  7DFFFF19          and     #0FFFFh, AR1, AC1
  00012879  2410              add     AC1, AC0
  0001287B  900B              mov     AC0, XAR3
  0001287D  C66D0B67          mov     T2, *AR3(#0B67h)
  00012881  4019              add     #1, AR1
  00012883  1298A4            cmpu    AR1 >= AR2, TC1
  00012886  21                || nop
  00012887  046412            bcc     loc_1289C, TC1  ; XREF OUT: 0x0001289C:loc_1289C
  0001288A  7600A0A8          mov     #0A0h, AR2
  0001288E  1294A4            cmpu    AR1 < AR2, TC1
  00012891  21                || nop
  00012892  9674              xcc     !TC1
  00012894  E63101018CA9      mov     #1, *(#word_31952)  ; XREF OUT: 0x00031952:word_31952
  0001289A  4A02              b       loc_1289E  ; XREF OUT: 0x0001289E:loc_1289E
loc_1289C:
  ; XREF IN: 0x00012887(Code_Near_Jump)
  0001289C  3C09              mov     #0, AR1
loc_1289E:
  ; XREF IN: 0x0001289A(Code_Near_Jump)
  0001289E  C931018CA7        mov     AR1, *(#word_3194E)  ; XREF OUT: 0x0003194E:word_3194E
  000128A3  0600AE            b       loc_12954  ; XREF OUT: 0x00012954:loc_12954
loc_128A6:
  ; XREF IN: 0x0001285B(Code_Near_Jump)
  000128A6  C600              mov     T2, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  000128A8  04191B            bcc     loc_128C6, AR1 != #0  ; XREF OUT: 0x000128C6:loc_128C6
  000128AB  A931004A20        mov     *(#word_9440), AR1  ; XREF OUT: 0x00009440:word_9440
  000128B0  6D0900A0          bcc     loc_12954, AR1 == #0  ; XREF OUT: 0x00012954:loc_12954
  000128B4  A931004A22        mov     *(#word_9444), AR1  ; XREF OUT: 0x00009444:word_9444
  000128B9  6D190097          bcc     loc_12954, AR1 != #0  ; XREF OUT: 0x00012954:loc_12954
  000128BD  A931004A1F        mov     *(#word_943E), AR1  ; XREF OUT: 0x0000943E:word_943E
  000128C2  6D09008E          bcc     loc_12954, AR1 == #0  ; XREF OUT: 0x00012954:loc_12954
loc_128C6:
  ; XREF IN: 0x000128A8(Code_Near_Jump)
  000128C6  F0310001004A28    cmp     *(#word_9450) == #1, TC1  ; XREF OUT: 0x00009450:word_9450
  000128CD  E60000            mov     #0, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  000128D0  9E64              || xcc TC1
  000128D2  A000              mov     IER0, AC0  ; XREF OUT: 0x00000000:MMR_IER0
  000128D4  10053E            sfts    AC0, #-2
  000128D7  C000              mov     AC0, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  000128D9  ECA1AE            amar    *AR5, XAR2
  000128DC  9049              mov     XSP, XAR1
  000128DE  ED318F004A12      mov     dbl(*(#dword_9424)), XAR0  ; XREF OUT: 0x00009424:dword_9424
  000128E4  2204              mov     AC0, T0
  000128E6  3D15              || mov #1, T1
  000128E8  B44F01E4          amar    *+AR2(#1E4h)
  000128EC  08FDE4            call    sub_126D3  ; XREF OUT: 0x000126D3:sub_126D3
  000128EF  F9000208          mov     IER0 << #2, AC0  ; XREF OUT: 0x00000000:MMR_IER0
  000128F3  C000              mov     AC0, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  000128F5  EC31BE00530E      amar    *(#word_A61C), XAR3  ; XREF OUT: 0x0000A61C:word_A61C
  000128FB  90B0              mov     XAR3, AC0
  000128FD  ED31BF004A12      mov     dbl(*(#dword_9424)), XAR3  ; XREF OUT: 0x00009424:dword_9424
  00012903  90B1              mov     XAR3, AC1
  00012905  121004            cmpu    AC1 == AC0, TC1
  00012908  64E4              bcc     loc_12913, TC1  ; XREF OUT: 0x00012913:loc_12913
  0001290A  A400              mov     IER0, T0  ; XREF OUT: 0x00000000:MMR_IER0
  0001290C  3D65              || mov #6, T1
  0001290E  08F63B            call    sub_11F4C  ; XREF OUT: 0x00011F4C:sub_11F4C
  00012911  C400              mov     T0, IER0  ; XREF OUT: 0x00000000:MMR_IER0
loc_12913:
  ; XREF IN: 0x00012908(Code_Near_Jump)
  00012913  ED31BF004A10      mov     dbl(*(#dword_9420)), XAR3  ; XREF OUT: 0x00009420:dword_9420
  00012919  90B0              mov     XAR3, AC0
  0001291B  20                nop
  0001291C  20                nop
  0001291D  1A0020            or      #0, AC0, AC2
  00012920  EC31BE0052B7      amar    *(#word_A56E), XAR3  ; XREF OUT: 0x0000A56E:word_A56E
  00012926  90B1              mov     XAR3, AC1
  00012928  122014            cmpu    AC2 == AC1, TC1
  0001292B  3C35              mov     #3, T1
  0001292D  3C25              mov     #2, T1
  0001292F  9EE4              xccpart TC1
  00012931  A100              mov     IER0, AC1  ; XREF OUT: 0x00000000:MMR_IER0
  00012933  10553D            sfts    AC1, #-3
  00012936  C100              mov     AC1, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  00012938  9049              mov     XSP, XAR1
  0001293A  B4AF01D8          amar    *+AR5(#1D8h)
  0001293E  ECA1AE            amar    *AR5, XAR2
  00012941  2314              || mov AC1, T0
  00012943  9008              mov     AC0, XAR0
  00012945  08FD8B            call    sub_126D3  ; XREF OUT: 0x000126D3:sub_126D3
  00012948  F9000308          mov     IER0 << #3, AC0  ; XREF OUT: 0x00000000:MMR_IER0
  0001294C  C000              mov     AC0, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  0001294E  2204              mov     AC0, T0
  00012950  6C0143A1          call    sub_143A1  ; XREF OUT: 0x000143A1:sub_143A1
loc_12954:
  ; XREF IN: 0x0001285E(Code_Near_Jump), 0x000128A3(Code_Near_Jump), 0x000128B0(Code_Near_Jump), 0x000128B9(Code_Near_Jump), 0x000128C2(Code_Near_Jump)
  00012954  4E08              aadd    #8, SP
  00012956  50D4              popboth XAR5
  00012958  5072              pop     T3
  0001295A  5062              pop     T2
  0001295C  4804              ret
