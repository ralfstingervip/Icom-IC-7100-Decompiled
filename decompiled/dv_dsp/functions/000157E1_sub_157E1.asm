; ============================================================================
; Function: sub_157E1
; Address:  0x000157E1 - 0x000159DC (size=507 bytes, chunks=1)
; Callers (1):
;   <- 0x000148FF (sub_1486F) [Code_Near_Call]
; Callees (12):
;   -> 0x00010106 (sub_10106) [Code_Near_Call]
;   -> 0x0001017B (sub_1017B) [Code_Near_Call]
;   -> 0x00010BE5 (sub_10BE5) [Code_Near_Call]
;   -> 0x00010ABE (sub_10ABE) [Code_Near_Call]
;   -> 0x00014CEA (sub_14CEA) [Code_Near_Call]
;   -> 0x00014401 (sub_14401) [Code_Near_Call]
;   -> 0x000142CA (sub_142CA) [Code_Near_Call]
;   -> 0x00014198 (sub_14198) [Code_Near_Call]
;   -> 0x00013B7A (sub_13B7A) [Code_Near_Call]
;   -> 0x0001411E (sub_1411E) [Code_Near_Call]
;   -> 0x00010BFE (sub_10BFE) [Code_Near_Call]
;   -> 0x00014201 (sub_14201) [Code_Near_Call]
; ============================================================================

