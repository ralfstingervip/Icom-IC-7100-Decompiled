; ============================================================================
; Function: sub_1486F
; Address:  0x0001486F - 0x000149C0 (size=337 bytes, chunks=1)
; Callers (1):
;   <- 0x00016374 (sub_16355) [Code_Near_Call]
; Callees (6):
;   -> 0x000159F2 (sub_159F2) [Code_Near_Call]
;   -> 0x000157E1 (sub_157E1) [Code_Near_Call]
;   -> 0x000159EB (sub_159EB) [Code_Near_Call]
;   -> 0x0001480D (sub_1480D) [Code_Near_Call]
;   -> 0x0001483C (sub_1483C) [Code_Near_Call]
;   -> 0x00014E87 (sub_14E87) [Code_Near_Call]
; ============================================================================

sub_1486F:
  ; XREF IN: 0x00016374(Code_Near_Call)
  0001486F  5066              psh     T2
  00014871  5076              psh     T3
  00014873  50D5              pshboth XAR5
  00014875  4EF6              aadd    #-0Ah, SP
  00014877  A931001900        mov     *(#word_3200), AR1  ; XREF OUT: 0x00003200:word_3200
  0001487C  AB31001901        mov     *(#word_3202), AR3  ; XREF OUT: 0x00003202:word_3202
  00014881  12B494            cmpu    AR3 < AR1, TC1
  00014884  21                || nop
  00014885  046413            bcc     loc_1489B, TC1  ; XREF OUT: 0x0001489B:loc_1489B
  00014888  1298B4            cmpu    AR1 >= AR3, TC1
  0001488B  21                || nop
  0001488C  6D640126          bcc     loc_149B6, TC1  ; XREF OUT: 0x000149B6:loc_149B6
  00014890  26B9              sub     AR3, AR1
  00014892  7B0400A9          add     #400h, AR1, AR2
  00014896  679A              bcc     loc_148A7, AR2 != #0  ; XREF OUT: 0x000148A7:loc_148A7
  00014898  06011B            b       loc_149B6  ; XREF OUT: 0x000149B6:loc_149B6
loc_1489B:
  ; XREF IN: 0x00014885(Code_Near_Jump)
  0001489B  229A              mov     AR1, AR2
  0001489D  26BA              sub     AR3, AR2
  0001489F  1290B4            cmpu    AR1 == AR3, TC1
  000148A2  21                || nop
  000148A3  6D64010F          bcc     loc_149B6, TC1  ; XREF OUT: 0x000149B6:loc_149B6
loc_148A7:
  ; XREF IN: 0x00014896(Code_Near_Jump)
  000148A7  7603CE98          mov     #3CEh, AR1
  000148AB  12A894            cmpu    AR2 >= AR1, TC1
  000148AE  21                || nop
  000148AF  6D640103          bcc     loc_149B6, TC1  ; XREF OUT: 0x000149B6:loc_149B6
  000148B3  A931001906        mov     *(#word_320C), AR1  ; XREF OUT: 0x0000320C:word_320C
  000148B8  6D190084          bcc     loc_14940, AR1 != #0  ; XREF OUT: 0x00014940:loc_14940
  000148BC  E63101001906      mov     #1, *(#word_320C)  ; XREF OUT: 0x0000320C:word_320C
  000148C2  A931004A2E        mov     *(#word_945C), AR1  ; XREF OUT: 0x0000945C:word_945C
  000148C7  04091B            bcc     loc_148E5, AR1 == #0  ; XREF OUT: 0x000148E5:loc_148E5
  000148CA  3C1A              mov     #1, AR2
  000148CC  1290A4            cmpu    AR1 == AR2, TC1
  000148CF  21                || nop
  000148D0  046465            bcc     loc_14938, TC1  ; XREF OUT: 0x00014938:loc_14938
  000148D3  3C2A              mov     #2, AR2
  000148D5  1290A4            cmpu    AR1 == AR2, TC1
  000148D8  21                || nop
  000148D9  046452            bcc     loc_1492E, TC1  ; XREF OUT: 0x0001492E:loc_1492E
  000148DC  3C3A              mov     #3, AR2
  000148DE  1290A4            cmpu    AR1 == AR2, TC1
  000148E1  21                || nop
  000148E2  047441            bcc     loc_14926, !TC1  ; XREF OUT: 0x00014926:loc_14926
loc_148E5:
  ; XREF IN: 0x000148C7(Code_Near_Jump)
  000148E5  A931001905        mov     *(#word_320A), AR1  ; XREF OUT: 0x0000320A:word_320A
  000148EA  6609              bcc     loc_148F8, AR1 == #0  ; XREF OUT: 0x000148F8:loc_148F8
  000148EC  3C1A              mov     #1, AR2
  000148EE  1290A0            cmp     AR1 == AR2, TC1
  000148F1  21                || nop
  000148F2  046429            bcc     loc_1491E, TC1  ; XREF OUT: 0x0001491E:loc_1491E
  000148F5  060048            b       loc_14940  ; XREF OUT: 0x00014940:loc_14940
loc_148F8:
  ; XREF IN: 0x000148EA(Code_Near_Jump)
  000148F8  6C0159F2          call    sub_159F2  ; XREF OUT: 0x000159F2:sub_159F2
  000148FC  041417            bcc     loc_14916, T0 != #0  ; XREF OUT: 0x00014916:loc_14916
  000148FF  6C0157E1          call    sub_157E1  ; XREF OUT: 0x000157E1:sub_157E1
  00014903  C431001902        mov     T0, *(#word_3204)  ; XREF OUT: 0x00003204:word_3204
  00014908  6C0159EB          call    sub_159EB  ; XREF OUT: 0x000159EB:sub_159EB
  0001490C  9614              xcc     T0 != #0
  0001490E  E63100001906      mov     #0, *(#word_320C)  ; XREF OUT: 0x0000320C:word_320C
  00014914  4A2A              b       loc_14940  ; XREF OUT: 0x00014940:loc_14940
loc_14916:
  ; XREF IN: 0x000148FC(Code_Near_Jump)
  00014916  E63100001906      mov     #0, *(#word_320C)  ; XREF OUT: 0x0000320C:word_320C
  0001491C  4A22              b       loc_14940  ; XREF OUT: 0x00014940:loc_14940
loc_1491E:
  ; XREF IN: 0x000148F2(Code_Near_Jump)
  0001491E  E63100001902      mov     #0, *(#word_3204)  ; XREF OUT: 0x00003204:word_3204
  00014924  4A1A              b       loc_14940  ; XREF OUT: 0x00014940:loc_14940
loc_14926:
  ; XREF IN: 0x000148E2(Code_Near_Jump)
  00014926  E63100001906      mov     #0, *(#word_320C)  ; XREF OUT: 0x0000320C:word_320C
  0001492C  4A12              b       loc_14940  ; XREF OUT: 0x00014940:loc_14940
loc_1492E:
  ; XREF IN: 0x000148D9(Code_Near_Jump)
  0001492E  08FEDC            call    sub_1480D  ; XREF OUT: 0x0001480D:sub_1480D
  00014931  C431001902        mov     T0, *(#word_3204)  ; XREF OUT: 0x00003204:word_3204
  00014936  4A08              b       loc_14940  ; XREF OUT: 0x00014940:loc_14940
loc_14938:
  ; XREF IN: 0x000148D0(Code_Near_Jump)
  00014938  08FF01            call    sub_1483C  ; XREF OUT: 0x0001483C:sub_1483C
  0001493B  C431001902        mov     T0, *(#word_3204)  ; XREF OUT: 0x00003204:word_3204
loc_14940:
  ; XREF IN: 0x000148B8(Code_Near_Jump), 0x000148F5(Code_Near_Jump), 0x00014914(Code_Near_Jump), 0x0001491C(Code_Near_Jump), 0x00014924(Code_Near_Jump), 0x0001492C(Code_Near_Jump), 0x00014936(Code_Near_Jump)
  00014940  6C0159EB          call    sub_159EB  ; XREF OUT: 0x000159EB:sub_159EB
  00014944  04146F            bcc     loc_149B6, T0 != #0  ; XREF OUT: 0x000149B6:loc_149B6
  00014947  A931001906        mov     *(#word_320C), AR1  ; XREF OUT: 0x0000320C:word_320C
  0001494C  040967            bcc     loc_149B6, AR1 == #0  ; XREF OUT: 0x000149B6:loc_149B6
  0001494F  9048              mov     XSP, XAR0
  00014951  A431001902        mov     *(#word_3204), T0  ; XREF OUT: 0x00003204:word_3204
  00014956  6C014E87          call    sub_14E87  ; XREF OUT: 0x00014E87:sub_14E87
  0001495A  76039C68          mov     #39Ch, T2
  0001495E  76040078          mov     #400h, T3
  00014962  160099            mov     #9, BRC0
  00014965  EC31BE000100      amar    *(#word_200), XAR3  ; XREF OUT: 0x00000200:word_200
  0001496B  A531001907        mov     *(#word_320E), T1  ; XREF OUT: 0x0000320E:word_320E
  00014970  A931001900        mov     *(#word_3200), AR1  ; XREF OUT: 0x00003200:word_3200
  00014975  A431001915        mov     *(#word_322A), T0  ; XREF OUT: 0x0000322A:word_322A
  0001497A  904A              mov     XSP, XAR2
  0001497C  4BAB              || rptblocal loc_149A9  ; XREF OUT: 0x000149A9:loc_149A9
  0001497E  7DFFFF19          and     #0FFFFh, AR1, AC1
  00014982  90B0              mov     XAR3, AC0
  00014984  2410              add     AC1, AC0
  00014986  900C              mov     AC0, XAR4
  00014988  D641D4            add     *AR2, T0, AR5
  0001498B  4019              add     #1, AR1
  0001498D  CD81              mov     AR5, *AR4
  0001498F  139474            || cmpu AR1 < T3, TC1
  00014992  3C09              mov     #0, AR1
  00014994  9EF4              xccpart !TC1
  00014996  041510            bcc     loc_149A9, T1 != #0  ; XREF OUT: 0x000149A9:loc_149A9
  00014999  126894            cmpu    T2 >= AR1, TC1
  0001499C  21                || nop
  0001499D  3C15              mov     #1, T1
  0001499F  9EF4              xccpart !TC1
  000149A1  9674              xcc     !TC1
  000149A3  E63101001907      mov     #1, *(#word_320E)  ; XREF OUT: 0x0000320E:word_320E
loc_149A9:
  ; XREF IN: 0x00014996(Code_Near_Jump), 0x0001497C(Data_Informational)
  000149A9  B443              amar    *AR2+
  000149AB  C931001900        mov     AR1, *(#word_3200)  ; XREF OUT: 0x00003200:word_3200
  000149B0  E63100001906      mov     #0, *(#word_320C)  ; XREF OUT: 0x0000320C:word_320C
loc_149B6:
  ; XREF IN: 0x0001488C(Code_Near_Jump), 0x00014898(Code_Near_Jump), 0x000148A3(Code_Near_Jump), 0x000148AF(Code_Near_Jump), 0x00014944(Code_Near_Jump), 0x0001494C(Code_Near_Jump)
  000149B6  4E0A              aadd    #0Ah, SP
  000149B8  50D4              popboth XAR5
  000149BA  5072              pop     T3
  000149BC  5062              pop     T2
  000149BE  4804              ret
