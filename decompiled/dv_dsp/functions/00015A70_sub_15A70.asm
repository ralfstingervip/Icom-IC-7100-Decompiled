; ============================================================================
; Function: sub_15A70
; Address:  0x00015A70 - 0x00015CEB (size=635 bytes, chunks=1)
; Callers (1):
;   <- 0x00014BB4 (sub_14B17) [Code_Near_Call]
; Callees (22):
;   -> 0x00011E35 (sub_11E35) [Code_Near_Call]
;   -> 0x000144B0 (sub_144B0) [Code_Near_Call]
;   -> 0x00011E26 (sub_11E26) [Code_Near_Call]
;   -> 0x00010CDC (sub_10CDC) [Code_Near_Call]
;   -> 0x00014409 (sub_14409) [Code_Near_Call]
;   -> 0x00013EEE (sub_13EEE) [Code_Near_Call]
;   -> 0x00013B7A (sub_13B7A) [Code_Near_Call]
;   -> 0x000100EC (sub_100EC) [Code_Near_Call]
;   -> 0x00010046 (sub_10046) [Code_Near_Call]
;   -> 0x00013970 (sub_13970) [Code_Near_Call]
;   -> 0x00013B01 (sub_13B01) [Code_Near_Call]
;   -> 0x000139B7 (sub_139B7) [Code_Near_Call]
;   -> 0x00013A3D (sub_13A3D) [Code_Near_Call]
;   -> 0x00011D2F (sub_11D2F) [Code_Near_Call]
;   -> 0x000115E8 (sub_115E8) [Code_Near_Call]
;   -> 0x00014AE7 (sub_14AE7) [Code_Near_Call]
;   -> 0x00015A36 (sub_15A36) [Code_Near_Call]
;   -> 0x000139DA (sub_139DA) [Code_Near_Call]
;   -> 0x00013B60 (sub_13B60) [Code_Near_Call]
;   -> 0x00013A84 (sub_13A84) [Code_Near_Call]
;   -> 0x000144ED (sub_144ED) [Code_Near_Call]
;   -> 0x00013ACC (sub_13ACC) [Code_Near_Call]
; ============================================================================