sub_157E1:
  ; XREF IN: 0x000148FF(Code_Near_Call)
  000157E1  4EFF              aadd    #-1, SP
  000157E3  F03100010049DC    cmp     *(#word_93B8) == #1, TC1  ; XREF OUT: 0x000093B8:word_93B8
  000157EA  047414            bcc     loc_15801, !TC1  ; XREF OUT: 0x00015801:loc_15801
  000157ED  A9310049DB        mov     *(#word_93B6), AR1  ; XREF OUT: 0x000093B6:word_93B6
  000157F2  AA310049DA        mov     *(#word_93B4), AR2  ; XREF OUT: 0x000093B4:word_93B4
  000157F7  12AC94            cmpu    AR2 != AR1, TC1
  000157FA  21                || nop
  000157FB  6264              bcc     loc_15801, TC1  ; XREF OUT: 0x00015801:loc_15801
  000157FD  6C010106          call    sub_10106  ; XREF OUT: 0x00010106:sub_10106
loc_15801:
  ; XREF IN: 0x000157EA(Code_Near_Jump), 0x000157FB(Code_Near_Jump)
  00015801  EC318E0049E8      amar    *(#word_93D0), XAR0  ; XREF OUT: 0x000093D0:word_93D0
  00015807  6C01017B          call    sub_1017B  ; XREF OUT: 0x0001017B:sub_1017B
  0001580B  3C5A              mov     #5, AR2
  0001580D  A9310049E8        mov     *(#word_93D0), AR1  ; XREF OUT: 0x000093D0:word_93D0
  00015812  1290A4            cmpu    AR1 == AR2, TC1
  00015815  21                || nop
  00015816  6D640149          bcc     loc_15963, TC1  ; XREF OUT: 0x00015963:loc_15963
  0001581A  3C6A              mov     #6, AR2
  0001581C  1290A4            cmpu    AR1 == AR2, TC1
  0001581F  21                || nop
  00015820  6D640093          bcc     loc_158B7, TC1  ; XREF OUT: 0x000158B7:loc_158B7
  00015824  3CCA              mov     #0Ch, AR2
  00015826  1290A4            cmpu    AR1 == AR2, TC1
  00015829  21                || nop
  0001582A  6D640129          bcc     loc_15957, TC1  ; XREF OUT: 0x00015957:loc_15957
  0001582E  3CFA              mov     #0Fh, AR2
  00015830  1290A4            cmpu    AR1 == AR2, TC1
  00015833  21                || nop
  00015834  6D740131          bcc     loc_15969, !TC1  ; XREF OUT: 0x00015969:loc_15969
  00015838  DC31000049ED      btst    #0, *(#word_93DA), TC1  ; XREF OUT: 0x000093DA:word_93DA
  0001583E  6D640127          bcc     loc_15969, TC1  ; XREF OUT: 0x00015969:loc_15969
  00015842  A9310049DB        mov     *(#word_93B6), AR1  ; XREF OUT: 0x000093B6:word_93B6
  00015847  AA310049DA        mov     *(#word_93B4), AR2  ; XREF OUT: 0x000093B4:word_93B4
  0001584C  12A094            cmpu    AR2 == AR1, TC1
  0001584F  21                || nop
  00015850  6D640115          bcc     loc_15969, TC1  ; XREF OUT: 0x00015969:loc_15969
  00015854  DF31050049DB      mov     uns(*(#word_93B6)), AC0  ; XREF OUT: 0x000093B6:word_93B6
  0001585A  104502            sfts    AC0, #2, AC1
  0001585D  104303            add     AC0 << #3, AC1
  00015860  7A00000A          mov     #0 << #16, AC0
  00015864  7E497A00          or      #497Ah, AC0, AC0
  00015868  2410              add     AC1, AC0
  0001586A  9008              mov     AC0, XAR0
  0001586C  4019              add     #1, AR1
  0001586E  C9310049DB        mov     AR1, *(#word_93B6)  ; XREF OUT: 0x000093B6:word_93B6
  00015873  3C8A              mov     #8, AR2
  00015875  1294A4            cmpu    AR1 < AR2, TC1
  00015878  21                || nop
  00015879  9674              xcc     !TC1
  0001587B  E631000049DB      mov     #0, *(#word_93B6)  ; XREF OUT: 0x000093B6:word_93B6
  00015881  9674              xcc     !TC1
  00015883  A9310049DB        mov     *(#word_93B6), AR1  ; XREF OUT: 0x000093B6:word_93B6
  00015888  AA310049DA        mov     *(#word_93B4), AR2  ; XREF OUT: 0x000093B4:word_93B4
  0001588D  12AC94            cmpu    AR2 != AR1, TC1
  00015890  21                || nop
  00015891  04641C            bcc     loc_158B0, TC1  ; XREF OUT: 0x000158B0:loc_158B0
  00015894  A9310049DC        mov     *(#word_93B8), AR1  ; XREF OUT: 0x000093B8:word_93B8
  00015899  041914            bcc     loc_158B0, AR1 != #0  ; XREF OUT: 0x000158B0:loc_158B0
  0001589C  46B3              bset    INTM
  0001589E  20                nop
  0001589F  20                nop
  000158A0  20                nop
  000158A1  20                nop
  000158A2  20                nop
  000158A3  A9511C0B          mov     port(#1C0Bh), AR1
  000158A7  EC0290            bset    @1, AR1
  000158AA  C9511C0B          mov     AR1, port(#1C0Bh)
  000158AE  46B2              bclr    INTM
loc_158B0:
  ; XREF IN: 0x00015891(Code_Near_Jump), 0x00015899(Code_Near_Jump)
  000158B0  6C010BE5          call    sub_10BE5  ; XREF OUT: 0x00010BE5:sub_10BE5
  000158B4  0600B2            b       loc_15969  ; XREF OUT: 0x00015969:loc_15969
loc_158B7:
  ; XREF IN: 0x00015820(Code_Near_Jump)
  000158B7  DC31000049ED      btst    #0, *(#word_93DA), TC1  ; XREF OUT: 0x000093DA:word_93DA
  000158BD  6D6400A8          bcc     loc_15969, TC1  ; XREF OUT: 0x00015969:loc_15969
  000158C1  A9310049DB        mov     *(#word_93B6), AR1  ; XREF OUT: 0x000093B6:word_93B6
  000158C6  AA310049DA        mov     *(#word_93B4), AR2  ; XREF OUT: 0x000093B4:word_93B4
  000158CB  12AC94            cmpu    AR2 != AR1, TC1
  000158CE  21                || nop
  000158CF  046420            bcc     loc_158F2, TC1  ; XREF OUT: 0x000158F2:loc_158F2
  000158D2  A9310049DC        mov     *(#word_93B8), AR1  ; XREF OUT: 0x000093B8:word_93B8
  000158D7  6D19008E          bcc     loc_15969, AR1 != #0  ; XREF OUT: 0x00015969:loc_15969
  000158DB  46B3              bset    INTM
  000158DD  20                nop
  000158DE  20                nop
  000158DF  20                nop
  000158E0  20                nop
  000158E1  20                nop
  000158E2  A9511C0B          mov     port(#1C0Bh), AR1
  000158E6  EC0290            bset    @1, AR1
  000158E9  C9511C0B          mov     AR1, port(#1C0Bh)
  000158ED  46B2              bclr    INTM
  000158EF  060077            b       loc_15969  ; XREF OUT: 0x00015969:loc_15969
loc_158F2:
  ; XREF IN: 0x000158CF(Code_Near_Jump)
  000158F2  A9310049DB        mov     *(#word_93B6), AR1  ; XREF OUT: 0x000093B6:word_93B6
  000158F7  7DFFFF09          and     #0FFFFh, AR1, AC0
  000158FB  104502            sfts    AC0, #2, AC1
  000158FE  104303            add     AC0 << #3, AC1
  00015901  7A00000A          mov     #0 << #16, AC0
  00015905  7E497A00          or      #497Ah, AC0, AC0
  00015909  2410              add     AC1, AC0
  0001590B  9008              mov     AC0, XAR0
  0001590D  4019              add     #1, AR1
  0001590F  C9310049DB        mov     AR1, *(#word_93B6)  ; XREF OUT: 0x000093B6:word_93B6
  00015914  3C8A              mov     #8, AR2
  00015916  1294A4            cmpu    AR1 < AR2, TC1
  00015919  21                || nop
  0001591A  9674              xcc     !TC1
  0001591C  E631000049DB      mov     #0, *(#word_93B6)  ; XREF OUT: 0x000093B6:word_93B6
  00015922  9674              xcc     !TC1
  00015924  A9310049DB        mov     *(#word_93B6), AR1  ; XREF OUT: 0x000093B6:word_93B6
  00015929  AA310049DA        mov     *(#word_93B4), AR2  ; XREF OUT: 0x000093B4:word_93B4
  0001592E  12AC94            cmpu    AR2 != AR1, TC1
  00015931  21                || nop
  00015932  04641C            bcc     loc_15951, TC1  ; XREF OUT: 0x00015951:loc_15951
  00015935  A9310049DC        mov     *(#word_93B8), AR1  ; XREF OUT: 0x000093B8:word_93B8
  0001593A  041914            bcc     loc_15951, AR1 != #0  ; XREF OUT: 0x00015951:loc_15951
  0001593D  46B3              bset    INTM
  0001593F  20                nop
  00015940  20                nop
  00015941  20                nop
  00015942  20                nop
  00015943  20                nop
  00015944  A9511C0B          mov     port(#1C0Bh), AR1
  00015948  EC0290            bset    @1, AR1
  0001594B  C9511C0B          mov     AR1, port(#1C0Bh)
  0001594F  46B2              bclr    INTM
loc_15951:
  ; XREF IN: 0x00015932(Code_Near_Jump), 0x0001593A(Code_Near_Jump)
  00015951  6C010ABE          call    sub_10ABE  ; XREF OUT: 0x00010ABE:sub_10ABE
  00015955  4A12              b       loc_15969  ; XREF OUT: 0x00015969:loc_15969
loc_15957:
  ; XREF IN: 0x0001582A(Code_Near_Jump)
  00015957  3C04              mov     #0, T0
  00015959  6C014CEA          call    sub_14CEA  ; XREF OUT: 0x00014CEA:sub_14CEA
  0001595D  6C014401          call    sub_14401  ; XREF OUT: 0x00014401:sub_14401
  00015961  4A06              b       loc_15969  ; XREF OUT: 0x00015969:loc_15969
loc_15963:
  ; XREF IN: 0x00015816(Code_Near_Jump)
  00015963  3C14              mov     #1, T0
  00015965  6C014CEA          call    sub_14CEA  ; XREF OUT: 0x00014CEA:sub_14CEA
loc_15969:
  ; XREF IN: 0x00015834(Code_Near_Jump), 0x0001583E(Code_Near_Jump), 0x00015850(Code_Near_Jump), 0x000158B4(Code_Near_Jump), 0x000158BD(Code_Near_Jump), 0x000158D7(Code_Near_Jump), 0x000158EF(Code_Near_Jump), 0x00015955(Code_Near_Jump), ... (+1)
  00015969  A931004A2C        mov     *(#word_9458), AR1  ; XREF OUT: 0x00009458:word_9458
  0001596E  04192D            bcc     loc_1599E, AR1 != #0  ; XREF OUT: 0x0001599E:loc_1599E
  00015971  A931004A20        mov     *(#word_9440), AR1  ; XREF OUT: 0x00009440:word_9440
  00015976  04095A            bcc     loc_159D3, AR1 == #0  ; XREF OUT: 0x000159D3:loc_159D3
  00015979  A931004A22        mov     *(#word_9444), AR1  ; XREF OUT: 0x00009444:word_9444
  0001597E  041952            bcc     loc_159D3, AR1 != #0  ; XREF OUT: 0x000159D3:loc_159D3
  00015981  A931004A1F        mov     *(#word_943E), AR1  ; XREF OUT: 0x0000943E:word_943E
  00015986  04094A            bcc     loc_159D3, AR1 == #0  ; XREF OUT: 0x000159D3:loc_159D3
  00015989  6C0142CA          call    sub_142CA  ; XREF OUT: 0x000142CA:sub_142CA
  0001598D  040443            bcc     loc_159D3, T0 == #0  ; XREF OUT: 0x000159D3:loc_159D3
  00015990  6C014198          call    sub_14198  ; XREF OUT: 0x00014198:sub_14198
  00015994  6C013B7A          call    sub_13B7A  ; XREF OUT: 0x00013B7A:sub_13B7A
  00015998  6C01411E          call    sub_1411E  ; XREF OUT: 0x0001411E:sub_1411E
  0001599C  4A35              b       loc_159D3  ; XREF OUT: 0x000159D3:loc_159D3
loc_1599E:
  ; XREF IN: 0x0001596E(Code_Near_Jump)
  0001599E  A9310049EC        mov     *(#word_93D8), AR1  ; XREF OUT: 0x000093D8:word_93D8
  000159A3  04192D            bcc     loc_159D3, AR1 != #0  ; XREF OUT: 0x000159D3:loc_159D3
  000159A6  6C0142CA          call    sub_142CA  ; XREF OUT: 0x000142CA:sub_142CA
  000159AA  040426            bcc     loc_159D3, T0 == #0  ; XREF OUT: 0x000159D3:loc_159D3
  000159AD  A931004A20        mov     *(#word_9440), AR1  ; XREF OUT: 0x00009440:word_9440
  000159B2  040916            bcc     loc_159CB, AR1 == #0  ; XREF OUT: 0x000159CB:loc_159CB
  000159B5  A931004A22        mov     *(#word_9444), AR1  ; XREF OUT: 0x00009444:word_9444
  000159BA  6799              bcc     loc_159CB, AR1 != #0  ; XREF OUT: 0x000159CB:loc_159CB
  000159BC  A931004A1F        mov     *(#word_943E), AR1  ; XREF OUT: 0x0000943E:word_943E
  000159C1  6409              bcc     loc_159CB, AR1 == #0  ; XREF OUT: 0x000159CB:loc_159CB
  000159C3  6C014198          call    sub_14198  ; XREF OUT: 0x00014198:sub_14198
  000159C7  6C013B7A          call    sub_13B7A  ; XREF OUT: 0x00013B7A:sub_13B7A
loc_159CB:
  ; XREF IN: 0x000159B2(Code_Near_Jump), 0x000159BA(Code_Near_Jump), 0x000159C1(Code_Near_Jump)
  000159CB  6C010BFE          call    sub_10BFE  ; XREF OUT: 0x00010BFE:sub_10BFE
  000159CF  6C014201          call    sub_14201  ; XREF OUT: 0x00014201:sub_14201
loc_159D3:
  ; XREF IN: 0x00015976(Code_Near_Jump), 0x0001597E(Code_Near_Jump), 0x00015986(Code_Near_Jump), 0x0001598D(Code_Near_Jump), 0x0001599C(Code_Near_Jump), 0x000159A3(Code_Near_Jump), 0x000159AA(Code_Near_Jump)
  000159D3  A4310049E9        mov     *(#word_93D2), T0  ; XREF OUT: 0x000093D2:word_93D2
  000159D8  4E01              aadd    #1, SP
  000159DA  4804              ret
