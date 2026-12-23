; ============================================================================
; Function: sub_FFF554C7
; Address:  0xFFF554C7 - 0xFFF555B3 (size=236 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2C3A2 (sub_FFF2C2D2) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF395DA (sub_FFF395DA) [Code_Near_Call]
;   -> 0xFFF1A958 (sub_FFF1A958) [Code_Near_Call]
;   -> 0xFFF2CCBC (sub_FFF2CCBC) [Code_Near_Call]
;   -> 0xFFF1A9C9 (sub_FFF1A9C9) [Code_Near_Call]
; ============================================================================

sub_FFF554C7:
  ; XREF IN: 0xFFF2C3A2(Code_Near_Call)
  FFF554C7  6E6C              pushm   r6-r12
  FFF554C9  60C0              sub     #0Ch, sp
  FFF554CB  EF19              mov.l   r1, r9
  FFF554CD  EF01              mov.l   sp, r1
  FFF554CF  EF2B              mov.l   r2, r11
  FFF554D1  EF3A              mov.l   r3, r10
  FFF554D3  050741FE          bsr.a   sub_FFF395DA  ; XREF OUT: 0xFFF395DA:sub_FFF395DA
  FFF554D7  FB82F3F10000      mov.l   #byte_F1F3, r8  ; XREF OUT: 0x0000F1F3:byte_F1F3
  FFF554DD  598402            movu.b  2[r8], r4
  FFF554E0  FBC2F6F10000      mov.l   #byte_F1F6, r12  ; XREF OUT: 0x0000F1F6:byte_F1F6
  FFF554E6  598301            movu.b  1[r8], r3
  FFF554E9  5885              movu.b  [r8], r5
  FFF554EB  755499            cmp     #-67h, r4
  FFF554EE  211B              bne.b   loc_FFF55509  ; XREF OUT: 0xFFF55509:loc_FFF55509
  FFF554F0  755399            cmp     #-67h, r3
  FFF554F3  2116              bne.b   loc_FFF55509  ; XREF OUT: 0xFFF55509:loc_FFF55509
  FFF554F5  755599            cmp     #-67h, r5
  FFF554F8  2111              bne.b   loc_FFF55509  ; XREF OUT: 0xFFF55509:loc_FFF55509
  FFF554FA  C40802            mov.b   0Ch+var_C[sp], 2[r8]
  FFF554FD  C5080101          mov.b   0Ch+var_B[sp], 1[r8]
  FFF55501  C10802            mov.b   0Ch+var_A[sp], [r8]
  FFF55504  6619              mov.l   #1, r9
  FFF55506  388600            bra.w   loc_FFF5558C  ; XREF OUT: 0xFFF5558C:loc_FFF5558C
loc_FFF55509:
  ; XREF IN: 0xFFF554EE(Code_Near_Jump), 0xFFF554F3(Code_Near_Jump), 0xFFF554F8(Code_Near_Jump)
  FFF55509  8204              mov.b   r4, 0Ch+var_4[sp]
  FFF5550B  820B              mov.b   r3, 0Ch+var_3[sp]
  FFF5550D  8285              mov.b   r5, 0Ch+var_2[sp]
  FFF5550F  3C0B00            mov.b   #0, 0Ch+var_1[sp]
  FFF55512  6647              mov.l   #4, r7
  FFF55514  710608            add     #0Ch+var_4, sp, r6
loc_FFF55517:
  ; XREF IN: 0xFFF55522(Code_Near_Jump)
  FFF55517  5861              movu.b  [r6], r1
  FFF55519  053F54FC          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF5551D  FD2061            mov.b   r1, [r6+]
  FFF55520  6017              sub     #1, r7
  FFF55522  21F5              bne.b   loc_FFF55517  ; XREF OUT: 0xFFF55517:loc_FFF55517
  FFF55524  710108            add     #0Ch+var_4, sp, r1
  FFF55527  5BB3              movu.b  r11, r3
  FFF55529  5BA2              movu.b  r10, r2
  FFF5552B  5B94              movu.b  r9, r4
  FFF5552D  058F77FD          bsr.a   sub_FFF2CCBC  ; XREF OUT: 0xFFF2CCBC:sub_FFF2CCBC
  FFF55531  B204              movu.b  0Ch+var_4[sp], r4
  FFF55533  EF19              mov.l   r1, r9
  FFF55535  6104              cmp     #0, r4
  FFF55537  2119              bne.b   loc_FFF55550  ; XREF OUT: 0xFFF55550:loc_FFF55550
  FFF55539  B20D              movu.b  0Ch+var_3[sp], r5
  FFF5553B  6115              cmp     #1, r5
  FFF5553D  2113              bne.b   loc_FFF55550  ; XREF OUT: 0xFFF55550:loc_FFF55550
  FFF5553F  B285              movu.b  0Ch+var_2[sp], r5
  FFF55541  6115              cmp     #1, r5
  FFF55543  210D              bne.b   loc_FFF55550  ; XREF OUT: 0xFFF55550:loc_FFF55550
  FFF55545  6613              mov.l   #1, r3
  FFF55547  EF32              mov.l   r3, r2
  FFF55549  710108            add     #0Ch+var_4, sp, r1
  FFF5554C  6624              mov.l   #2, r4
  FFF5554E  2E1D              bra.b   loc_FFF5556B  ; XREF OUT: 0xFFF5556B:loc_FFF5556B
loc_FFF55550:
  ; XREF IN: 0xFFF55537(Code_Near_Jump), 0xFFF5553D(Code_Near_Jump), 0xFFF55543(Code_Near_Jump)
  FFF55550  755463            cmp     #63h, r4 ; 'c'
  FFF55553  211C              bne.b   loc_FFF5556F  ; XREF OUT: 0xFFF5556F:loc_FFF5556F
  FFF55555  B20D              movu.b  0Ch+var_3[sp], r5
  FFF55557  61C5              cmp     #0Ch, r5
  FFF55559  2116              bne.b   loc_FFF5556F  ; XREF OUT: 0xFFF5556F:loc_FFF5556F
  FFF5555B  B285              movu.b  0Ch+var_2[sp], r5
  FFF5555D  75551F            cmp     #1Fh, r5
  FFF55560  210F              bne.b   loc_FFF5556F  ; XREF OUT: 0xFFF5556F:loc_FFF5556F
  FFF55562  710108            add     #0Ch+var_4, sp, r1
  FFF55565  6624              mov.l   #2, r4
  FFF55567  6603              mov.l   #0, r3
  FFF55569  6612              mov.l   #1, r2
loc_FFF5556B:
  ; XREF IN: 0xFFF5554E(Code_Near_Jump)
  FFF5556B  055177FD          bsr.a   sub_FFF2CCBC  ; XREF OUT: 0xFFF2CCBC:sub_FFF2CCBC
loc_FFF5556F:
  ; XREF IN: 0xFFF55553(Code_Near_Jump), 0xFFF55559(Code_Near_Jump), 0xFFF55560(Code_Near_Jump)
  FFF5556F  6647              mov.l   #4, r7
  FFF55571  710608            add     #0Ch+var_4, sp, r6
loc_FFF55574:
  ; XREF IN: 0xFFF5557F(Code_Near_Jump)
  FFF55574  5861              movu.b  [r6], r1
  FFF55576  055354FC          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF5557A  FD2061            mov.b   r1, [r6+]
  FFF5557D  6017              sub     #1, r7
  FFF5557F  21F5              bne.b   loc_FFF55574  ; XREF OUT: 0xFFF55574:loc_FFF55574
  FFF55581  C5080802          mov.b   0Ch+var_4[sp], 2[r8]
  FFF55585  C5080901          mov.b   0Ch+var_3[sp], 1[r8]
  FFF55589  C1080A            mov.b   0Ch+var_2[sp], [r8]
loc_FFF5558C:
  ; XREF IN: 0xFFF55506(Code_Near_Jump)
  FFF5558C  58C5              movu.b  [r12], r5
  FFF5558E  755599            cmp     #-67h, r5
  FFF55591  211D              bne.b   loc_FFF555AE  ; XREF OUT: 0xFFF555AE:loc_FFF555AE
  FFF55593  59C501            movu.b  1[r12], r5
  FFF55596  755599            cmp     #-67h, r5
  FFF55599  2115              bne.b   loc_FFF555AE  ; XREF OUT: 0xFFF555AE:loc_FFF555AE
  FFF5559B  59C502            movu.b  2[r12], r5
  FFF5559E  755599            cmp     #-67h, r5
  FFF555A1  210D              bne.b   loc_FFF555AE  ; XREF OUT: 0xFFF555AE:loc_FFF555AE
  FFF555A3  C10C04            mov.b   0Ch+var_8[sp], [r12]
  FFF555A6  C50C0501          mov.b   0Ch+var_7[sp], 1[r12]
  FFF555AA  C50C0602          mov.b   0Ch+var_6[sp], 2[r12]
loc_FFF555AE:
  ; XREF IN: 0xFFF55591(Code_Near_Jump), 0xFFF55599(Code_Near_Jump), 0xFFF555A1(Code_Near_Jump)
  FFF555AE  EF91              mov.l   r9, r1
  FFF555B0  3F6C0A            rtsd    #28h, r6-r12