sub_15A70:
  ; XREF IN: 0x00014BB4(Code_Near_Call)
  00015A70  5066              psh     T2
  00015A72  2246              mov     T0, T2
  00015A74  A9310049DD        mov     *(#word_93BA), AR1  ; XREF OUT: 0x000093BA:word_93BA
  00015A79  04193C            bcc     loc_15AB8, AR1 != #0  ; XREF OUT: 0x00015AB8:loc_15AB8
  00015A7C  EC0A68            btst    @5, T2, TC1
  00015A7F  04641F            bcc     loc_15AA1, TC1  ; XREF OUT: 0x00015AA1:loc_15AA1
  00015A82  EC0E68            btst    @7, T2, TC1
  00015A85  04742C            bcc     loc_15AB4, !TC1  ; XREF OUT: 0x00015AB4:loc_15AB4
  00015A88  E631010049DD      mov     #1, *(#word_93BA)  ; XREF OUT: 0x000093BA:word_93BA
  00015A8E  6C011E35          call    sub_11E35  ; XREF OUT: 0x00011E35:sub_11E35
  00015A92  6C0144B0          call    sub_144B0  ; XREF OUT: 0x000144B0:sub_144B0
  00015A96  A9310049DD        mov     *(#word_93BA), AR1  ; XREF OUT: 0x000093BA:word_93BA
  00015A9B  04191A            bcc     loc_15AB8, AR1 != #0  ; XREF OUT: 0x00015AB8:loc_15AB8
  00015A9E  060246            b       loc_15CE7  ; XREF OUT: 0x00015CE7:loc_15CE7
loc_15AA1:
  ; XREF IN: 0x00015A7F(Code_Near_Jump)
  00015AA1  E631010049DD      mov     #1, *(#word_93BA)  ; XREF OUT: 0x000093BA:word_93BA
  00015AA7  6C011E26          call    sub_11E26  ; XREF OUT: 0x00011E26:sub_11E26
  00015AAB  6C0144B0          call    sub_144B0  ; XREF OUT: 0x000144B0:sub_144B0
  00015AAF  A9310049DD        mov     *(#word_93BA), AR1  ; XREF OUT: 0x000093BA:word_93BA
loc_15AB4:
  ; XREF IN: 0x00015A85(Code_Near_Jump)
  00015AB4  6D09022F          bcc     loc_15CE7, AR1 == #0  ; XREF OUT: 0x00015CE7:loc_15CE7
loc_15AB8:
  ; XREF IN: 0x00015A79(Code_Near_Jump), 0x00015A9B(Code_Near_Jump)
  00015AB8  EC318E0049DF      amar    *(#word_93BE), XAR0  ; XREF OUT: 0x000093BE:word_93BE
  00015ABE  2264              mov     T2, T0
  00015AC0  6C010CDC          call    sub_10CDC  ; XREF OUT: 0x00010CDC:sub_10CDC
  00015AC4  DC31000049E3      btst    #0, *(#word_93C6), TC1  ; XREF OUT: 0x000093C6:word_93C6
  00015ACA  04745D            bcc     loc_15B2A, !TC1  ; XREF OUT: 0x00015B2A:loc_15B2A
  00015ACD  A5310049E4        mov     *(#word_93C8), T1  ; XREF OUT: 0x000093C8:word_93C8
  00015AD2  2264              mov     T2, T0
  00015AD4  6C014409          call    sub_14409  ; XREF OUT: 0x00014409:sub_14409
  00015AD8  DC31100049E3      btst    #1, *(#word_93C6), TC1  ; XREF OUT: 0x000093C6:word_93C6
  00015ADE  047449            bcc     loc_15B2A, !TC1  ; XREF OUT: 0x00015B2A:loc_15B2A
  00015AE1  A931004A21        mov     *(#word_9442), AR1  ; XREF OUT: 0x00009442:word_9442
  00015AE6  6409              bcc     loc_15AF0, AR1 == #0  ; XREF OUT: 0x00015AF0:loc_15AF0
  00015AE8  A931004A22        mov     *(#word_9444), AR1  ; XREF OUT: 0x00009444:word_9444
  00015AED  040919            bcc     loc_15B09, AR1 == #0  ; XREF OUT: 0x00015B09:loc_15B09
loc_15AF0:
  ; XREF IN: 0x00015AE6(Code_Near_Jump)
  00015AF0  A931004A24        mov     *(#word_9448), AR1  ; XREF OUT: 0x00009448:word_9448
  00015AF5  041911            bcc     loc_15B09, AR1 != #0  ; XREF OUT: 0x00015B09:loc_15B09
  00015AF8  A931004A1D        mov     *(#word_943A), AR1  ; XREF OUT: 0x0000943A:word_943A
  00015AFD  6519              bcc     loc_15B09, AR1 != #0  ; XREF OUT: 0x00015B09:loc_15B09
  00015AFF  EC318E0049EE      amar    *(#word_93DC), XAR0  ; XREF OUT: 0x000093DC:word_93DC
  00015B05  6C013EEE          call    sub_13EEE  ; XREF OUT: 0x00013EEE:sub_13EEE
loc_15B09:
  ; XREF IN: 0x00015AED(Code_Near_Jump), 0x00015AF5(Code_Near_Jump), 0x00015AFD(Code_Near_Jump)
  00015B09  A931004A20        mov     *(#word_9440), AR1  ; XREF OUT: 0x00009440:word_9440
  00015B0E  040919            bcc     loc_15B2A, AR1 == #0  ; XREF OUT: 0x00015B2A:loc_15B2A
  00015B11  A931004A22        mov     *(#word_9444), AR1  ; XREF OUT: 0x00009444:word_9444
  00015B16  041911            bcc     loc_15B2A, AR1 != #0  ; XREF OUT: 0x00015B2A:loc_15B2A
  00015B19  A931004A1F        mov     *(#word_943E), AR1  ; XREF OUT: 0x0000943E:word_943E
  00015B1E  6519              bcc     loc_15B2A, AR1 != #0  ; XREF OUT: 0x00015B2A:loc_15B2A
  00015B20  EC318E0049EE      amar    *(#word_93DC), XAR0  ; XREF OUT: 0x000093DC:word_93DC
  00015B26  6C013B7A          call    sub_13B7A  ; XREF OUT: 0x00013B7A:sub_13B7A
loc_15B2A:
  ; XREF IN: 0x00015ACA(Code_Near_Jump), 0x00015ADE(Code_Near_Jump), 0x00015B0E(Code_Near_Jump), 0x00015B16(Code_Near_Jump), 0x00015B1E(Code_Near_Jump)
  00015B2A  A9310049E5        mov     *(#word_93CA), AR1  ; XREF OUT: 0x000093CA:word_93CA
  00015B2F  EC0098            btst    @0, AR1, TC1
  00015B32  047468            bcc     loc_15B9D, !TC1  ; XREF OUT: 0x00015B9D:loc_15B9D
  00015B35  EC0298            btst    @1, AR1, TC1
  00015B38  04645E            bcc     loc_15B99, TC1  ; XREF OUT: 0x00015B99:loc_15B99
  00015B3B  6C0100EC          call    sub_100EC  ; XREF OUT: 0x000100EC:sub_100EC
  00015B3F  2246              mov     T0, T2
  00015B41  6C010046          call    sub_10046  ; XREF OUT: 0x00010046:sub_10046
  00015B45  7600C298          mov     #0C2h, AR1
  00015B49  126094            cmpu    T2 == AR1, TC1
  00015B4C  21                || nop
  00015B4D  04641B            bcc     loc_15B6B, TC1  ; XREF OUT: 0x00015B6B:loc_15B6B
  00015B50  76005198          mov     #51h, AR1
  00015B54  126494            cmpu    T2 < AR1, TC1
  00015B57  21                || nop
  00015B58  65E4              bcc     loc_15B65, TC1  ; XREF OUT: 0x00015B65:loc_15B65
  00015B5A  76005598          mov     #55h, AR1
  00015B5E  129864            cmpu    AR1 >= T2, TC1
  00015B61  21                || nop
  00015B62  046414            bcc     loc_15B79, TC1  ; XREF OUT: 0x00015B79:loc_15B79
loc_15B65:
  ; XREF IN: 0x00015B58(Code_Near_Jump)
  00015B65  6C013970          call    sub_13970  ; XREF OUT: 0x00013970:sub_13970
  00015B69  4A0E              b       loc_15B79  ; XREF OUT: 0x00015B79:loc_15B79
loc_15B6B:
  ; XREF IN: 0x00015B4D(Code_Near_Jump)
  00015B6B  7600FF98          mov     #0FFh, AR1
  00015B6F  124094            cmpu    T0 == AR1, TC1
  00015B72  21                || nop
  00015B73  6264              bcc     loc_15B79, TC1  ; XREF OUT: 0x00015B79:loc_15B79
  00015B75  6C013B01          call    sub_13B01  ; XREF OUT: 0x00013B01:sub_13B01
loc_15B79:
  ; XREF IN: 0x00015B62(Code_Near_Jump), 0x00015B69(Code_Near_Jump), 0x00015B73(Code_Near_Jump)
  00015B79  A9310049E6        mov     *(#word_93CC), AR1  ; XREF OUT: 0x000093CC:word_93CC
  00015B7E  180149            and     #1, AR1, T0
  00015B81  6C0139B7          call    sub_139B7  ; XREF OUT: 0x000139B7:sub_139B7
  00015B85  A9310049E1        mov     *(#word_93C2), AR1  ; XREF OUT: 0x000093C2:word_93C2
  00015B8A  DA31990049E2      or      *(#word_93C4), AR1, AR1  ; XREF OUT: 0x000093C4:word_93C4
  00015B90  EC0098            btst    @0, AR1, TC1
  00015B93  046418            bcc     loc_15BAE, TC1  ; XREF OUT: 0x00015BAE:loc_15BAE
  00015B96  060086            b       loc_15C1F  ; XREF OUT: 0x00015C1F:loc_15C1F
loc_15B99:
  ; XREF IN: 0x00015B38(Code_Near_Jump)
  00015B99  6C013A3D          call    sub_13A3D  ; XREF OUT: 0x00013A3D:sub_13A3D
loc_15B9D:
  ; XREF IN: 0x00015B32(Code_Near_Jump)
  00015B9D  A9310049E1        mov     *(#word_93C2), AR1  ; XREF OUT: 0x000093C2:word_93C2
  00015BA2  DA31990049E2      or      *(#word_93C4), AR1, AR1  ; XREF OUT: 0x000093C4:word_93C4
  00015BA8  EC0098            btst    @0, AR1, TC1
  00015BAB  047471            bcc     loc_15C1F, !TC1  ; XREF OUT: 0x00015C1F:loc_15C1F
loc_15BAE:
  ; XREF IN: 0x00015B93(Code_Near_Jump)
  00015BAE  6C011D2F          call    sub_11D2F  ; XREF OUT: 0x00011D2F:sub_11D2F
  00015BB2  2246              mov     T0, T2
  00015BB4  A931004A2A        mov     *(#word_9454), AR1  ; XREF OUT: 0x00009454:word_9454
  00015BB9  04192C            bcc     loc_15BE8, AR1 != #0  ; XREF OUT: 0x00015BE8:loc_15BE8
  00015BBC  DC31100049E2      btst    #1, *(#word_93C4), TC1  ; XREF OUT: 0x000093C4:word_93C4
  00015BC2  04645A            bcc     loc_15C1F, TC1  ; XREF OUT: 0x00015C1F:loc_15C1F
  00015BC5  6C0115E8          call    sub_115E8  ; XREF OUT: 0x000115E8:sub_115E8
  00015BC9  E631000049DD      mov     #0, *(#word_93BA)  ; XREF OUT: 0x000093BA:word_93BA
  00015BCF  6C014AE7          call    sub_14AE7  ; XREF OUT: 0x00014AE7:sub_14AE7
  00015BD3  08FE60            call    sub_15A36  ; XREF OUT: 0x00015A36:sub_15A36
  00015BD6  3C3A              mov     #3, AR2
  00015BD8  A9310049E0        mov     *(#word_93C0), AR1  ; XREF OUT: 0x000093C0:word_93C0
  00015BDD  129CA4            cmpu    AR1 != AR2, TC1
  00015BE0  21                || nop
  00015BE1  6D6400A8          bcc     loc_15C8D, TC1  ; XREF OUT: 0x00015C8D:loc_15C8D
  00015BE5  0600C7            b       loc_15CAF  ; XREF OUT: 0x00015CAF:loc_15CAF
loc_15BE8:
  ; XREF IN: 0x00015BB9(Code_Near_Jump)
  00015BE8  76006498          mov     #64h, AR1
  00015BEC  126090            cmp     T2 == AR1, TC1
  00015BEF  21                || nop
  00015BF0  04647A            bcc     loc_15C6D, TC1  ; XREF OUT: 0x00015C6D:loc_15C6D
  00015BF3  76006598          mov     #65h, AR1
  00015BF7  126090            cmp     T2 == AR1, TC1
  00015BFA  21                || nop
  00015BFB  046479            bcc     loc_15C77, TC1  ; XREF OUT: 0x00015C77:loc_15C77
  00015BFE  76006698          mov     #66h, AR1
  00015C02  126090            cmp     T2 == AR1, TC1
  00015C05  21                || nop
  00015C06  046464            bcc     loc_15C6D, TC1  ; XREF OUT: 0x00015C6D:loc_15C6D
  00015C09  76006798          mov     #67h, AR1
  00015C0D  126090            cmp     T2 == AR1, TC1
  00015C10  21                || nop
  00015C11  046437            bcc     loc_15C4B, TC1  ; XREF OUT: 0x00015C4B:loc_15C4B
  00015C14  76006898          mov     #68h, AR1
  00015C18  126090            cmp     T2 == AR1, TC1
  00015C1B  21                || nop
  00015C1C  046411            bcc     loc_15C30, TC1  ; XREF OUT: 0x00015C30:loc_15C30
loc_15C1F:
  ; XREF IN: 0x00015B96(Code_Near_Jump), 0x00015BAB(Code_Near_Jump), 0x00015BC2(Code_Near_Jump)
  00015C1F  3C3A              mov     #3, AR2
  00015C21  A9310049E0        mov     *(#word_93C0), AR1  ; XREF OUT: 0x000093C0:word_93C0
  00015C26  129CA4            cmpu    AR1 != AR2, TC1
  00015C29  21                || nop
  00015C2A  046460            bcc     loc_15C8D, TC1  ; XREF OUT: 0x00015C8D:loc_15C8D
  00015C2D  06007F            b       loc_15CAF  ; XREF OUT: 0x00015CAF:loc_15CAF
loc_15C30:
  ; XREF IN: 0x00015C1C(Code_Near_Jump)
  00015C30  76006458          mov     #64h, T1
  00015C34  3C14              mov     #1, T0
  00015C36  6C0139DA          call    sub_139DA  ; XREF OUT: 0x000139DA:sub_139DA
  00015C3A  3C3A              mov     #3, AR2
  00015C3C  A9310049E0        mov     *(#word_93C0), AR1  ; XREF OUT: 0x000093C0:word_93C0
  00015C41  129CA4            cmpu    AR1 != AR2, TC1
  00015C44  21                || nop
  00015C45  046445            bcc     loc_15C8D, TC1  ; XREF OUT: 0x00015C8D:loc_15C8D
  00015C48  060064            b       loc_15CAF  ; XREF OUT: 0x00015CAF:loc_15CAF
loc_15C4B:
  ; XREF IN: 0x00015C11(Code_Near_Jump)
  00015C4B  6C0115E8          call    sub_115E8  ; XREF OUT: 0x000115E8:sub_115E8
  00015C4F  E631000049DD      mov     #0, *(#word_93BA)  ; XREF OUT: 0x000093BA:word_93BA
  00015C55  6C014AE7          call    sub_14AE7  ; XREF OUT: 0x00014AE7:sub_14AE7
  00015C59  08FDDA            call    sub_15A36  ; XREF OUT: 0x00015A36:sub_15A36
  00015C5C  3C3A              mov     #3, AR2
  00015C5E  A9310049E0        mov     *(#word_93C0), AR1  ; XREF OUT: 0x000093C0:word_93C0
  00015C63  129CA4            cmpu    AR1 != AR2, TC1
  00015C66  21                || nop
  00015C67  046423            bcc     loc_15C8D, TC1  ; XREF OUT: 0x00015C8D:loc_15C8D
  00015C6A  060042            b       loc_15CAF  ; XREF OUT: 0x00015CAF:loc_15CAF
loc_15C6D:
  ; XREF IN: 0x00015BF0(Code_Near_Jump), 0x00015C06(Code_Near_Jump)
  00015C6D  6C013B60          call    sub_13B60  ; XREF OUT: 0x00013B60:sub_13B60
  00015C71  E631000049DE      mov     #0, *(#word_93BC)  ; XREF OUT: 0x000093BC:word_93BC
loc_15C77:
  ; XREF IN: 0x00015BFB(Code_Near_Jump)
  00015C77  3C04              mov     #0, T0
  00015C79  2365              || mov T2, T1
  00015C7B  6C0139DA          call    sub_139DA  ; XREF OUT: 0x000139DA:sub_139DA
  00015C7F  3C3A              mov     #3, AR2
  00015C81  A9310049E0        mov     *(#word_93C0), AR1  ; XREF OUT: 0x000093C0:word_93C0
  00015C86  1290A4            cmpu    AR1 == AR2, TC1
  00015C89  21                || nop
  00015C8A  046422            bcc     loc_15CAF, TC1  ; XREF OUT: 0x00015CAF:loc_15CAF
loc_15C8D:
  ; XREF IN: 0x00015BE1(Code_Near_Jump), 0x00015C2A(Code_Near_Jump), 0x00015C45(Code_Near_Jump), 0x00015C67(Code_Near_Jump)
  00015C8D  040925            bcc     loc_15CB5, AR1 == #0  ; XREF OUT: 0x00015CB5:loc_15CB5
  00015C90  3C4A              mov     #4, AR2
  00015C92  1290A4            cmpu    AR1 == AR2, TC1
  00015C95  21                || nop
  00015C96  046416            bcc     loc_15CAF, TC1  ; XREF OUT: 0x00015CAF:loc_15CAF
  00015C99  3C2A              mov     #2, AR2
  00015C9B  129CA4            cmpu    AR1 != AR2, TC1
  00015C9E  3D04              || mov #0, T0
  00015CA0  3C14              mov     #1, T0
  00015CA2  9EF4              xccpart !TC1
  00015CA4  04042C            bcc     loc_15CD3, T0 == #0  ; XREF OUT: 0x00015CD3:loc_15CD3
  00015CA7  AA31004A29        mov     *(#word_9452), AR2  ; XREF OUT: 0x00009452:word_9452
  00015CAC  041A24            bcc     loc_15CD3, AR2 != #0  ; XREF OUT: 0x00015CD3:loc_15CD3
loc_15CAF:
  ; XREF IN: 0x00015BE5(Code_Near_Jump), 0x00015C2D(Code_Near_Jump), 0x00015C48(Code_Near_Jump), 0x00015C6A(Code_Near_Jump), 0x00015C8A(Code_Near_Jump), 0x00015C96(Code_Near_Jump)
  00015CAF  2294              mov     AR1, T0
  00015CB1  6C013A84          call    sub_13A84  ; XREF OUT: 0x00013A84:sub_13A84
loc_15CB5:
  ; XREF IN: 0x00015C8D(Code_Near_Jump)
  00015CB5  6C0144ED          call    sub_144ED  ; XREF OUT: 0x000144ED:sub_144ED
  00015CB9  E631000049DD      mov     #0, *(#word_93BA)  ; XREF OUT: 0x000093BA:word_93BA
  00015CBF  6C014AE7          call    sub_14AE7  ; XREF OUT: 0x00014AE7:sub_14AE7
  00015CC3  08FD70            call    sub_15A36  ; XREF OUT: 0x00015A36:sub_15A36
  00015CC6  3C04              mov     #0, T0
  00015CC8  F03100020049E0    cmp     *(#word_93C0) == #2, TC1  ; XREF OUT: 0x000093C0:word_93C0
  00015CCF  3C14              mov     #1, T0
  00015CD1  9EE4              xccpart TC1
loc_15CD3:
  ; XREF IN: 0x00015CA4(Code_Near_Jump), 0x00015CAC(Code_Near_Jump)
  00015CD3  A9310049DE        mov     *(#word_93BC), AR1  ; XREF OUT: 0x000093BC:word_93BC
  00015CD8  129044            cmpu    AR1 == T0, TC1
  00015CDB  21                || nop
  00015CDC  64E4              bcc     loc_15CE7, TC1  ; XREF OUT: 0x00015CE7:loc_15CE7
  00015CDE  C4310049DE        mov     T0, *(#word_93BC)  ; XREF OUT: 0x000093BC:word_93BC
  00015CE3  6C013ACC          call    sub_13ACC  ; XREF OUT: 0x00013ACC:sub_13ACC
loc_15CE7:
  ; XREF IN: 0x00015A9E(Code_Near_Jump), 0x00015AB4(Code_Near_Jump), 0x00015CDC(Code_Near_Jump)
  00015CE7  5062              pop     T2
  00015CE9  4804              ret
