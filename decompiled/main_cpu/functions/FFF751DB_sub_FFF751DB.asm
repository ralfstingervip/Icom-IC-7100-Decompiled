; ============================================================================
; Function: sub_FFF751DB
; Address:  0xFFF751DB - 0xFFF752B1 (size=214 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF78801 (sub_FFF78801) [Code_Near_Call]
;   -> 0xFFF74EB4 (sub_FFF74EB4) [Code_Near_Call]
; ============================================================================

sub_FFF751DB:
  ; XREF IN: 0xFFF87DEC(Data_Offset)
  FFF751DB  6E6B              pushm   r6-r11
  FFF751DD  7100C4            add     #-3Ch, sp, sp
  FFF751E0  EF47              mov.l   r4, r7
  FFF751E2  EF39              mov.l   r3, r9
  FFF751E4  EF2A              mov.l   r2, r10
  FFF751E6  EF18              mov.l   r1, r8
  FFF751E8  3E0E00            mov.l   #0, 3Ch+var_4[sp]
  FFF751EB  6114              cmp     #1, r4
  FFF751ED  16                beq.s   loc_FFF751F3  ; XREF OUT: 0xFFF751F3:loc_FFF751F3
  FFF751EE  6127              cmp     #2, r7
  FFF751F0  3BBA00            bne.w   loc_FFF752AA  ; XREF OUT: 0xFFF752AA:loc_FFF752AA
loc_FFF751F3:
  ; XREF IN: 0xFFF751ED(Code_Near_Jump)
  FFF751F3  ED0B17            mov.l   3Ch+arg_4[sp], r11
  FFF751F6  ED0F16            mov.l   3Ch+arg_0[sp], r15
  FFF751F9  752B26            and     #26h, r11 ; '&'
  FFF751FC  763F2401          or      #124h, r15
  FFF75200  E70B17            mov.l   r11, 3Ch+arg_4[sp]
  FFF75203  7C7F              btst    #7, r15
  FFF75205  210C              bne.b   loc_FFF75211  ; XREF OUT: 0xFFF75211:loc_FFF75211
  FFF75207  780B              bset    #0, r11
  FFF75209  E70B17            mov.l   r11, 3Ch+arg_4[sp]
  FFF7520C  762F6DFF          and     #-93h, r15
  FFF75210  0D                bra.s   loc_FFF75215  ; XREF OUT: 0xFFF75215:loc_FFF75215
loc_FFF75211:
  ; XREF IN: 0xFFF75205(Code_Near_Jump)
  FFF75211  763F9200          or      #92h, r15
loc_FFF75215:
  ; XREF IN: 0xFFF75210(Code_Near_Jump)
  FFF75215  6127              cmp     #2, r7
  FFF75217  1A                bne.s   loc_FFF75221  ; XREF OUT: 0xFFF75221:loc_FFF75221
  FFF75218  784B              bset    #4, r11
  FFF7521A  E70B17            mov.l   r11, 3Ch+arg_4[sp]
  FFF7521D  753F49            or      #49h, r15 ; 'I'
  FFF75220  0C                bra.s   loc_FFF75224  ; XREF OUT: 0xFFF75224:loc_FFF75224
loc_FFF75221:
  ; XREF IN: 0xFFF75217(Code_Near_Jump)
  FFF75221  752FB6            and     #-4Ah, r15
loc_FFF75224:
  ; XREF IN: 0xFFF75220(Code_Near_Jump)
  FFF75224  E70F16            mov.l   r15, 3Ch+arg_0[sp]
  FFF75227  7C1B              btst    #1, r11
  FFF75229  17                beq.s   loc_FFF75230  ; XREF OUT: 0xFFF75230:loc_FFF75230
  FFF7522A  752FC0            and     #-40h, r15
  FFF7522D  E70F16            mov.l   r15, 3Ch+arg_0[sp]
loc_FFF75230:
  ; XREF IN: 0xFFF75229(Code_Near_Jump)
  FFF75230  EF01              mov.l   sp, r1
  FFF75232  754338            mov.l   #38h, r3 ; '8'
  FFF75235  6602              mov.l   #0, r2
  FFF75237  7F88              sstr.b
  FFF75239  AE86              mov.l   3Ch+arg_10[sp], r6
  FFF7523B  E5600505          mov.l   14h[r6], 3Ch+var_28[sp]
  FFF7523F  E5600707          mov.l   1Ch[r6], 3Ch+var_20[sp]
  FFF75243  E5600606          mov.l   18h[r6], 3Ch+var_24[sp]
  FFF75247  E5600808          mov.l   20h[r6], 3Ch+var_1C[sp]
  FFF7524B  E5600909          mov.l   24h[r6], 3Ch+var_18[sp]
  FFF7524F  E5600A0A          mov.l   28h[r6], 3Ch+var_14[sp]
  FFF75253  E5600B0B          mov.l   2Ch[r6], 3Ch+var_10[sp]
  FFF75257  E5600C0C          mov.l   30h[r6], 3Ch+var_C[sp]
  FFF7525B  E5600D0D          mov.l   34h[r6], 3Ch+var_8[sp]
  FFF7525F  7EA0              push.l  sp
  FFF75261  71053C            add     #40h+var_4, sp, r5
  FFF75264  7EA5              push.l  r5
  FFF75266  ED0E1A            mov.l   44h+arg_8[sp], r14
  FFF75269  7EAE              push.l  r14
  FFF7526B  FB4A0210          mov.l   #1002h, r4
  FFF7526F  EF81              mov.l   r8, r1
  FFF75271  EFA2              mov.l   r10, r2
  FFF75273  EF93              mov.l   r9, r3
  FFF75275  058C3500          bsr.a   sub_FFF78801  ; XREF OUT: 0xFFF78801:sub_FFF78801
  FFF75279  62C0              add     #0Ch, sp
  FFF7527B  6101              cmp     #0, r1
  FFF7527D  11                beq.s   loc_FFF75286  ; XREF OUT: 0xFFF75286:loc_FFF75286
  FFF7527E  AE0C              mov.l   3Ch+arg_C[sp], r4
  FFF75280  E1040E            mov.l   3Ch+var_4[sp], [r4]
  FFF75283  3F6B15            rtsd    #54h, r6-r11 ; 'T'
loc_FFF75286:
  ; XREF IN: 0xFFF7527D(Code_Near_Jump)
  FFF75286  6605              mov.l   #0, r5
  FFF75288  7EA6              push.l  r6
  FFF7528A  AE84              mov.l   40h+arg_C[sp], r4
  FFF7528C  7EA4              push.l  r4
  FFF7528E  7EA5              push.l  r5
  FFF75290  7EA5              push.l  r5
  FFF75292  7EAB              push.l  r11
  FFF75294  ED0F1B            mov.l   50h+arg_0[sp], r15
  FFF75297  7EAF              push.l  r15
  FFF75299  AF83              mov.l   54h+arg_8[sp], r3
  FFF7529B  AD02              mov.l   54h+var_4[sp], r2
  FFF7529D  EF81              mov.l   r8, r1
  FFF7529F  EF74              mov.l   r7, r4
  FFF752A1  3913FC            bsr.w   sub_FFF74EB4  ; XREF OUT: 0xFFF74EB4:sub_FFF74EB4
  FFF752A4  710018            add     #18h, sp, sp
  FFF752A7  3F6B15            rtsd    #54h, r6-r11 ; 'T'
loc_FFF752AA:
  ; XREF IN: 0xFFF751F0(Code_Near_Jump)
  FFF752AA  FB1AECB9          mov.l   #-4614h, r1
  FFF752AE  3F6B15            rtsd    #54h, r6-r11
