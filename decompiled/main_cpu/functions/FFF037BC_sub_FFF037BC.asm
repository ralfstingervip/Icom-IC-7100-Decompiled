; ============================================================================
; Function: sub_FFF037BC
; Address:  0xFFF037BC - 0xFFF038F8 (size=316 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF09D01 (sub_FFF09CC7) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF031AC (sub_FFF031AC) [Code_Near_Call]
;   -> 0xFFF038F8 (sub_FFF038F8) [Code_Near_Call]
;   -> 0xFFF04A1C (sub_FFF04A1C) [Code_Near_Call]
;   -> 0xFFF04359 (sub_FFF04359) [Code_Near_Call]
; ============================================================================

sub_FFF037BC:
  ; XREF IN: 0xFFF09D01(Code_Near_Call)
  FFF037BC  6E69              pushm   r6-r9
  FFF037BE  FB92102C0000      mov.l   #byte_2C10, r9  ; XREF OUT: 0x00002C10:byte_2C10
  FFF037C4  599506            movu.b  6[r9], r5
  FFF037C7  5B17              movu.b  r1, r7
  FFF037C9  5F26              movu.w  r2, r6
  FFF037CB  6618              mov.l   #1, r8
  FFF037CD  6105              cmp     #0, r5
  FFF037CF  3B2401            bne.w   loc_FFF038F3  ; XREF OUT: 0xFFF038F3:loc_FFF038F3
  FFF037D2  EF71              mov.l   r7, r1
  FFF037D4  39D8F9            bsr.w   sub_FFF031AC  ; XREF OUT: 0xFFF031AC:sub_FFF031AC
  FFF037D7  6101              cmp     #0, r1
  FFF037D9  3A1A01            beq.w   loc_FFF038F3  ; XREF OUT: 0xFFF038F3:loc_FFF038F3
  FFF037DC  7115FF            add     #-1, r1, r5
  FFF037DF  61F5              cmp     #0Fh, r5
  FFF037E1  2505              bleu.b  loc_FFF037E6  ; XREF OUT: 0xFFF037E6:loc_FFF037E6
  FFF037E3  381001            bra.w   loc_FFF038F3  ; XREF OUT: 0xFFF038F3:loc_FFF038F3
loc_FFF037E6:
  ; XREF IN: 0xFFF037E1(Code_Near_Jump)
  FFF037E6  FBE244FAF9FF      mov.l   #unk_FFF9FA44, r14  ; XREF OUT: 0xFFF9FA44:unk_FFF9FA44
  FFF037EC  FE55EE            mov.w   [r5, r14], r14
  FFF037EF  7F4E              bra.l   r14
  FFF037F1  7556FF            cmp     #-1, r6
  FFF037F4  2B05              ble.b   loc_FFF037F9  ; XREF OUT: 0xFFF037F9:loc_FFF037F9
  FFF037F6  38FD00            bra.w   loc_FFF038F3  ; XREF OUT: 0xFFF038F3:loc_FFF038F3
loc_FFF037F9:
  ; XREF IN: 0xFFF037F4(Code_Near_Jump)
  FFF037F9  FB42BCD50000      mov.l   #byte_D5BC, r4  ; XREF OUT: 0x0000D5BC:byte_D5BC
  FFF037FF  C346              mov.b   r6, [r4]
  FFF03801  38BA00            bra.w   loc_FFF038BB  ; XREF OUT: 0xFFF038BB:loc_FFF038BB
  FFF03804  6116              cmp     #1, r6
  FFF03806  2805              bge.b   loc_FFF0380B  ; XREF OUT: 0xFFF0380B:loc_FFF0380B
  FFF03808  38EB00            bra.w   loc_FFF038F3  ; XREF OUT: 0xFFF038F3:loc_FFF038F3
loc_FFF0380B:
  ; XREF IN: 0xFFF03806(Code_Near_Jump)
  FFF0380B  755614            cmp     #14h, r6
  FFF0380E  2A05              bgt.b   loc_FFF03813  ; XREF OUT: 0xFFF03813:loc_FFF03813
  FFF03810  38A300            bra.w   loc_FFF038B3  ; XREF OUT: 0xFFF038B3:loc_FFF038B3
loc_FFF03813:
  ; XREF IN: 0xFFF0380E(Code_Near_Jump)
  FFF03813  38E000            bra.w   loc_FFF038F3  ; XREF OUT: 0xFFF038F3:loc_FFF038F3
  FFF03816  7556FF            cmp     #-1, r6
  FFF03819  2B05              ble.b   loc_FFF0381E  ; XREF OUT: 0xFFF0381E:loc_FFF0381E
  FFF0381B  38D800            bra.w   loc_FFF038F3  ; XREF OUT: 0xFFF038F3:loc_FFF038F3
loc_FFF0381E:
  ; XREF IN: 0xFFF03819(Code_Near_Jump)
  FFF0381E  5D9102            movu.w  4[r9], r1
  FFF03821  39D700            bsr.w   sub_FFF038F8  ; XREF OUT: 0xFFF038F8:sub_FFF038F8
  FFF03824  C316              mov.b   r6, [r1]
  FFF03826  5D9502            movu.w  4[r9], r5
  FFF03829  6195              cmp     #9, r5
  FFF0382B  3BBC00            bne.w   loc_FFF038E7  ; XREF OUT: 0xFFF038E7:loc_FFF038E7
  FFF0382E  5B61              movu.b  r6, r1
  FFF03830  39EC11            bsr.w   sub_FFF04A1C  ; XREF OUT: 0xFFF04A1C:sub_FFF04A1C
  FFF03833  38B400            bra.w   loc_FFF038E7  ; XREF OUT: 0xFFF038E7:loc_FFF038E7
  FFF03836  7556FF            cmp     #-1, r6
  FFF03839  2B05              ble.b   loc_FFF0383E  ; XREF OUT: 0xFFF0383E:loc_FFF0383E
  FFF0383B  38B800            bra.w   loc_FFF038F3  ; XREF OUT: 0xFFF038F3:loc_FFF038F3
loc_FFF0383E:
  ; XREF IN: 0xFFF03839(Code_Near_Jump)
  FFF0383E  5D9102            movu.w  4[r9], r1
  FFF03841  39B700            bsr.w   sub_FFF038F8  ; XREF OUT: 0xFFF038F8:sub_FFF038F8
  FFF03844  C316              mov.b   r6, [r1]
  FFF03846  38A100            bra.w   loc_FFF038E7  ; XREF OUT: 0xFFF038E7:loc_FFF038E7
  FFF03849  7556FF            cmp     #-1, r6
  FFF0384C  2B05              ble.b   loc_FFF03851  ; XREF OUT: 0xFFF03851:loc_FFF03851
  FFF0384E  38A500            bra.w   loc_FFF038F3  ; XREF OUT: 0xFFF038F3:loc_FFF038F3
loc_FFF03851:
  ; XREF IN: 0xFFF0384C(Code_Near_Jump)
  FFF03851  5D9102            movu.w  4[r9], r1
  FFF03854  39A400            bsr.w   sub_FFF038F8  ; XREF OUT: 0xFFF038F8:sub_FFF038F8
  FFF03857  C316              mov.b   r6, [r1]
  FFF03859  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF0385F  F056              bset    #6, [r5].b
  FFF03861  388E00            bra.w   loc_FFF038EF  ; XREF OUT: 0xFFF038EF:loc_FFF038EF
  FFF03864  7556FF            cmp     #-1, r6
  FFF03867  2B05              ble.b   loc_FFF0386C  ; XREF OUT: 0xFFF0386C:loc_FFF0386C
  FFF03869  388A00            bra.w   loc_FFF038F3  ; XREF OUT: 0xFFF038F3:loc_FFF038F3
loc_FFF0386C:
  ; XREF IN: 0xFFF03867(Code_Near_Jump)
  FFF0386C  FB4255D40000      mov.l   #byte_D455, r4  ; XREF OUT: 0x0000D455:byte_D455
  FFF03872  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF03878  C746B2            mov.b   r6, 0B2h[r4]
  FFF0387B  F052              bset    #2, [r5].b
  FFF0387D  2E72              bra.b   loc_FFF038EF  ; XREF OUT: 0xFFF038EF:loc_FFF038EF
  FFF0387F  7556FF            cmp     #-1, r6
  FFF03882  2A71              bgt.b   loc_FFF038F3  ; XREF OUT: 0xFFF038F3:loc_FFF038F3
  FFF03884  5B64              movu.b  r6, r4
  FFF03886  76144A01          mul     #14Ah, r4
  FFF0388A  FD7884FF00        div     #0FFh, r4
  FFF0388F  EF45              mov.l   r4, r5
  FFF03891  63A5              mul     #0Ah, r5
  FFF03893  715562            add     #62h, r5, r5 ; 'b'
  FFF03896  FD748563          div     #63h, r5 ; 'c'
  FFF0389A  FB32202C0000      mov.l   #byte_2C20, r3  ; XREF OUT: 0x00002C20:byte_2C20
  FFF038A0  C335              mov.b   r5, [r3]
  FFF038A2  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF038A8  803E              mov.b   r6, 1[r3]
  FFF038AA  F051              bset    #1, [r5].b
  FFF038AC  2E43              bra.b   loc_FFF038EF  ; XREF OUT: 0xFFF038EF:loc_FFF038EF
  FFF038AE  75568A            cmp     #-76h, r6
  FFF038B1  2A42              bgt.b   loc_FFF038F3  ; XREF OUT: 0xFFF038F3:loc_FFF038F3
loc_FFF038B3:
  ; XREF IN: 0xFFF03810(Code_Near_Jump)
  FFF038B3  5D9102            movu.w  4[r9], r1
  FFF038B6  394200            bsr.w   sub_FFF038F8  ; XREF OUT: 0xFFF038F8:sub_FFF038F8
  FFF038B9  C316              mov.b   r6, [r1]
loc_FFF038BB:
  ; XREF IN: 0xFFF03801(Code_Near_Jump)
  FFF038BB  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF038C1  2E2E              bra.b   loc_FFF038EF  ; XREF OUT: 0xFFF038EF:loc_FFF038EF
  FFF038C3  7556FF            cmp     #-1, r6
  FFF038C6  2A2D              bgt.b   loc_FFF038F3  ; XREF OUT: 0xFFF038F3:loc_FFF038F3
  FFF038C8  EF71              mov.l   r7, r1
  FFF038CA  398F0A            bsr.w   sub_FFF04359  ; XREF OUT: 0xFFF04359:sub_FFF04359
  FFF038CD  C316              mov.b   r6, [r1]
  FFF038CF  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF038D5  F057              bset    #7, [r5].b
  FFF038D7  2E18              bra.b   loc_FFF038EF  ; XREF OUT: 0xFFF038EF:loc_FFF038EF
  FFF038D9  7556FF            cmp     #-1, r6
  FFF038DC  2A17              bgt.b   loc_FFF038F3  ; XREF OUT: 0xFFF038F3:loc_FFF038F3
  FFF038DE  FB523FD50000      mov.l   #byte_D53F, r5  ; XREF OUT: 0x0000D53F:byte_D53F
  FFF038E4  FE0756            mov.b   r6, [r7, r5]
loc_FFF038E7:
  ; XREF IN: 0xFFF0382B(Code_Near_Jump), 0xFFF03833(Code_Near_Jump), 0xFFF03846(Code_Near_Jump)
  FFF038E7  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF038ED  F055              bset    #5, [r5].b
loc_FFF038EF:
  ; XREF IN: 0xFFF03861(Code_Near_Jump), 0xFFF0387D(Code_Near_Jump), 0xFFF038AC(Code_Near_Jump), 0xFFF038C1(Code_Near_Jump), 0xFFF038D7(Code_Near_Jump)
  FFF038EF  F054              bset    #4, [r5].b
  FFF038F1  6608              mov.l   #0, r8
loc_FFF038F3:
  ; XREF IN: 0xFFF037CF(Code_Near_Jump), 0xFFF037D9(Code_Near_Jump), 0xFFF037E3(Code_Near_Jump), 0xFFF037F6(Code_Near_Jump), 0xFFF03808(Code_Near_Jump), 0xFFF03813(Code_Near_Jump), 0xFFF0381B(Code_Near_Jump), 0xFFF0383B(Code_Near_Jump), ... (+6)
  FFF038F3  EF81              mov.l   r8, r1
  FFF038F5  3F6904            rtsd    #10h, r6-r9
