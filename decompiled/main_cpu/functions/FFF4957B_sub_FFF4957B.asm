; ============================================================================
; Function: sub_FFF4957B
; Address:  0xFFF4957B - 0xFFF497E4 (size=617 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4618E (sub_FFF46159) [Code_Near_Call]
; Callees (9):
;   -> 0xFFF4955A (sub_FFF4955A) [Code_Near_Call]
;   -> 0xFFF1A9C9 (sub_FFF1A9C9) [Code_Near_Call]
;   -> 0xFFF5CBFC (sub_FFF5CBFC) [Code_Near_Call]
;   -> 0xFFF1A958 (sub_FFF1A958) [Code_Near_Call]
;   -> 0xFFF395DA (sub_FFF395DA) [Code_Near_Call]
;   -> 0xFFF494F2 (sub_FFF494F2) [Code_Near_Call]
;   -> 0xFFF395B7 (sub_FFF395B7) [Code_Near_Call]
;   -> 0xFFF4947C (sub_FFF4947C) [Code_Near_Call]
;   -> 0xFFF39626 (sub_FFF39626) [Code_Near_Call]
; ============================================================================

sub_FFF4957B:
  ; XREF IN: 0xFFF4618E(Code_Near_Call)
  FFF4957B  6E6D              pushm   r6-r13
  FFF4957D  7100F0            add     #-10h, sp, sp
  FFF49580  FBA2AE390000      mov.l   #byte_39AE, r10  ; XREF OUT: 0x000039AE:byte_39AE
  FFF49586  F5A512            btst    #5, 12h[r10].b
  FFF49589  3AE101            beq.w   loc_FFF4976A  ; XREF OUT: 0xFFF4976A:loc_FFF4976A
  FFF4958C  FB3237C30000      mov.l   #byte_C337, r3  ; XREF OUT: 0x0000C337:byte_C337
  FFF49592  5835              movu.b  [r3], r5
  FFF49594  F1AD12            bclr    #5, 12h[r10].b
  FFF49597  6105              cmp     #0, r5
  FFF49599  3AD101            beq.w   loc_FFF4976A  ; XREF OUT: 0xFFF4976A:loc_FFF4976A
  FFF4959C  59A512            movu.b  12h[r10], r5
  FFF4959F  FD74C518          tst     #18h, r5
  FFF495A3  3BC701            bne.w   loc_FFF4976A  ; XREF OUT: 0xFFF4976A:loc_FFF4976A
  FFF495A6  F5A612            btst    #6, 12h[r10].b
  FFF495A9  3AC101            beq.w   loc_FFF4976A  ; XREF OUT: 0xFFF4976A:loc_FFF4976A
  FFF495AC  B535              movu.b  14h[r3], r5
  FFF495AE  6606              mov.l   #0, r6
  FFF495B0  EF69              mov.l   r6, r9
  FFF495B2  6612              mov.l   #1, r2
  FFF495B4  6105              cmp     #0, r5
  FFF495B6  1B                bne.s   loc_FFF495B9  ; XREF OUT: 0xFFF495B9:loc_FFF495B9
  FFF495B7  6602              mov.l   #0, r2
loc_FFF495B9:
  ; XREF IN: 0xFFF495B6(Code_Near_Jump)
  FFF495B9  FBB2AE390000      mov.l   #byte_39AE, r11  ; XREF OUT: 0x000039AE:byte_39AE
  FFF495BF  EFB1              mov.l   r11, r1
  FFF495C1  3999FF            bsr.w   sub_FFF4955A  ; XREF OUT: 0xFFF4955A:sub_FFF4955A
  FFF495C4  FBD2AE390000      mov.l   #byte_39AE, r13  ; XREF OUT: 0x000039AE:byte_39AE
  FFF495CA  5DD403            movu.w  6[r13], r4
  FFF495CD  FBCAE803          mov.l   #3E8h, r12
  FFF495D1  EF45              mov.l   r4, r5
  FFF495D3  FC23C5            div     r12, r5
  FFF495D6  58D1              movu.b  [r13], r1
  FFF495D8  4FC5              mul     r12, r5
  FFF495DA  FF0754            sub     r5, r4, r7
  FFF495DD  05EC13FD          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF495E1  8081              mov.b   r1, 10h+var_E[sp]
  FFF495E3  59D101            movu.b  1[r13], r1
  FFF495E6  05E313FD          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF495EA  8009              mov.b   r1, 10h+var_F[sp]
  FFF495EC  59D102            movu.b  2[r13], r1
  FFF495EF  05DA13FD          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF495F3  C301              mov.b   r1, 10h+var_10[sp]
  FFF495F5  59D103            movu.b  3[r13], r1
  FFF495F8  05D113FD          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF495FC  8101              mov.b   r1, 10h+var_C[sp]
  FFF495FE  59D104            movu.b  4[r13], r1
  FFF49601  05C813FD          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF49605  5DD503            movu.w  6[r13], r5
  FFF49608  8109              mov.b   r1, 10h+var_B[sp]
  FFF4960A  FC23C5            div     r12, r5
  FFF4960D  5B51              movu.b  r5, r1
  FFF4960F  05BA13FD          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF49613  FB3238C30000      mov.l   #byte_C338, r3  ; XREF OUT: 0x0000C338:byte_C338
  FFF49619  DC35              mov.w   [r3], r5
  FFF4961B  8181              mov.b   r1, 10h+var_A[sp]
  FFF4961D  6355              mul     #5, r5
  FFF4961F  6040              sub     #4, sp
  FFF49621  D305              mov.w   r5, 14h+var_14[sp]
  FFF49623  710408            add     #14h+var_C, sp, r4
  FFF49626  710304            add     #14h+var_10, sp, r3
  FFF49629  710208            add     #14h+var_C, sp, r2
  FFF4962C  710104            add     #14h+var_10, sp, r1
  FFF4962F  05CD3501          bsr.a   sub_FFF5CBFC  ; XREF OUT: 0xFFF5CBFC:sub_FFF5CBFC
  FFF49633  6240              add     #4, sp
  FFF49635  B081              movu.b  10h+var_E[sp], r1
  FFF49637  FB82B8390000      mov.l   #byte_39B8, r8  ; XREF OUT: 0x000039B8:byte_39B8
  FFF4963D  051B13FD          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF49641  C3D1              mov.b   r1, [r13]
  FFF49643  B009              movu.b  10h+var_F[sp], r1
  FFF49645  051313FD          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF49649  C7D101            mov.b   r1, 1[r13]
  FFF4964C  5801              movu.b  10h+var_10[sp], r1
  FFF4964E  050A13FD          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF49652  C7D102            mov.b   r1, 2[r13]
  FFF49655  B101              movu.b  10h+var_C[sp], r1
  FFF49657  050113FD          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF4965B  C7D103            mov.b   r1, 3[r13]
  FFF4965E  B109              movu.b  10h+var_B[sp], r1
  FFF49660  05F812FD          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF49664  C7D104            mov.b   r1, 4[r13]
  FFF49667  B181              movu.b  10h+var_A[sp], r1
  FFF49669  05EF12FD          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF4966D  FF351C            mul     r1, r12, r5
  FFF49670  4B75              add     r7, r5
  FFF49672  D7D503            mov.w   r5, 6[r13]
  FFF49675  710108            add     #10h+var_8, sp, r1
  FFF49678  0562FFFE          bsr.a   sub_FFF395DA  ; XREF OUT: 0xFFF395DA:sub_FFF395DA
  FFF4967C  B201              movu.b  10h+var_8[sp], r1
  FFF4967E  05DA12FD          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF49682  C7D10A            mov.b   r1, 0Ah[r13]
  FFF49685  B209              movu.b  10h+var_7[sp], r1
  FFF49687  05D112FD          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF4968B  C7D10B            mov.b   r1, 0Bh[r13]
  FFF4968E  B281              movu.b  10h+var_6[sp], r1
  FFF49690  05C812FD          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF49694  C7D10C            mov.b   r1, 0Ch[r13]
  FFF49697  B301              movu.b  10h+var_4[sp], r1
  FFF49699  05BF12FD          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF4969D  C7D10D            mov.b   r1, 0Dh[r13]
  FFF496A0  B309              movu.b  10h+var_3[sp], r1
  FFF496A2  05B612FD          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF496A6  C7D10E            mov.b   r1, 0Eh[r13]
  FFF496A9  B381              movu.b  10h+var_2[sp], r1
  FFF496AB  05AD12FD          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF496AF  FB42F4360000      mov.l   #byte_36F4, r4  ; XREF OUT: 0x000036F4:byte_36F4
  FFF496B5  4FC1              mul     r12, r1
  FFF496B7  5C42              movu.w  [r4], r2
  FFF496B9  D7D108            mov.w   r1, 10h[r13]
  FFF496BC  EF81              mov.l   r8, r1
  FFF496BE  3934FE            bsr.w   sub_FFF494F2  ; XREF OUT: 0xFFF494F2:sub_FFF494F2
  FFF496C1  05F6FEFE          bsr.a   sub_FFF395B7  ; XREF OUT: 0xFFF395B7:sub_FFF395B7
  FFF496C5  6131              cmp     #3, r1
  FFF496C7  200C              beq.b   loc_FFF496D3  ; XREF OUT: 0xFFF496D3:loc_FFF496D3
  FFF496C9  6121              cmp     #2, r1
  FFF496CB  202F              beq.b   loc_FFF496FA  ; XREF OUT: 0xFFF496FA:loc_FFF496FA
  FFF496CD  6111              cmp     #1, r1
  FFF496CF  2042              beq.b   loc_FFF49711  ; XREF OUT: 0xFFF49711:loc_FFF49711
  FFF496D1  2E44              bra.b   loc_FFF49715  ; XREF OUT: 0xFFF49715:loc_FFF49715
loc_FFF496D3:
  ; XREF IN: 0xFFF496C7(Code_Near_Jump)
  FFF496D3  FB4ADC05          mov.l   #5DCh, r4
  FFF496D7  EF82              mov.l   r8, r2
  FFF496D9  EFB1              mov.l   r11, r1
  FFF496DB  EF43              mov.l   r4, r3
  FFF496DD  399FFD            bsr.w   sub_FFF4947C  ; XREF OUT: 0xFFF4947C:sub_FFF4947C
  FFF496E0  6101              cmp     #0, r1
  FFF496E2  13                beq.s   loc_FFF496E5  ; XREF OUT: 0xFFF496E5:loc_FFF496E5
  FFF496E3  6616              mov.l   #1, r6
loc_FFF496E5:
  ; XREF IN: 0xFFF496E2(Code_Near_Jump)
  FFF496E5  EF82              mov.l   r8, r2
  FFF496E7  EFB1              mov.l   r11, r1
  FFF496E9  FB4AB80B          mov.l   #0BB8h, r4
  FFF496ED  FB3AD007          mov.l   #7D0h, r3
  FFF496F1  398BFD            bsr.w   sub_FFF4947C  ; XREF OUT: 0xFFF4947C:sub_FFF4947C
  FFF496F4  6101              cmp     #0, r1
  FFF496F6  211D              bne.b   loc_FFF49713  ; XREF OUT: 0xFFF49713:loc_FFF49713
  FFF496F8  2E1D              bra.b   loc_FFF49715  ; XREF OUT: 0xFFF49715:loc_FFF49715
loc_FFF496FA:
  ; XREF IN: 0xFFF496CB(Code_Near_Jump)
  FFF496FA  EF82              mov.l   r8, r2
  FFF496FC  EFB1              mov.l   r11, r1
  FFF496FE  FB4AB80B          mov.l   #0BB8h, r4
  FFF49702  FB3AD007          mov.l   #7D0h, r3
  FFF49706  3976FD            bsr.w   sub_FFF4947C  ; XREF OUT: 0xFFF4947C:sub_FFF4947C
  FFF49709  6101              cmp     #0, r1
  FFF4970B  13                beq.s   loc_FFF4970E  ; XREF OUT: 0xFFF4970E:loc_FFF4970E
  FFF4970C  6619              mov.l   #1, r9
loc_FFF4970E:
  ; XREF IN: 0xFFF4970B(Code_Near_Jump)
  FFF4970E  6616              mov.l   #1, r6
  FFF49710  0D                bra.s   loc_FFF49715  ; XREF OUT: 0xFFF49715:loc_FFF49715
loc_FFF49711:
  ; XREF IN: 0xFFF496CF(Code_Near_Jump)
  FFF49711  6616              mov.l   #1, r6
loc_FFF49713:
  ; XREF IN: 0xFFF496F6(Code_Near_Jump)
  FFF49713  6619              mov.l   #1, r9
loc_FFF49715:
  ; XREF IN: 0xFFF496D1(Code_Near_Jump), 0xFFF496F8(Code_Near_Jump), 0xFFF49710(Code_Near_Jump)
  FFF49715  5F77              movu.w  r7, r7
  FFF49717  6107              cmp     #0, r7
  FFF49719  14                beq.s   loc_FFF4971D  ; XREF OUT: 0xFFF4971D:loc_FFF4971D
  FFF4971A  FF077C            sub     r7, r12, r7
loc_FFF4971D:
  ; XREF IN: 0xFFF49719(Code_Near_Jump)
  FFF4971D  5F77              movu.w  r7, r7
  FFF4971F  EF72              mov.l   r7, r2
  FFF49721  EFB1              mov.l   r11, r1
  FFF49723  39CFFD            bsr.w   sub_FFF494F2  ; XREF OUT: 0xFFF494F2:sub_FFF494F2
  FFF49726  EFB2              mov.l   r11, r2
  FFF49728  EF81              mov.l   r8, r1
  FFF4972A  6683              mov.l   #8, r3
  FFF4972C  7F8F              smovf
  FFF4972E  6106              cmp     #0, r6
  FFF49730  201D              beq.b   loc_FFF4974D  ; XREF OUT: 0xFFF4974D:loc_FFF4974D
  FFF49732  F5A712            btst    #7, 12h[r10].b
  FFF49735  2118              bne.b   loc_FFF4974D  ; XREF OUT: 0xFFF4974D:loc_FFF4974D
  FFF49737  59A512            movu.b  12h[r10], r5
  FFF4973A  FB22F6360000      mov.l   #byte_36F6, r2  ; XREF OUT: 0x000036F6:byte_36F6
  FFF49740  7625E700          and     #0E7h, r5
  FFF49744  7835              bset    #3, r5
  FFF49746  C7A512            mov.b   r5, 12h[r10]
  FFF49749  D327              mov.w   r7, [r2]
  FFF4974B  2E1F              bra.b   loc_FFF4976A  ; XREF OUT: 0xFFF4976A:loc_FFF4976A
loc_FFF4974D:
  ; XREF IN: 0xFFF49730(Code_Near_Jump), 0xFFF49735(Code_Near_Jump)
  FFF4974D  6109              cmp     #0, r9
  FFF4974F  201B              beq.b   loc_FFF4976A  ; XREF OUT: 0xFFF4976A:loc_FFF4976A
  FFF49751  F5A712            btst    #7, 12h[r10].b
  FFF49754  2016              beq.b   loc_FFF4976A  ; XREF OUT: 0xFFF4976A:loc_FFF4976A
  FFF49756  59A412            movu.b  12h[r10], r4
  FFF49759  FB22F6360000      mov.l   #byte_36F6, r2  ; XREF OUT: 0x000036F6:byte_36F6
  FFF4975F  7624E700          and     #0E7h, r4
  FFF49763  7844              bset    #4, r4
  FFF49765  C7A412            mov.b   r4, 12h[r10]
  FFF49768  D327              mov.w   r7, [r2]
loc_FFF4976A:
  ; XREF IN: 0xFFF49589(Code_Near_Jump), 0xFFF49599(Code_Near_Jump), 0xFFF495A3(Code_Near_Jump), 0xFFF495A9(Code_Near_Jump), 0xFFF4974B(Code_Near_Jump), 0xFFF4974F(Code_Near_Jump), 0xFFF49754(Code_Near_Jump)
  FFF4976A  59A412            movu.b  12h[r10], r4
  FFF4976D  FD74C418          tst     #18h, r4
  FFF49771  2070              beq.b   loc_FFF497E1  ; XREF OUT: 0xFFF497E1:loc_FFF497E1
  FFF49773  FB22F6360000      mov.l   #byte_36F6, r2  ; XREF OUT: 0x000036F6:byte_36F6
  FFF49779  5C25              movu.w  [r2], r5
  FFF4977B  6105              cmp     #0, r5
  FFF4977D  2164              bne.b   loc_FFF497E1  ; XREF OUT: 0xFFF497E1:loc_FFF497E1
  FFF4977F  FBD2AE390000      mov.l   #byte_39AE, r13  ; XREF OUT: 0x000039AE:byte_39AE
  FFF49785  7624E700          and     #0E7h, r4
  FFF49789  59D10A            movu.b  0Ah[r13], r1
  FFF4978C  C7A412            mov.b   r4, 12h[r10]
  FFF4978F  053A12FD          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF49793  8201              mov.b   r1, 10h+var_8[sp]
  FFF49795  59D10B            movu.b  0Bh[r13], r1
  FFF49798  053112FD          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF4979C  8209              mov.b   r1, 10h+var_7[sp]
  FFF4979E  59D10C            movu.b  0Ch[r13], r1
  FFF497A1  052812FD          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF497A5  8281              mov.b   r1, 10h+var_6[sp]
  FFF497A7  59D10D            movu.b  0Dh[r13], r1
  FFF497AA  3C0B00            mov.b   #0, 10h+var_5[sp]
  FFF497AD  051C12FD          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF497B1  8301              mov.b   r1, 10h+var_4[sp]
  FFF497B3  59D10E            movu.b  0Eh[r13], r1
  FFF497B6  051312FD          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF497BA  5DD508            movu.w  10h[r13], r5
  FFF497BD  8309              mov.b   r1, 10h+var_3[sp]
  FFF497BF  FD7885E803        div     #3E8h, r5
  FFF497C4  5B51              movu.b  r5, r1
  FFF497C6  050312FD          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF497CA  8381              mov.b   r1, 10h+var_2[sp]
  FFF497CC  F5A712            btst    #7, 12h[r10].b
  FFF497CF  FCDB22            scgeu.l r2
  FFF497D2  710108            add     #10h+var_8, sp, r1
  FFF497D5  0551FEFE          bsr.a   sub_FFF39626  ; XREF OUT: 0xFFF39626:sub_FFF39626
  FFF497D9  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF497DF  F054              bset    #4, [r5].b
loc_FFF497E1:
  ; XREF IN: 0xFFF49771(Code_Near_Jump), 0xFFF4977D(Code_Near_Jump)
  FFF497E1  3F6D0C            rtsd    #30h, r6-r13
