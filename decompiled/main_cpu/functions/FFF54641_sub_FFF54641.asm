; ============================================================================
; Function: sub_FFF54641
; Address:  0xFFF54641 - 0xFFF54755 (size=276 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5460A (sub_FFF545C5) [Code_Near_Call]
; Callees (9):
;   -> 0xFFF56523 (sub_FFF56523) [Code_Near_Call]
;   -> 0xFFF35CF7 (sub_FFF35CF7) [Code_Near_Call]
;   -> 0xFFF54DE3 (sub_FFF54DE3) [Code_Near_Call]
;   -> 0xFFF54DEE (sub_FFF54DEE) [Code_Near_Call]
;   -> 0xFFF48A0F (sub_FFF48A0F) [Code_Near_Call]
;   -> 0xFFF489EB (sub_FFF489EB) [Code_Near_Call]
;   -> 0xFFF489F6 (sub_FFF489F6) [Code_Near_Call]
;   -> 0xFFF35D14 (sub_FFF35D14) [Code_Near_Call]
;   -> 0xFFF5AFB2 (sub_FFF5AFB2) [Code_Near_Call]
; ============================================================================

sub_FFF54641:
  ; XREF IN: 0xFFF5460A(Code_Near_Call)
  FFF54641  7EA6              push.l  r6
  FFF54643  7100CC            add     #-34h, sp, sp
  FFF54646  6603              mov.l   #0, r3
  FFF54648  5B16              movu.b  r1, r6
  FFF5464A  EF01              mov.l   sp, r1
  FFF5464C  EF32              mov.l   r3, r2
  FFF5464E  05D51E00          bsr.a   sub_FFF56523  ; XREF OUT: 0xFFF56523:sub_FFF56523
  FFF54652  05A516FE          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF54656  710104            add     #34h+var_30, sp, r1
  FFF54659  EF62              mov.l   r6, r2
  FFF5465B  398807            bsr.w   sub_FFF54DE3  ; XREF OUT: 0xFFF54DE3:sub_FFF54DE3
  FFF5465E  710110            add     #34h+var_24, sp, r1
  FFF54661  EF62              mov.l   r6, r2
  FFF54663  398B07            bsr.w   sub_FFF54DEE  ; XREF OUT: 0xFFF54DEE:sub_FFF54DEE
  FFF54666  05A943FF          bsr.a   sub_FFF48A0F  ; XREF OUT: 0xFFF48A0F:sub_FFF48A0F
  FFF5466A  EF16              mov.l   r1, r6
  FFF5466C  6101              cmp     #0, r1
  FFF5466E  2010              beq.b   loc_FFF5467E  ; XREF OUT: 0xFFF5467E:loc_FFF5467E
  FFF54670  71011C            add     #34h+var_18, sp, r1
  FFF54673  057843FF          bsr.a   sub_FFF489EB  ; XREF OUT: 0xFFF489EB:sub_FFF489EB
  FFF54677  710128            add     #34h+var_C, sp, r1
  FFF5467A  057C43FF          bsr.a   sub_FFF489F6  ; XREF OUT: 0xFFF489F6:sub_FFF489F6
loc_FFF5467E:
  ; XREF IN: 0xFFF5466E(Code_Near_Jump)
  FFF5467E  059616FE          bsr.a   sub_FFF35D14  ; XREF OUT: 0xFFF35D14:sub_FFF35D14
  FFF54682  6106              cmp     #0, r6
  FFF54684  2115              bne.b   loc_FFF54699  ; XREF OUT: 0xFFF54699:loc_FFF54699
  FFF54686  FB62800F0000      mov.l   #byte_F80, r6  ; XREF OUT: 0x00000F80:byte_F80
  FFF5468C  F866FF            mov.l   #-1, [r6]
  FFF5468F  3C66FF            mov.b   #-1, 6[r6]
  FFF54692  F96902FFFF        mov.w   #-1, 4[r6]
  FFF54697  2E76              bra.b   loc_FFF5470D  ; XREF OUT: 0xFFF5470D:loc_FFF5470D
loc_FFF54699:
  ; XREF IN: 0xFFF54684(Code_Near_Jump)
  FFF54699  6040              sub     #4, sp
  FFF5469B  FB62840F0000      mov.l   #byte_F84, r6  ; XREF OUT: 0x00000F84:byte_F84
  FFF546A1  F80400            mov.b   #0, 38h+var_38[sp]
  FFF546A4  7EA6              push.l  r6
  FFF546A6  FB52860F0000      mov.l   #byte_F86, r5  ; XREF OUT: 0x00000F86:byte_F86
  FFF546AC  7EA5              push.l  r5
  FFF546AE  FBF2800F0000      mov.l   #byte_F80, r15  ; XREF OUT: 0x00000F80:byte_F80
  FFF546B4  7EAF              push.l  r15
  FFF546B6  710420            add     #44h+var_24, sp, r4
  FFF546B9  710314            add     #44h+var_30, sp, r3
  FFF546BC  710238            add     #44h+var_C, sp, r2
  FFF546BF  71012C            add     #44h+var_18, sp, r1
  FFF546C2  05F06800          bsr.a   sub_FFF5AFB2  ; XREF OUT: 0xFFF5AFB2:sub_FFF5AFB2
  FFF546C6  710010            add     #10h, sp, sp
  FFF546C9  5804              movu.b  34h+var_34[sp], r4
  FFF546CB  6114              cmp     #1, r4
  FFF546CD  2016              beq.b   loc_FFF546E3  ; XREF OUT: 0xFFF546E3:loc_FFF546E3
  FFF546CF  FB52880F0000      mov.l   #byte_F88, r5  ; XREF OUT: 0x00000F88:byte_F88
  FFF546D5  FB62800F0000      mov.l   #byte_F80, r6  ; XREF OUT: 0x00000F80:byte_F80
  FFF546DB  E065              mov.l   [r6], [r5]
  FFF546DD  C5650604          mov.b   6[r6], 4[r5]
  FFF546E1  2E64              bra.b   loc_FFF54745  ; XREF OUT: 0xFFF54745:loc_FFF54745
loc_FFF546E3:
  ; XREF IN: 0xFFF546CD(Code_Near_Jump)
  FFF546E3  6040              sub     #4, sp
  FFF546E5  F80401            mov.b   #1, 38h+var_38[sp]
  FFF546E8  7EA6              push.l  r6
  FFF546EA  FB52860F0000      mov.l   #byte_F86, r5  ; XREF OUT: 0x00000F86:byte_F86
  FFF546F0  7EA5              push.l  r5
  FFF546F2  FBF2800F0000      mov.l   #byte_F80, r15  ; XREF OUT: 0x00000F80:byte_F80
  FFF546F8  7EAF              push.l  r15
  FFF546FA  710420            add     #44h+var_24, sp, r4
  FFF546FD  710314            add     #44h+var_30, sp, r3
  FFF54700  710238            add     #44h+var_C, sp, r2
  FFF54703  71012C            add     #44h+var_18, sp, r1
  FFF54706  05AC6800          bsr.a   sub_FFF5AFB2  ; XREF OUT: 0xFFF5AFB2:sub_FFF5AFB2
  FFF5470A  710010            add     #10h, sp, sp
loc_FFF5470D:
  ; XREF IN: 0xFFF54697(Code_Near_Jump)
  FFF5470D  FB52880F0000      mov.l   #byte_F88, r5  ; XREF OUT: 0x00000F88:byte_F88
  FFF54713  FB62800F0000      mov.l   #byte_F80, r6  ; XREF OUT: 0x00000F80:byte_F80
  FFF54719  E065              mov.l   [r6], [r5]
  FFF5471B  C5650604          mov.b   6[r6], 4[r5]
  FFF5471F  5805              movu.b  34h+var_34[sp], r5
  FFF54721  6115              cmp     #1, r5
  FFF54723  2122              bne.b   loc_FFF54745  ; XREF OUT: 0xFFF54745:loc_FFF54745
  FFF54725  05D215FE          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF54729  FB427C0F0000      mov.l   #byte_F7C, r4  ; XREF OUT: 0x00000F7C:byte_F7C
  FFF5472F  F443              btst    #3, [r4].b
  FFF54731  FCDB52            scgeu.l r5
  FFF54734  11                beq.s   loc_FFF5473D  ; XREF OUT: 0xFFF5473D:loc_FFF5473D
  FFF54735  F96910FFFF        mov.w   #-1, 20h[r6]
  FFF5473A  F047              bset    #7, [r4].b
  FFF5473C  0D                bra.s   loc_FFF54741  ; XREF OUT: 0xFFF54741:loc_FFF54741
loc_FFF5473D:
  ; XREF IN: 0xFFF54734(Code_Near_Jump)
  FFF5473D  D5660210          mov.w   4[r6], 20h[r6]
loc_FFF54741:
  ; XREF IN: 0xFFF5473C(Code_Near_Jump)
  FFF54741  05D315FE          bsr.a   sub_FFF35D14  ; XREF OUT: 0xFFF35D14:sub_FFF35D14
loc_FFF54745:
  ; XREF IN: 0xFFF546E1(Code_Near_Jump), 0xFFF54723(Code_Near_Jump)
  FFF54745  FB527C0F0000      mov.l   #byte_F7C, r5  ; XREF OUT: 0x00000F7C:byte_F7C
  FFF5474B  F457              btst    #7, [r5].b
  FFF5474D  FCDB52            scgeu.l r5
  FFF54750  EF51              mov.l   r5, r1
  FFF54752  3F660E            rtsd    #38h, r6-r6
