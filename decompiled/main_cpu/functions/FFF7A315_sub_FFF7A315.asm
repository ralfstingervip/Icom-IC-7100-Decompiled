; ============================================================================
; Function: sub_FFF7A315
; Address:  0xFFF7A315 - 0xFFF7A512 (size=509 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF60F22 (sub_FFF60E76) [Code_Near_Call]
;   <- 0xFFF76A1E (sub_FFF76841) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF77E01 (sub_FFF77E01) [Code_Near_Call]
;   -> 0xFFF78105 (sub_FFF78105) [Code_Near_Call]
;   -> 0xFFF7644F (sub_FFF7644F) [Code_Near_Call]
;   -> 0xFFF7A7C5 (sub_FFF7A7C5) [Code_Near_Call]
;   -> 0xFFF7A897 (sub_FFF7A897) [Code_Near_Call]
; ============================================================================

sub_FFF7A315:
  ; XREF IN: 0xFFF60F22(Code_Near_Call), 0xFFF76A1E(Code_Near_Call)
  FFF7A315  6E6B              pushm   r6-r11
  FFF7A317  710080            add     #-80h, sp, sp
  FFF7A31A  EF37              mov.l   r3, r7
  FFF7A31C  EF28              mov.l   r2, r8
  FFF7A31E  05E3DAFF          bsr.a   sub_FFF77E01  ; XREF OUT: 0xFFF77E01:sub_FFF77E01
  FFF7A322  711900            add     #0, r1, r9
  FFF7A325  2805              bge.b   loc_FFF7A32A  ; XREF OUT: 0xFFF7A32A:loc_FFF7A32A
  FFF7A327  38E301            bra.w   loc_FFF7A50A  ; XREF OUT: 0xFFF7A50A:loc_FFF7A50A
loc_FFF7A32A:
  ; XREF IN: 0xFFF7A325(Code_Near_Jump)
  FFF7A32A  FDA495            shar    #4, r9, r5
  FFF7A32D  64F5              and     #0Fh, r5
  FFF7A32F  FB1AFAB9          mov.l   #-4606h, r1
  FFF7A333  61F5              cmp     #0Fh, r5
  FFF7A335  3BDA01            bne.w   loc_FFF7A50F  ; XREF OUT: 0xFFF7A50F:loc_FFF7A50F
  FFF7A338  EF91              mov.l   r9, r1
  FFF7A33A  05CBDDFF          bsr.a   sub_FFF78105  ; XREF OUT: 0xFFF78105:sub_FFF78105
  FFF7A33E  6101              cmp     #0, r1
  FFF7A340  3BC301            bne.w   loc_FFF7A503  ; XREF OUT: 0xFFF7A503:loc_FFF7A503
  FFF7A343  FDA894            shar    #8, r9, r4
  FFF7A346  5B44              movu.b  r4, r4
  FFF7A348  FB52247FF8FF      mov.l   #byte_FFF87F24, r5; BE32 data -> 0xFFF87F44  ; XREF OUT: 0xFFF87F24:byte_FFF87F24
  FFF7A34E  6C34              shll    #3, r4
  FFF7A350  4B45              add     r4, r5
  FFF7A352  EF01              mov.l   sp, r1
  FFF7A354  754314            mov.l   #14h, r3
  FFF7A357  6602              mov.l   #0, r2
  FFF7A359  EC5B              mov.l   [r5], r11
  FFF7A35B  7F88              sstr.b
  FFF7A35D  71040C            add     #80h+var_74, sp, r4
  FFF7A360  ECB5              mov.l   [r11], r5
  FFF7A362  7EA4              push.l  r4
  FFF7A364  710408            add     #84h+var_7C, sp, r4
  FFF7A367  7EA4              push.l  r4
  FFF7A369  710408            add     #88h+var_80, sp, r4
  FFF7A36C  71031C            add     #88h+var_6C, sp, r3
  FFF7A36F  6612              mov.l   #1, r2
  FFF7A371  EF91              mov.l   r9, r1
  FFF7A373  7F15              jsr     r5
  FFF7A375  6280              add     #8, sp
  FFF7A377  711600            add     #0, r1, r6
  FFF7A37A  3B8401            bne.w   loc_FFF7A4FE  ; XREF OUT: 0xFFF7A4FE:loc_FFF7A4FE
  FFF7A37D  FBA27C320100      mov.l   #byte_1327C, r10  ; XREF OUT: 0x0001327C:byte_1327C
  FFF7A383  610A              cmp     #0, r10
  FFF7A385  3A6C01            beq.w   loc_FFF7A4F1  ; XREF OUT: 0xFFF7A4F1:loc_FFF7A4F1
  FFF7A388  6108              cmp     #0, r8
  FFF7A38A  3A2801            beq.w   loc_FFF7A4B2  ; XREF OUT: 0xFFF7A4B2:loc_FFF7A4B2
  FFF7A38D  EDB504            mov.l   10h[r11], r5
  FFF7A390  6105              cmp     #0, r5
  FFF7A392  201A              beq.b   loc_FFF7A3AC  ; XREF OUT: 0xFFF7A3AC:loc_FFF7A3AC
  FFF7A394  EF03              mov.l   sp, r3
  FFF7A396  FB2214000180      mov.l   #-7FFEFFECh, r2
  FFF7A39C  EF91              mov.l   r9, r1
  FFF7A39E  7F15              jsr     r5
  FFF7A3A0  711600            add     #0, r1, r6
  FFF7A3A3  2809              bge.b   loc_FFF7A3AC  ; XREF OUT: 0xFFF7A3AC:loc_FFF7A3AC
  FFF7A3A5  7606E7B9          cmp     #-4619h, r6
  FFF7A3A9  3B4101            bne.w   loc_FFF7A4EA  ; XREF OUT: 0xFFF7A4EA:loc_FFF7A4EA
loc_FFF7A3AC:
  ; XREF IN: 0xFFF7A392(Code_Near_Jump), 0xFFF7A3A3(Code_Near_Jump)
  FFF7A3AC  A80D              mov.l   80h+var_7C[sp], r5
  FFF7A3AE  6105              cmp     #0, r5
  FFF7A3B0  3AFC00            beq.w   loc_FFF7A4AC  ; XREF OUT: 0xFFF7A4AC:loc_FFF7A4AC
  FFF7A3B3  B905              movu.w  80h+var_78[sp], r5
  FFF7A3B5  6105              cmp     #0, r5
  FFF7A3B7  1F                bne.s   loc_FFF7A3BE  ; XREF OUT: 0xFFF7A3BE:loc_FFF7A3BE
  FFF7A3B8  F90E02800020      mov.l   #200080h, 80h+var_78[sp]
loc_FFF7A3BE:
  ; XREF IN: 0xFFF7A3B7(Code_Near_Jump)
  FFF7A3BE  EF71              mov.l   r7, r1
  FFF7A3C0  754350            mov.l   #50h, r3 ; 'P'
  FFF7A3C3  6602              mov.l   #0, r2
  FFF7A3C5  7F88              sstr.b
  FFF7A3C7  A80C              mov.l   80h+var_7C[sp], r4
  FFF7A3C9  06C50404          cmp     80h+var_78[sp].uw, r4
  FFF7A3CD  2405              bgtu.b  loc_FFF7A3D2  ; XREF OUT: 0xFFF7A3D2:loc_FFF7A3D2
  FFF7A3CF  38DD00            bra.w   loc_FFF7A4AC  ; XREF OUT: 0xFFF7A4AC:loc_FFF7A4AC
loc_FFF7A3D2:
  ; XREF IN: 0xFFF7A3CD(Code_Near_Jump)
  FFF7A3D2  F87480            mov.b   #-80h, [r7]
  FFF7A3D5  B905              movu.w  80h+var_78[sp], r5
  FFF7A3D7  A0FD              mov.l   r5, 0Ch[r7]
  FFF7A3D9  A80B              mov.l   80h+var_7C[sp], r3
  FFF7A3DB  4353              sub     r5, r3
  FFF7A3DD  A173              mov.l   r3, 10h[r7]
  FFF7A3DF  3C7301            mov.b   #1, 3[r7]
  FFF7A3E2  B90D              movu.w  80h+var_76[sp], r5
  FFF7A3E4  6115              cmp     #1, r5
  FFF7A3E6  2B09              ble.b   loc_FFF7A3EF  ; XREF OUT: 0xFFF7A3EF:loc_FFF7A3EF
  FFF7A3E8  3C7201            mov.b   #1, 2[r7]
  FFF7A3EB  3D7200            mov.w   #0, 4[r7]
  FFF7A3EE  0F                bra.s   loc_FFF7A3F5  ; XREF OUT: 0xFFF7A3F5:loc_FFF7A3F5
loc_FFF7A3EF:
  ; XREF IN: 0xFFF7A3E6(Code_Near_Jump)
  FFF7A3EF  3C7200            mov.b   #0, 2[r7]
  FFF7A3F2  3D7201            mov.w   #1, 4[r7]
loc_FFF7A3F5:
  ; XREF IN: 0xFFF7A3EE(Code_Near_Jump)
  FFF7A3F5  A80C              mov.l   80h+var_7C[sp], r4
  FFF7A3F7  B902              movu.w  80h+var_78[sp], r2
  FFF7A3F9  B90B              movu.w  80h+var_76[sp], r3
  FFF7A3FB  6014              sub     #1, r4
  FFF7A3FD  FF3523            mul     r2, r3, r5
  FFF7A400  EF43              mov.l   r4, r3
  FFF7A402  FC2753            divu    r5, r3
  FFF7A405  EF35              mov.l   r3, r5
  FFF7A407  7603FF03          cmp     #3FFh, r3
  FFF7A40B  2506              bleu.b  loc_FFF7A411  ; XREF OUT: 0xFFF7A411:loc_FFF7A411
  FFF7A40D  FB5AFF03          mov.l   #3FFh, r5
loc_FFF7A411:
  ; XREF IN: 0xFFF7A40B(Code_Near_Jump)
  FFF7A411  9175              mov.w   r5, 8[r7]
  FFF7A413  B902              movu.w  80h+var_78[sp], r2
  FFF7A415  FF3532            mul     r3, r2, r5
  FFF7A418  06CD0505          mul     80h+var_76[sp].uw, r5
  FFF7A41C  4354              sub     r5, r4
  FFF7A41E  EF45              mov.l   r4, r5
  FFF7A420  FC2725            divu    r2, r5
  FFF7A423  7555FF            cmp     #-1, r5
  FFF7A426  2505              bleu.b  loc_FFF7A42B  ; XREF OUT: 0xFFF7A42B:loc_FFF7A42B
  FFF7A428  7545FF            mov.l   #-1, r5
loc_FFF7A42B:
  ; XREF IN: 0xFFF7A426(Code_Near_Jump)
  FFF7A42B  81F5              mov.b   r5, 6[r7]
  FFF7A42D  5B55              movu.b  r5, r5
  FFF7A42F  06CD0504          mul     80h+var_78[sp].uw, r5
  FFF7A433  4354              sub     r5, r4
  FFF7A435  6214              add     #1, r4
  FFF7A437  75543F            cmp     #3Fh, r4 ; '?'
  FFF7A43A  2505              bleu.b  loc_FFF7A43F  ; XREF OUT: 0xFFF7A43F:loc_FFF7A43F
  FFF7A43C  75443F            mov.l   #3Fh, r4 ; '?'
loc_FFF7A43F:
  ; XREF IN: 0xFFF7A43A(Code_Near_Jump)
  FFF7A43F  81FC              mov.b   r4, 7[r7]
  FFF7A441  710118            add     #80h+var_68, sp, r1
  FFF7A444  754334            mov.l   #34h, r3 ; '4'
  FFF7A447  6602              mov.l   #0, r2
  FFF7A449  7F88              sstr.b
  FFF7A44B  71054C            add     #80h+var_34, sp, r5
  FFF7A44E  7EA5              push.l  r5
  FFF7A450  A903              mov.l   84h+var_74[sp], r3
  FFF7A452  A881              mov.l   84h+var_7C[sp], r1
  FFF7A454  71041C            add     #84h+var_68, sp, r4
  FFF7A457  6602              mov.l   #0, r2
  FFF7A459  05F6BFFF          bsr.a   sub_FFF7644F  ; XREF OUT: 0xFFF7644F:sub_FFF7644F
  FFF7A45D  6240              add     #4, sp
  FFF7A45F  711600            add     #0, r1, r6
  FFF7A462  2805              bge.b   loc_FFF7A467  ; XREF OUT: 0xFFF7A467:loc_FFF7A467
  FFF7A464  388600            bra.w   loc_FFF7A4EA  ; XREF OUT: 0xFFF7A4EA:loc_FFF7A4EA
loc_FFF7A467:
  ; XREF IN: 0xFFF7A462(Code_Near_Jump)
  FFF7A467  59054C            movu.b  80h+var_34[sp], r5
  FFF7A46A  6115              cmp     #1, r5
  FFF7A46C  200C              beq.b   loc_FFF7A478  ; XREF OUT: 0xFFF7A478:loc_FFF7A478
  FFF7A46E  6125              cmp     #2, r5
  FFF7A470  2013              beq.b   loc_FFF7A483  ; XREF OUT: 0xFFF7A483:loc_FFF7A483
  FFF7A472  6135              cmp     #3, r5
  FFF7A474  202D              beq.b   loc_FFF7A4A1  ; XREF OUT: 0xFFF7A4A1:loc_FFF7A4A1
  FFF7A476  2E3C              bra.b   loc_FFF7A4B2  ; XREF OUT: 0xFFF7A4B2:loc_FFF7A4B2
loc_FFF7A478:
  ; XREF IN: 0xFFF7A46C(Code_Near_Jump)
  FFF7A478  FB3236D5F9FF      mov.l   #unk_FFF9D536, r3  ; XREF OUT: 0xFFF9D536:unk_FFF9D536
  FFF7A47E  C43701            mov.b   [r3], 1[r7]
  FFF7A481  2E31              bra.b   loc_FFF7A4B2  ; XREF OUT: 0xFFF7A4B2:loc_FFF7A4B2
loc_FFF7A483:
  ; XREF IN: 0xFFF7A470(Code_Near_Jump)
  FFF7A483  A80D              mov.l   80h+var_7C[sp], r5
  FFF7A485  A88C              mov.l   80h+var_74[sp], r4
  FFF7A487  FB3236D5F9FF      mov.l   #unk_FFF9D536, r3  ; XREF OUT: 0xFFF9D536:unk_FFF9D536
  FFF7A48D  FD6245            shll    r4, r5
  FFF7A490  740500000002      cmp     #2000000h, r5
  FFF7A496  2305              bltu.b  loc_FFF7A49B  ; XREF OUT: 0xFFF7A49B:loc_FFF7A49B
  FFF7A498  B0B5              movu.b  2[r3], r5
  FFF7A49A  0B                bra.s   loc_FFF7A49D  ; XREF OUT: 0xFFF7A49D:loc_FFF7A49D
loc_FFF7A49B:
  ; XREF IN: 0xFFF7A496(Code_Near_Jump)
  FFF7A49B  B03D              movu.b  1[r3], r5
loc_FFF7A49D:
  ; XREF IN: 0xFFF7A49A(Code_Near_Jump)
  FFF7A49D  807D              mov.b   r5, 1[r7]
  FFF7A49F  2E13              bra.b   loc_FFF7A4B2  ; XREF OUT: 0xFFF7A4B2:loc_FFF7A4B2
loc_FFF7A4A1:
  ; XREF IN: 0xFFF7A474(Code_Near_Jump)
  FFF7A4A1  FB3236D5F9FF      mov.l   #unk_FFF9D536, r3  ; XREF OUT: 0xFFF9D536:unk_FFF9D536
  FFF7A4A7  C5370301          mov.b   3[r3], 1[r7]
  FFF7A4AB  0F                bra.s   loc_FFF7A4B2  ; XREF OUT: 0xFFF7A4B2:loc_FFF7A4B2
loc_FFF7A4AC:
  ; XREF IN: 0xFFF7A3B0(Code_Near_Jump), 0xFFF7A3CF(Code_Near_Jump)
  FFF7A4AC  FB6AEAB9          mov.l   #-4616h, r6
  FFF7A4B0  2E3A              bra.b   loc_FFF7A4EA  ; XREF OUT: 0xFFF7A4EA:loc_FFF7A4EA
loc_FFF7A4B2:
  ; XREF IN: 0xFFF7A38A(Code_Near_Jump), 0xFFF7A476(Code_Near_Jump), 0xFFF7A481(Code_Near_Jump), 0xFFF7A49F(Code_Near_Jump), 0xFFF7A4AB(Code_Near_Jump)
  FFF7A4B2  6614              mov.l   #1, r4
  FFF7A4B4  A88D              mov.l   80h+var_74[sp], r5
  FFF7A4B6  EF43              mov.l   r4, r3
  FFF7A4B8  FD6253            shll    r5, r3
  FFF7A4BB  EFA1              mov.l   r10, r1
  FFF7A4BD  6602              mov.l   #0, r2
  FFF7A4BF  7F88              sstr.b
  FFF7A4C1  EF72              mov.l   r7, r2
  FFF7A4C3  EFA1              mov.l   r10, r1
  FFF7A4C5  05000300          bsr.a   sub_FFF7A7C5  ; XREF OUT: 0xFFF7A7C5:sub_FFF7A7C5
  FFF7A4C9  711600            add     #0, r1, r6
  FFF7A4CC  211E              bne.b   loc_FFF7A4EA  ; XREF OUT: 0xFFF7A4EA:loc_FFF7A4EA
  FFF7A4CE  6614              mov.l   #1, r4
  FFF7A4D0  EDB503            mov.l   0Ch[r11], r5
  FFF7A4D3  7EA4              push.l  r4
  FFF7A4D5  A80B              mov.l   84h+var_80[sp], r3
  FFF7A4D7  A981              mov.l   84h+var_6C[sp], r1
  FFF7A4D9  EF92              mov.l   r9, r2
  FFF7A4DB  EFA4              mov.l   r10, r4
  FFF7A4DD  7F15              jsr     r5
  FFF7A4DF  6240              add     #4, sp
  FFF7A4E1  FB6AFFB9          mov.l   #-4601h, r6
  FFF7A4E5  6111              cmp     #1, r1
  FFF7A4E7  1B                bne.s   loc_FFF7A4EA  ; XREF OUT: 0xFFF7A4EA:loc_FFF7A4EA
  FFF7A4E8  6606              mov.l   #0, r6
loc_FFF7A4EA:
  ; XREF IN: 0xFFF7A3A9(Code_Near_Jump), 0xFFF7A464(Code_Near_Jump), 0xFFF7A4B0(Code_Near_Jump), 0xFFF7A4CC(Code_Near_Jump), 0xFFF7A4E7(Code_Near_Jump)
  FFF7A4EA  EFA1              mov.l   r10, r1
  FFF7A4EC  05AB0300          bsr.a   sub_FFF7A897  ; XREF OUT: 0xFFF7A897:sub_FFF7A897
  FFF7A4F0  0D                bra.s   loc_FFF7A4F5  ; XREF OUT: 0xFFF7A4F5:loc_FFF7A4F5
loc_FFF7A4F1:
  ; XREF IN: 0xFFF7A385(Code_Near_Jump)
  FFF7A4F1  FB6AFCB9          mov.l   #-4604h, r6
loc_FFF7A4F5:
  ; XREF IN: 0xFFF7A4F0(Code_Near_Jump)
  FFF7A4F5  EDB501            mov.l   4[r11], r5
  FFF7A4F8  A909              mov.l   80h+var_6C[sp], r1
  FFF7A4FA  EF92              mov.l   r9, r2
  FFF7A4FC  7F15              jsr     r5
loc_FFF7A4FE:
  ; XREF IN: 0xFFF7A37A(Code_Near_Jump)
  FFF7A4FE  EF61              mov.l   r6, r1
  FFF7A500  3F6B26            rtsd    #98h, r6-r11
loc_FFF7A503:
  ; XREF IN: 0xFFF7A340(Code_Near_Jump)
  FFF7A503  FB1AF5B9          mov.l   #-460Bh, r1
  FFF7A507  3F6B26            rtsd    #98h, r6-r11
loc_FFF7A50A:
  ; XREF IN: 0xFFF7A327(Code_Near_Jump)
  FFF7A50A  EF91              mov.l   r9, r1
  FFF7A50C  3F6B26            rtsd    #98h, r6-r11
loc_FFF7A50F:
  ; XREF IN: 0xFFF7A335(Code_Near_Jump)
  FFF7A50F  3F6B26            rtsd    #98h, r6-r11
