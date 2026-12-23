; ============================================================================
; Function: sub_FFF7644F
; Address:  0xFFF7644F - 0xFFF7652E (size=223 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF611F5 (sub_FFF610AE) [Code_Near_Call]
;   <- 0xFFF61233 (sub_FFF610AE) [Code_Near_Call]
;   <- 0xFFF6126B (sub_FFF610AE) [Code_Near_Call]
;   <- 0xFFF766A8 (sub_FFF76584) [Code_Near_Call]
;   <- 0xFFF769AF (sub_FFF76841) [Code_Near_Call]
;   <- 0xFFF7A459 (sub_FFF7A315) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF759EE (sub_FFF759EE) [Code_Near_Call]
;   -> 0xFFF759B2 (sub_FFF759B2) [Code_Near_Call]
;   -> 0xFFF75D3E (sub_FFF75D3E) [Code_Near_Call]
; ============================================================================

sub_FFF7644F:
  ; XREF IN: 0xFFF611F5(Code_Near_Call), 0xFFF61233(Code_Near_Call), 0xFFF6126B(Code_Near_Call), 0xFFF766A8(Code_Near_Call), 0xFFF769AF(Code_Near_Call), 0xFFF7A459(Code_Near_Call)
  FFF7644F  6E6D              pushm   r6-r13
  FFF76451  ED0C09            mov.l   arg_0[sp], r12
  FFF76454  EF39              mov.l   r3, r9
  FFF76456  EF2D              mov.l   r2, r13
  FFF76458  EF1B              mov.l   r1, r11
  FFF7645A  EF42              mov.l   r4, r2
  FFF7645C  EFC1              mov.l   r12, r1
  FFF7645E  754334            mov.l   #34h, r3 ; '4'
  FFF76461  EF48              mov.l   r4, r8
  FFF76463  6607              mov.l   #0, r7
  FFF76465  7F8F              smovf
  FFF76467  6199              cmp     #9, r9
  FFF76469  2805              bge.b   loc_FFF7646E  ; XREF OUT: 0xFFF7646E:loc_FFF7646E
  FFF7646B  38BC00            bra.w   loc_FFF76527  ; XREF OUT: 0xFFF76527:loc_FFF76527
loc_FFF7646E:
  ; XREF IN: 0xFFF76469(Code_Near_Jump)
  FFF7646E  61F9              cmp     #0Fh, r9
  FFF76470  2B05              ble.b   loc_FFF76475  ; XREF OUT: 0xFFF76475:loc_FFF76475
  FFF76472  38B500            bra.w   loc_FFF76527  ; XREF OUT: 0xFFF76527:loc_FFF76527
loc_FFF76475:
  ; XREF IN: 0xFFF76470(Code_Near_Jump)
  FFF76475  ED8403            mov.l   0Ch[r8], r4
  FFF76478  6104              cmp     #0, r4
  FFF7647A  2036              beq.b   loc_FFF764B0  ; XREF OUT: 0xFFF764B0:loc_FFF764B0
  FFF7647C  7145FF            add     #-1, r4, r5
  FFF7647F  FC3354            tst     r5, r4
  FFF76482  3BA500            bne.w   loc_FFF76527  ; XREF OUT: 0xFFF76527:loc_FFF76527
  FFF76485  FD6294            shll    r9, r4
  FFF76488  7704008000        cmp     #8000h, r4
  FFF7648D  2505              bleu.b  loc_FFF76492  ; XREF OUT: 0xFFF76492:loc_FFF76492
  FFF7648F  389800            bra.w   loc_FFF76527  ; XREF OUT: 0xFFF76527:loc_FFF76527
loc_FFF76492:
  ; XREF IN: 0xFFF7648D(Code_Near_Jump)
  FFF76492  EFB1              mov.l   r11, r1
  FFF76494  EF92              mov.l   r9, r2
  FFF76496  EF83              mov.l   r8, r3
  FFF76498  EFC4              mov.l   r12, r4
  FFF7649A  3954F5            bsr.w   sub_FFF759EE  ; XREF OUT: 0xFFF759EE:sub_FFF759EE
  FFF7649D  58C5              movu.b  [r12], r5
  FFF7649F  6105              cmp     #0, r5
  FFF764A1  3A8600            beq.w   loc_FFF76527  ; XREF OUT: 0xFFF76527:loc_FFF76527
  FFF764A4  5884              movu.b  [r8], r4
  FFF764A6  6104              cmp     #0, r4
  FFF764A8  2069              beq.b   loc_FFF76511  ; XREF OUT: 0xFFF76511:loc_FFF76511
  FFF764AA  4754              cmp     r5, r4
  FFF764AC  217B              bne.b   loc_FFF76527  ; XREF OUT: 0xFFF76527:loc_FFF76527
  FFF764AE  2E63              bra.b   loc_FFF76511  ; XREF OUT: 0xFFF76511:loc_FFF76511
loc_FFF764B0:
  ; XREF IN: 0xFFF7647A(Code_Near_Jump)
  FFF764B0  EFB1              mov.l   r11, r1
  FFF764B2  EF92              mov.l   r9, r2
  FFF764B4  39FEF4            bsr.w   sub_FFF759B2  ; XREF OUT: 0xFFF759B2:sub_FFF759B2
  FFF764B7  EF1A              mov.l   r1, r10
  FFF764B9  F9860301          mov.l   #1, 0Ch[r8]
  FFF764BD  EF96              mov.l   r9, r6
  FFF764BF  2E35              bra.b   loc_FFF764F4  ; XREF OUT: 0xFFF764F4:loc_FFF764F4
loc_FFF764C1:
  ; XREF IN: 0xFFF764F6(Code_Near_Jump)
  FFF764C1  EFB1              mov.l   r11, r1
  FFF764C3  EF92              mov.l   r9, r2
  FFF764C5  EF83              mov.l   r8, r3
  FFF764C7  EFC4              mov.l   r12, r4
  FFF764C9  3925F5            bsr.w   sub_FFF759EE  ; XREF OUT: 0xFFF759EE:sub_FFF759EE
  FFF764CC  58C4              movu.b  [r12], r4
  FFF764CE  6104              cmp     #0, r4
  FFF764D0  201A              beq.b   loc_FFF764EA  ; XREF OUT: 0xFFF764EA:loc_FFF764EA
  FFF764D2  5885              movu.b  [r8], r5
  FFF764D4  6105              cmp     #0, r5
  FFF764D6  15                beq.s   loc_FFF764DB  ; XREF OUT: 0xFFF764DB:loc_FFF764DB
  FFF764D7  4745              cmp     r4, r5
  FFF764D9  2A1F              bgt.b   loc_FFF764F8  ; XREF OUT: 0xFFF764F8:loc_FFF764F8
loc_FFF764DB:
  ; XREF IN: 0xFFF764D6(Code_Near_Jump)
  FFF764DB  6105              cmp     #0, r5
  FFF764DD  14                beq.s   loc_FFF764E1  ; XREF OUT: 0xFFF764E1:loc_FFF764E1
  FFF764DE  4745              cmp     r4, r5
  FFF764E0  1A                bne.s   loc_FFF764EA  ; XREF OUT: 0xFFF764EA:loc_FFF764EA
loc_FFF764E1:
  ; XREF IN: 0xFFF764DD(Code_Near_Jump)
  FFF764E1  47A6              cmp     r10, r6
  FFF764E3  2B05              ble.b   loc_FFF764E8  ; XREF OUT: 0xFFF764E8:loc_FFF764E8
  FFF764E5  6107              cmp     #0, r7
  FFF764E7  1B                bne.s   loc_FFF764EA  ; XREF OUT: 0xFFF764EA:loc_FFF764EA
loc_FFF764E8:
  ; XREF IN: 0xFFF764E3(Code_Near_Jump)
  FFF764E8  EF67              mov.l   r6, r7
loc_FFF764EA:
  ; XREF IN: 0xFFF764D0(Code_Near_Jump), 0xFFF764E0(Code_Near_Jump), 0xFFF764E7(Code_Near_Jump)
  FFF764EA  ED8503            mov.l   0Ch[r8], r5
  FFF764ED  6216              add     #1, r6
  FFF764EF  6C15              shll    #1, r5
  FFF764F1  E78503            mov.l   r5, 0Ch[r8]
loc_FFF764F4:
  ; XREF IN: 0xFFF764BF(Code_Near_Jump)
  FFF764F4  61F6              cmp     #0Fh, r6
  FFF764F6  2BCB              ble.b   loc_FFF764C1  ; XREF OUT: 0xFFF764C1:loc_FFF764C1
loc_FFF764F8:
  ; XREF IN: 0xFFF764D9(Code_Near_Jump)
  FFF764F8  6107              cmp     #0, r7
  FFF764FA  202D              beq.b   loc_FFF76527  ; XREF OUT: 0xFFF76527:loc_FFF76527
  FFF764FC  4397              sub     r9, r7
  FFF764FE  6614              mov.l   #1, r4
  FFF76500  FD6274            shll    r7, r4
  FFF76503  E78403            mov.l   r4, 0Ch[r8]
  FFF76506  EFB1              mov.l   r11, r1
  FFF76508  EF92              mov.l   r9, r2
  FFF7650A  EF83              mov.l   r8, r3
  FFF7650C  EFC4              mov.l   r12, r4
  FFF7650E  39E0F4            bsr.w   sub_FFF759EE  ; XREF OUT: 0xFFF759EE:sub_FFF759EE
loc_FFF76511:
  ; XREF IN: 0xFFF764A8(Code_Near_Jump), 0xFFF764AE(Code_Near_Jump)
  FFF76511  E58C0606          mov.l   18h[r8], 18h[r12]
  FFF76515  E58C0707          mov.l   1Ch[r8], 1Ch[r12]
  FFF76519  EFB2              mov.l   r11, r2
  FFF7651B  EFD3              mov.l   r13, r3
  FFF7651D  EF94              mov.l   r9, r4
  FFF7651F  EFC1              mov.l   r12, r1
  FFF76521  391DF8            bsr.w   sub_FFF75D3E  ; XREF OUT: 0xFFF75D3E:sub_FFF75D3E
  FFF76524  3F6D08            rtsd    #20h, r6-r13 ; ' '
loc_FFF76527:
  ; XREF IN: 0xFFF7646B(Code_Near_Jump), 0xFFF76472(Code_Near_Jump), 0xFFF76482(Code_Near_Jump), 0xFFF7648F(Code_Near_Jump), 0xFFF764A1(Code_Near_Jump), 0xFFF764AC(Code_Near_Jump), 0xFFF764FA(Code_Near_Jump)
  FFF76527  FB1AEAB9          mov.l   #-4616h, r1
  FFF7652B  3F6D08            rtsd    #20h, r6-r13
