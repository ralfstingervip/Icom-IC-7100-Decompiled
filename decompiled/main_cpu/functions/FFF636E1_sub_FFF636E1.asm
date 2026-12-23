; ============================================================================
; Function: sub_FFF636E1
; Address:  0xFFF636E1 - 0xFFF6386A (size=393 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6398E (sub_FFF6386A) [Code_Near_Call]
; Callees (11):
;   -> 0xFFF5CDFA (sub_FFF5CDFA) [Code_Near_Call]
;   -> 0xFFF61566 (sub_FFF61566) [Code_Near_Call]
;   -> 0xFFF5CF5E (sub_FFF5CF5E) [Code_Near_Call]
;   -> 0xFFF61C7D (sub_FFF61C7D) [Code_Near_Call]
;   -> 0xFFF6462B (sub_FFF6462B) [Code_Near_Call]
;   -> 0xFFF64684 (sub_FFF64684) [Code_Near_Call]
;   -> 0xFFF6276A (sub_FFF6276A) [Code_Near_Call]
;   -> 0xFFF643E3 (sub_FFF643E3) [Code_Near_Call]
;   -> 0xFFF6266F (sub_FFF6266F) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF6158E (sub_FFF6158E) [Code_Near_Call]
; Strings referenced (4):
;   0xFFF9CE4D: 'IC-7100 Voice TX Data'
;   0xFFF9CEF3: 'C:\\IC-7100\\VoiceTx\\voicetx1.wav'
;   0xFFF9F078: 'INFO'
;   0xFFF9F07D: 'INAM'
; ============================================================================

sub_FFF636E1:
  ; XREF IN: 0xFFF6398E(Code_Near_Call)
  FFF636E1  6E6D              pushm   r6-r13
  FFF636E3  72007CFF          add     #-84h, sp, sp
  FFF636E7  FB42D0190000      mov.l   #byte_19D0, r4  ; XREF OUT: 0x000019D0:byte_19D0
  FFF636ED  A704              mov.l   r4, 84h+var_14[sp]
  FFF636EF  E70420            mov.l   r4, 84h+var_4[sp]
  FFF636F2  EF29              mov.l   r2, r9
  FFF636F4  EF1B              mov.l   r1, r11
  FFF636F6  660A              mov.l   #0, r10
  FFF636F8  F9021D49180000    mov.l   #byte_1849, 84h+var_10[sp]  ; XREF OUT: 0x00001849:byte_1849
  FFF636FF  A780              mov.l   sp, 84h+var_C[sp]
  FFF63701  F9021F4DCEF9FF    mov.l   #aIc7100VoiceTxD, 84h+var_8[sp]; "IC-7100 Voice TX Data"  ; XREF OUT: 0xFFF9CE4D:aIc7100VoiceTxD
  FFF63708  664C              mov.l   #4, r12
loc_FFF6370A:
  ; XREF IN: 0xFFF63864(Code_Near_Jump)
  FFF6370A  EFA5              mov.l   r10, r5
  FFF6370C  FB82A8170000      mov.l   #byte_17A8, r8  ; XREF OUT: 0x000017A8:byte_17A8
  FFF63712  751518            mul     #18h, r5
  FFF63715  4B58              add     r5, r8
  FFF63717  718D01            add     #1, r8, r13
  FFF6371A  EFD1              mov.l   r13, r1
  FFF6371C  754310            mov.l   #10h, r3
  FFF6371F  754220            mov.l   #20h, r2 ; ' '
  FFF63722  7F88              sstr.b
  FFF63724  ED0120            mov.l   84h+var_4[sp], r1
  FFF63727  F9841100          mov.b   #0, 11h[r8]
  FFF6372B  F9841200          mov.b   #0, 12h[r8]
  FFF6372F  05CB96FF          bsr.a   sub_FFF5CDFA  ; XREF OUT: 0xFFF5CDFA:sub_FFF5CDFA
  FFF63733  FB12F3CEF9FF      mov.l   #aCIc7100Voicetx, r1; "C:\\IC-7100\\VoiceTx\\voicetx1.wav"  ; XREF OUT: 0xFFF9CEF3:aCIc7100Voicetx
  FFF63739  FDC5A5            shll    #5, r10, r5
  FFF6373C  AF04              mov.l   84h+var_14[sp], r4
  FFF6373E  4B51              add     r5, r1
  FFF63740  6602              mov.l   #0, r2
  FFF63742  EF93              mov.l   r9, r3
  FFF63744  0522DEFF          bsr.a   sub_FFF61566  ; XREF OUT: 0xFFF61566:sub_FFF61566
  FFF63748  E3B1              mov.l   r1, [r11]
  FFF6374A  754246            mov.l   #46h, r2 ; 'F'
  FFF6374D  051198FF          bsr.a   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
  FFF63751  6101              cmp     #0, r1
  FFF63753  3B0A01            bne.w   loc_FFF6385D  ; XREF OUT: 0xFFF6385D:loc_FFF6385D
  FFF63756  EC91              mov.l   [r9], r1
  FFF63758  3925E5            bsr.w   sub_FFF61C7D  ; XREF OUT: 0xFFF61C7D:sub_FFF61C7D
  FFF6375B  6101              cmp     #0, r1
  FFF6375D  12                beq.s   loc_FFF63767  ; XREF OUT: 0xFFF63767:loc_FFF63767
  FFF6375E  EC91              mov.l   [r9], r1
  FFF63760  AF0A              mov.l   84h+var_10[sp], r2
  FFF63762  6603              mov.l   #0, r3
  FFF63764  39C70E            bsr.w   sub_FFF6462B  ; XREF OUT: 0xFFF6462B:sub_FFF6462B
loc_FFF63767:
  ; XREF IN: 0xFFF6375D(Code_Near_Jump)
  FFF63767  6101              cmp     #0, r1
  FFF63769  1F                bne.s   loc_FFF63770  ; XREF OUT: 0xFFF63770:loc_FFF63770
  FFF6376A  F88403            mov.b   #3, [r8]
  FFF6376D  38DE00            bra.w   loc_FFF6384B  ; XREF OUT: 0xFFF6384B:loc_FFF6384B
loc_FFF63770:
  ; XREF IN: 0xFFF63769(Code_Near_Jump)
  FFF63770  FBE2D0190000      mov.l   #byte_19D0, r14  ; XREF OUT: 0x000019D0:byte_19D0
  FFF63776  E5E80405          mov.l   10h[r14], 14h[r8]
  FFF6377A  EC91              mov.l   [r9], r1
  FFF6377C  AF82              mov.l   84h+var_C[sp], r2
  FFF6377E  6603              mov.l   #0, r3
  FFF63780  39040F            bsr.w   sub_FFF64684  ; XREF OUT: 0xFFF64684:sub_FFF64684
  FFF63783  6101              cmp     #0, r1
  FFF63785  2014              beq.b   loc_FFF63799  ; XREF OUT: 0xFFF63799:loc_FFF63799
  FFF63787  A80D              mov.l   84h+var_80[sp], r5
  FFF63789  FD7895803E        divu    #3E80h, r5
  FFF6378E  75555A            cmp     #5Ah, r5 ; 'Z'
  FFF63791  2505              bleu.b  loc_FFF63796  ; XREF OUT: 0xFFF63796:loc_FFF63796
  FFF63793  75455A            mov.l   #5Ah, r5 ; 'Z'
loc_FFF63796:
  ; XREF IN: 0xFFF63791(Code_Near_Jump)
  FFF63796  C78512            mov.b   r5, 12h[r8]
loc_FFF63799:
  ; XREF IN: 0xFFF63785(Code_Near_Jump)
  FFF63799  EC93              mov.l   [r9], r3
  FFF6379B  AF81              mov.l   84h+var_C[sp], r1
  FFF6379D  6604              mov.l   #0, r4
  FFF6379F  6622              mov.l   #2, r2
  FFF637A1  39C9EF            bsr.w   sub_FFF6276A  ; XREF OUT: 0xFFF6276A:sub_FFF6276A
  FFF637A4  6101              cmp     #0, r1
  FFF637A6  3AA200            beq.w   loc_FFF63848  ; XREF OUT: 0xFFF63848:loc_FFF63848
  FFF637A9  A80C              mov.l   84h+var_80[sp], r4
  FFF637AB  714504            add     #4, r4, r5
  FFF637AE  755568            cmp     #68h, r5 ; 'h'
  FFF637B1  2507              bleu.b  loc_FFF637B8  ; XREF OUT: 0xFFF637B8:loc_FFF637B8
  FFF637B3  754468            mov.l   #68h, r4 ; 'h'
  FFF637B6  A00C              mov.l   r4, 84h+var_80[sp]
loc_FFF637B8:
  ; XREF IN: 0xFFF637B1(Code_Near_Jump)
  FFF637B8  EC03              mov.l   84h+var_84[sp], r3
  FFF637BA  EC91              mov.l   [r9], r1
  FFF637BC  710208            add     #84h+var_7C, sp, r2
  FFF637BF  39240C            bsr.w   sub_FFF643E3  ; XREF OUT: 0xFFF643E3:sub_FFF643E3
  FFF637C2  710108            add     #84h+var_7C, sp, r1
  FFF637C5  39AAEE            bsr.w   sub_FFF6266F  ; XREF OUT: 0xFFF6266F:sub_FFF6266F
  FFF637C8  EF17              mov.l   r1, r7
  FFF637CA  71060C            add     #84h+var_78, sp, r6
  FFF637CD  6141              cmp     #4, r1
  FFF637CF  2379              bltu.b  loc_FFF63848  ; XREF OUT: 0xFFF63848:loc_FFF63848
  FFF637D1  FB2278F0F9FF      mov.l   #aInfo, r2; "INFO"  ; XREF OUT: 0xFFF9F078:aInfo
  FFF637D7  6643              mov.l   #4, r3
  FFF637D9  EF61              mov.l   r6, r1
  FFF637DB  05207E01          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF637DF  6101              cmp     #0, r1
  FFF637E1  2167              bne.b   loc_FFF63848  ; XREF OUT: 0xFFF63848:loc_FFF63848
  FFF637E3  6047              sub     #4, r7
  FFF637E5  6246              add     #4, r6
  FFF637E7  2E5D              bra.b   loc_FFF63844  ; XREF OUT: 0xFFF63844:loc_FFF63844
loc_FFF637E9:
  ; XREF IN: 0xFFF63846(Code_Near_Jump)
  FFF637E9  FB227DF0F9FF      mov.l   #aInam, r2; "INAM"  ; XREF OUT: 0xFFF9F07D:aInam
  FFF637EF  6643              mov.l   #4, r3
  FFF637F1  EF61              mov.l   r6, r1
  FFF637F3  05087E01          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF637F7  6246              add     #4, r6
  FFF637F9  6101              cmp     #0, r1
  FFF637FB  2132              bne.b   loc_FFF6382D  ; XREF OUT: 0xFFF6382D:loc_FFF6382D
  FFF637FD  EF61              mov.l   r6, r1
  FFF637FF  3970EE            bsr.w   sub_FFF6266F  ; XREF OUT: 0xFFF6266F:sub_FFF6266F
  FFF63802  6211              add     #1, r1
  FFF63804  6811              shlr    #1, r1
  FFF63806  6C11              shll    #1, r1
  FFF63808  6246              add     #4, r6
  FFF6380A  755126            cmp     #26h, r1 ; '&'
  FFF6380D  233B              bltu.b  loc_FFF63848  ; XREF OUT: 0xFFF63848:loc_FFF63848
  FFF6380F  AF8A              mov.l   84h+var_8[sp], r2
  FFF63811  754315            mov.l   #15h, r3
  FFF63814  EF61              mov.l   r6, r1
  FFF63816  05E57D01          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF6381A  6101              cmp     #0, r1
  FFF6381C  212C              bne.b   loc_FFF63848  ; XREF OUT: 0xFFF63848:loc_FFF63848
  FFF6381E  EFD1              mov.l   r13, r1
  FFF63820  716216            add     #16h, r6, r2
  FFF63823  754310            mov.l   #10h, r3
  FFF63826  7F8F              smovf
  FFF63828  F88401            mov.b   #1, [r8]
  FFF6382B  2E20              bra.b   loc_FFF6384B  ; XREF OUT: 0xFFF6384B:loc_FFF6384B
loc_FFF6382D:
  ; XREF IN: 0xFFF637FB(Code_Near_Jump)
  FFF6382D  EF61              mov.l   r6, r1
  FFF6382F  3940EE            bsr.w   sub_FFF6266F  ; XREF OUT: 0xFFF6266F:sub_FFF6266F
  FFF63832  6211              add     #1, r1
  FFF63834  6811              shlr    #1, r1
  FFF63836  6C11              shll    #1, r1
  FFF63838  6087              sub     #8, r7
  FFF6383A  6246              add     #4, r6
  FFF6383C  4717              cmp     r1, r7
  FFF6383E  230A              bltu.b  loc_FFF63848  ; XREF OUT: 0xFFF63848:loc_FFF63848
  FFF63840  4317              sub     r1, r7
  FFF63842  4B16              add     r1, r6
loc_FFF63844:
  ; XREF IN: 0xFFF637E7(Code_Near_Jump)
  FFF63844  6187              cmp     #8, r7
  FFF63846  22A3              bgeu.b  loc_FFF637E9  ; XREF OUT: 0xFFF637E9:loc_FFF637E9
loc_FFF63848:
  ; XREF IN: 0xFFF637A6(Code_Near_Jump), 0xFFF637CF(Code_Near_Jump), 0xFFF637E1(Code_Near_Jump), 0xFFF6380D(Code_Near_Jump), 0xFFF6381C(Code_Near_Jump), 0xFFF6383E(Code_Near_Jump)
  FFF63848  F88402            mov.b   #2, [r8]
loc_FFF6384B:
  ; XREF IN: 0xFFF6376D(Code_Near_Jump), 0xFFF6382B(Code_Near_Jump)
  FFF6384B  EC91              mov.l   [r9], r1
  FFF6384D  6602              mov.l   #0, r2
  FFF6384F  053FDDFF          bsr.a   sub_FFF6158E  ; XREF OUT: 0xFFF6158E:sub_FFF6158E
  FFF63853  E3B1              mov.l   r1, [r11]
  FFF63855  754246            mov.l   #46h, r2 ; 'F'
  FFF63858  050697FF          bsr.a   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
  FFF6385C  0C                bra.s   loc_FFF63860  ; XREF OUT: 0xFFF63860:loc_FFF63860
loc_FFF6385D:
  ; XREF IN: 0xFFF63753(Code_Near_Jump)
  FFF6385D  F88400            mov.b   #0, [r8]
loc_FFF63860:
  ; XREF IN: 0xFFF6385C(Code_Near_Jump)
  FFF63860  621A              add     #1, r10
  FFF63862  601C              sub     #1, r12
  FFF63864  3BA6FE            bne.w   loc_FFF6370A  ; XREF OUT: 0xFFF6370A:loc_FFF6370A
  FFF63867  3F6D29            rtsd    #0A4h, r6-r13
