; ============================================================================
; Function: sub_FFF76584
; Address:  0xFFF76584 - 0xFFF767ED (size=617 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF6100C (sub_FFF60E76) [Code_Near_Call]
;   <- 0xFFF76A41 (sub_FFF76841) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF77E01 (sub_FFF77E01) [Code_Near_Call]
;   -> 0xFFF78105 (sub_FFF78105) [Code_Near_Call]
;   -> 0xFFF7644F (sub_FFF7644F) [Code_Near_Call]
;   -> 0xFFF7652E (sub_FFF7652E) [Code_Near_Call]
;   -> 0xFFF7A5B1 (sub_FFF7A5B1) [Code_Near_Call]
;   -> 0xFFF763C8 (sub_FFF763C8) [Code_Near_Call]
;   -> 0xFFF7A897 (sub_FFF7A897) [Code_Near_Call]
; Strings referenced (2):
;   0xFFF87E14: 'GR-FILE '
;   0xFFF9F82F: 'NO NAME    '
; ============================================================================

sub_FFF76584:
  ; XREF IN: 0xFFF6100C(Code_Near_Call), 0xFFF76A41(Code_Near_Call)
  FFF76584  6E6C              pushm   r6-r12
  FFF76586  72007CFF          add     #-84h, sp, sp
  FFF7658A  6609              mov.l   #0, r9
  FFF7658C  EF3A              mov.l   r3, r10
  FFF7658E  EF2C              mov.l   r2, r12
  FFF76590  EF16              mov.l   r1, r6
  FFF76592  EF01              mov.l   sp, r1
  FFF76594  754314            mov.l   #14h, r3
  FFF76597  EF92              mov.l   r9, r2
  FFF76599  7F88              sstr.b
  FFF7659B  710114            add     #84h+var_70, sp, r1
  FFF7659E  754334            mov.l   #34h, r3 ; '4'
  FFF765A1  EF92              mov.l   r9, r2
  FFF765A3  7F88              sstr.b
  FFF765A5  EF61              mov.l   r6, r1
  FFF765A7  055A1800          bsr.a   sub_FFF77E01  ; XREF OUT: 0xFFF77E01:sub_FFF77E01
  FFF765AB  EF18              mov.l   r1, r8
  FFF765AD  711600            add     #0, r1, r6
  FFF765B0  2805              bge.b   loc_FFF765B5  ; XREF OUT: 0xFFF765B5:loc_FFF765B5
  FFF765B2  381702            bra.w   loc_FFF767C9  ; XREF OUT: 0xFFF767C9:loc_FFF767C9
loc_FFF765B5:
  ; XREF IN: 0xFFF765B0(Code_Near_Jump)
  FFF765B5  FDA884            shar    #8, r8, r4
  FFF765B8  5B44              movu.b  r4, r4
  FFF765BA  FB52247FF8FF      mov.l   #byte_FFF87F24, r5; BE32 data -> 0xFFF87F44  ; XREF OUT: 0xFFF87F24:byte_FFF87F24
  FFF765C0  6C34              shll    #3, r4
  FFF765C2  4B45              add     r4, r5
  FFF765C4  EF81              mov.l   r8, r1
  FFF765C6  EC5B              mov.l   [r5], r11
  FFF765C8  053D1B00          bsr.a   sub_FFF78105  ; XREF OUT: 0xFFF78105:sub_FFF78105
  FFF765CC  FB6AF5B9          mov.l   #-460Bh, r6
  FFF765D0  6101              cmp     #0, r1
  FFF765D2  3BF701            bne.w   loc_FFF767C9  ; XREF OUT: 0xFFF767C9:loc_FFF767C9
  FFF765D5  71040C            add     #84h+var_78, sp, r4
  FFF765D8  ECB5              mov.l   [r11], r5
  FFF765DA  7EA4              push.l  r4
  FFF765DC  710408            add     #88h+var_80, sp, r4
  FFF765DF  7EA4              push.l  r4
  FFF765E1  710408            add     #8Ch+var_84, sp, r4
  FFF765E4  710350            add     #8Ch+var_3C, sp, r3
  FFF765E7  6612              mov.l   #1, r2
  FFF765E9  EF81              mov.l   r8, r1
  FFF765EB  7F15              jsr     r5
  FFF765ED  6280              add     #8, sp
  FFF765EF  711600            add     #0, r1, r6
  FFF765F2  3BD701            bne.w   loc_FFF767C9  ; XREF OUT: 0xFFF767C9:loc_FFF767C9
  FFF765F5  EDB504            mov.l   10h[r11], r5
  FFF765F8  6105              cmp     #0, r5
  FFF765FA  201A              beq.b   loc_FFF76614  ; XREF OUT: 0xFFF76614:loc_FFF76614
  FFF765FC  EF03              mov.l   sp, r3
  FFF765FE  FB2214000180      mov.l   #-7FFEFFECh, r2
  FFF76604  EF81              mov.l   r8, r1
  FFF76606  7F15              jsr     r5
  FFF76608  711600            add     #0, r1, r6
  FFF7660B  2809              bge.b   loc_FFF76614  ; XREF OUT: 0xFFF76614:loc_FFF76614
  FFF7660D  7606E7B9          cmp     #-4619h, r6
  FFF76611  3BA601            bne.w   loc_FFF767B7  ; XREF OUT: 0xFFF767B7:loc_FFF767B7
loc_FFF76614:
  ; XREF IN: 0xFFF765FA(Code_Near_Jump), 0xFFF7660B(Code_Near_Jump)
  FFF76614  610A              cmp     #0, r10
  FFF76616  2033              beq.b   loc_FFF76649  ; XREF OUT: 0xFFF76649:loc_FFF76649
  FFF76618  EDA501            mov.l   4[r10], r5
  FFF7661B  6105              cmp     #0, r5
  FFF7661D  2010              beq.b   loc_FFF7662D  ; XREF OUT: 0xFFF7662D:loc_FFF7662D
  FFF7661F  A80C              mov.l   84h+var_80[sp], r4
  FFF76621  6104              cmp     #0, r4
  FFF76623  10                beq.s   loc_FFF7662B  ; XREF OUT: 0xFFF7662B:loc_FFF7662B
  FFF76624  4754              cmp     r5, r4
  FFF76626  2205              bgeu.b  loc_FFF7662B  ; XREF OUT: 0xFFF7662B:loc_FFF7662B
  FFF76628  388B01            bra.w   loc_FFF767B3  ; XREF OUT: 0xFFF767B3:loc_FFF767B3
loc_FFF7662B:
  ; XREF IN: 0xFFF76623(Code_Near_Jump), 0xFFF76626(Code_Near_Jump)
  FFF7662B  A00D              mov.l   r5, 84h+var_80[sp]
loc_FFF7662D:
  ; XREF IN: 0xFFF7661D(Code_Near_Jump)
  FFF7662D  5DA504            movu.w  8[r10], r5
  FFF76630  6105              cmp     #0, r5
  FFF76632  17                beq.s   loc_FFF76639  ; XREF OUT: 0xFFF76639:loc_FFF76639
  FFF76633  9105              mov.w   r5, 84h+var_7C[sp]
  FFF76635  D5A00505          mov.w   0Ah[r10], 84h+var_7A[sp]
loc_FFF76639:
  ; XREF IN: 0xFFF76632(Code_Near_Jump)
  FFF76639  EDA503            mov.l   0Ch[r10], r5
  FFF7663C  6105              cmp     #0, r5
  FFF7663E  13                beq.s   loc_FFF76641  ; XREF OUT: 0xFFF76641:loc_FFF76641
  FFF7663F  A08D              mov.l   r5, 84h+var_78[sp]
loc_FFF76641:
  ; XREF IN: 0xFFF7663E(Code_Near_Jump)
  FFF76641  59A510            movu.b  10h[r10], r5
  FFF76644  6105              cmp     #0, r5
  FFF76646  13                beq.s   loc_FFF76649  ; XREF OUT: 0xFFF76649:loc_FFF76649
  FFF76647  8405              mov.b   r5, 84h+var_74[sp]
loc_FFF76649:
  ; XREF IN: 0xFFF76616(Code_Near_Jump), 0xFFF76646(Code_Near_Jump)
  FFF76649  A88D              mov.l   84h+var_78[sp], r5
  FFF7664B  6195              cmp     #9, r5
  FFF7664D  2805              bge.b   loc_FFF76652  ; XREF OUT: 0xFFF76652:loc_FFF76652
  FFF7664F  386401            bra.w   loc_FFF767B3  ; XREF OUT: 0xFFF767B3:loc_FFF767B3
loc_FFF76652:
  ; XREF IN: 0xFFF7664D(Code_Near_Jump)
  FFF76652  61F5              cmp     #0Fh, r5
  FFF76654  2B05              ble.b   loc_FFF76659  ; XREF OUT: 0xFFF76659:loc_FFF76659
  FFF76656  385D01            bra.w   loc_FFF767B3  ; XREF OUT: 0xFFF767B3:loc_FFF767B3
loc_FFF76659:
  ; XREF IN: 0xFFF76654(Code_Near_Jump)
  FFF76659  A80C              mov.l   84h+var_80[sp], r4
  FFF7665B  6104              cmp     #0, r4
  FFF7665D  3A5601            beq.w   loc_FFF767B3  ; XREF OUT: 0xFFF767B3:loc_FFF767B3
  FFF76660  6617              mov.l   #1, r7
  FFF76662  FD6257            shll    r5, r7
  FFF76665  FB42147EF8FF      mov.l   #aGrFile, r4; "GR-FILE "  ; XREF OUT: 0xFFF87E14:aGrFile
  FFF7666B  FB927B300100      mov.l   #byte_1307B, r9  ; XREF OUT: 0x0001307B:byte_1307B
  FFF76671  06A1044703        max     0Ch[r4].l, r7
  FFF76676  6109              cmp     #0, r9
  FFF76678  18                bne.s   loc_FFF76680  ; XREF OUT: 0xFFF76680:loc_FFF76680
  FFF76679  FB6AFCB9          mov.l   #-4604h, r6
  FFF7667D  383A01            bra.w   loc_FFF767B7  ; XREF OUT: 0xFFF767B7:loc_FFF767B7
loc_FFF76680:
  ; XREF IN: 0xFFF76678(Code_Near_Jump)
  FFF76680  610C              cmp     #0, r12
  FFF76682  200E              beq.b   loc_FFF76690  ; XREF OUT: 0xFFF76690:loc_FFF76690
  FFF76684  EFC2              mov.l   r12, r2
  FFF76686  71014C            add     #84h+var_38, sp, r1
  FFF76689  754334            mov.l   #34h, r3 ; '4'
  FFF7668C  7F8F              smovf
  FFF7668E  2E0C              bra.b   loc_FFF7669A  ; XREF OUT: 0xFFF7669A:loc_FFF7669A
loc_FFF76690:
  ; XREF IN: 0xFFF76682(Code_Near_Jump)
  FFF76690  71014C            add     #84h+var_38, sp, r1
  FFF76693  754334            mov.l   #34h, r3 ; '4'
  FFF76696  6602              mov.l   #0, r2
  FFF76698  7F88              sstr.b
loc_FFF7669A:
  ; XREF IN: 0xFFF7668E(Code_Near_Jump)
  FFF7669A  710514            add     #84h+var_70, sp, r5
  FFF7669D  7EA5              push.l  r5
  FFF7669F  A80A              mov.l   88h+var_84[sp], r2
  FFF766A1  A881              mov.l   88h+var_80[sp], r1
  FFF766A3  A903              mov.l   88h+var_78[sp], r3
  FFF766A5  710450            add     #88h+var_38, sp, r4
  FFF766A8  39A7FD            bsr.w   sub_FFF7644F  ; XREF OUT: 0xFFF7644F:sub_FFF7644F
  FFF766AB  6240              add     #4, sp
  FFF766AD  711600            add     #0, r1, r6
  FFF766B0  2805              bge.b   loc_FFF766B5  ; XREF OUT: 0xFFF766B5:loc_FFF766B5
  FFF766B2  380501            bra.w   loc_FFF767B7  ; XREF OUT: 0xFFF767B7:loc_FFF767B7
loc_FFF766B5:
  ; XREF IN: 0xFFF766B0(Code_Near_Jump)
  FFF766B5  59054D            movu.b  84h+var_37[sp], r5
  FFF766B8  FB222FF8F9FF      mov.l   #aNoName_0, r2; "NO NAME    "  ; XREF OUT: 0xFFF9F82F:aNoName_0
  FFF766BE  6105              cmp     #0, r5
  FFF766C0  14                beq.s   loc_FFF766C4  ; XREF OUT: 0xFFF766C4:loc_FFF766C4
  FFF766C1  71024D            add     #84h+var_37, sp, r2
loc_FFF766C4:
  ; XREF IN: 0xFFF766C0(Code_Near_Jump)
  FFF766C4  710115            add     #84h+var_6F, sp, r1
  FFF766C7  66B3              mov.l   #0Bh, r3
  FFF766C9  7F8F              smovf
  FFF766CB  710115            add     #84h+var_6F, sp, r1
  FFF766CE  66B2              mov.l   #0Bh, r2
  FFF766D0  395EFE            bsr.w   sub_FFF7652E  ; XREF OUT: 0xFFF7652E:sub_FFF7652E
  FFF766D3  711600            add     #0, r1, r6
  FFF766D6  2805              bge.b   loc_FFF766DB  ; XREF OUT: 0xFFF766DB:loc_FFF766DB
  FFF766D8  38DF00            bra.w   loc_FFF767B7  ; XREF OUT: 0xFFF767B7:loc_FFF767B7
loc_FFF766DB:
  ; XREF IN: 0xFFF766D6(Code_Near_Jump)
  FFF766DB  72018000          add     #84h+var_4, sp, r1
  FFF766DF  05D23E00          bsr.a   sub_FFF7A5B1  ; XREF OUT: 0xFFF7A5B1:sub_FFF7A5B1
  FFF766E3  ED0320            mov.l   84h+var_4[sp], r3
  FFF766E6  590F14            movu.b  84h+var_70[sp], r15
  FFF766E9  FD8835            shlr    #8, r3, r5
  FFF766EC  C7033C            mov.b   r3, 84h+var_48[sp]
  FFF766EF  C7053D            mov.b   r5, 84h+var_47[sp]
  FFF766F2  71F5FF            add     #-1, r15, r5
  FFF766F5  FD9034            shlr    #10h, r3, r4
  FFF766F8  6983              shlr    #18h, r3
  FFF766FA  FB22247EF8FF      mov.l   #unk_FFF87E24, r2  ; XREF OUT: 0xFFF87E24:unk_FFF87E24
  FFF76700  63C5              mul     #0Ch, r5
  FFF76702  C7043E            mov.b   r4, 84h+var_46[sp]
  FFF76705  C7033F            mov.b   r3, 84h+var_45[sp]
  FFF76708  4B52              add     r5, r2
  FFF7670A  B404              movu.b  84h+var_74[sp], r4
  FFF7670C  B901              movu.w  84h+var_7C[sp], r1
  FFF7670E  611F              cmp     #1, r15
  FFF76710  2139              bne.b   loc_FFF76749  ; XREF OUT: 0xFFF76749:loc_FFF76749
  FFF76712  A88D              mov.l   84h+var_78[sp], r5
  FFF76714  6195              cmp     #9, r5
  FFF76716  2133              bne.b   loc_FFF76749  ; XREF OUT: 0xFFF76749:loc_FFF76749
  FFF76718  A80D              mov.l   84h+var_80[sp], r5
  FFF7671A  7605400B          cmp     #0B40h, r5
  FFF7671E  11                beq.s   loc_FFF76727  ; XREF OUT: 0xFFF76727:loc_FFF76727
  FFF7671F  7605A005          cmp     #5A0h, r5
  FFF76723  2015              beq.b   loc_FFF76738  ; XREF OUT: 0xFFF76738:loc_FFF76738
  FFF76725  2E24              bra.b   loc_FFF76749  ; XREF OUT: 0xFFF76749:loc_FFF76749
loc_FFF76727:
  ; XREF IN: 0xFFF7671E(Code_Near_Jump)
  FFF76727  6104              cmp     #0, r4
  FFF76729  1E                bne.s   loc_FFF7672F  ; XREF OUT: 0xFFF7672F:loc_FFF7672F
  FFF7672A  7544F0            mov.l   #-10h, r4
  FFF7672D  8404              mov.b   r4, 84h+var_74[sp]
loc_FFF7672F:
  ; XREF IN: 0xFFF76729(Code_Near_Jump)
  FFF7672F  6101              cmp     #0, r1
  FFF76731  2118              bne.b   loc_FFF76749  ; XREF OUT: 0xFFF76749:loc_FFF76749
  FFF76733  3D0412            mov.w   #12h, 84h+var_7C[sp]
  FFF76736  2E10              bra.b   loc_FFF76746  ; XREF OUT: 0xFFF76746:loc_FFF76746
loc_FFF76738:
  ; XREF IN: 0xFFF76723(Code_Near_Jump)
  FFF76738  6104              cmp     #0, r4
  FFF7673A  1E                bne.s   loc_FFF76740  ; XREF OUT: 0xFFF76740:loc_FFF76740
  FFF7673B  7544F9            mov.l   #-7, r4
  FFF7673E  8404              mov.b   r4, 84h+var_74[sp]
loc_FFF76740:
  ; XREF IN: 0xFFF7673A(Code_Near_Jump)
  FFF76740  6101              cmp     #0, r1
  FFF76742  1F                bne.s   loc_FFF76749  ; XREF OUT: 0xFFF76749:loc_FFF76749
  FFF76743  3D0409            mov.w   #9, 84h+var_7C[sp]
loc_FFF76746:
  ; XREF IN: 0xFFF76736(Code_Near_Jump)
  FFF76746  3D0502            mov.w   #2, 84h+var_7A[sp]
loc_FFF76749:
  ; XREF IN: 0xFFF76710(Code_Near_Jump), 0xFFF76716(Code_Near_Jump), 0xFFF76725(Code_Near_Jump), 0xFFF76731(Code_Near_Jump), 0xFFF76742(Code_Near_Jump)
  FFF76749  B905              movu.w  84h+var_7C[sp], r5
  FFF7674B  6105              cmp     #0, r5
  FFF7674D  19                bne.s   loc_FFF76756  ; XREF OUT: 0xFFF76756:loc_FFF76756
  FFF7674E  D5200404          mov.w   8[r2], 84h+var_7C[sp]
  FFF76752  D5200505          mov.w   0Ah[r2], 84h+var_7A[sp]
loc_FFF76756:
  ; XREF IN: 0xFFF7674D(Code_Near_Jump)
  FFF76756  6104              cmp     #0, r4
  FFF76758  1C                bne.s   loc_FFF7675C  ; XREF OUT: 0xFFF7675C:loc_FFF7675C
  FFF76759  3C80F8            mov.b   #-8, 84h+var_74[sp]
loc_FFF7675C:
  ; XREF IN: 0xFFF76758(Code_Near_Jump)
  FFF7675C  6605              mov.l   #0, r5
  FFF7675E  FB42E42B0000      mov.l   #byte_2BE4, r4  ; XREF OUT: 0x00002BE4:byte_2BE4
  FFF76764  E345              mov.l   r5, [r4]
  FFF76766  FB42E82B0000      mov.l   #byte_2BE8, r4  ; XREF OUT: 0x00002BE8:byte_2BE8
  FFF7676C  E345              mov.l   r5, [r4]
  FFF7676E  FB42DC2B0000      mov.l   #byte_2BDC, r4  ; XREF OUT: 0x00002BDC:byte_2BDC
  FFF76774  FBF2E02B0000      mov.l   #byte_2BE0, r15  ; XREF OUT: 0x00002BE0:byte_2BE0
  FFF7677A  E345              mov.l   r5, [r4]
  FFF7677C  F8F601            mov.l   #1, [r15]
  FFF7677F  7EA0              push.l  sp
  FFF76781  710518            add     #88h+var_70, sp, r5
  FFF76784  7EA5              push.l  r5
  FFF76786  AD01              mov.l   8Ch+var_3C[sp], r1
  FFF76788  EF93              mov.l   r9, r3
  FFF7678A  EF82              mov.l   r8, r2
  FFF7678C  EF74              mov.l   r7, r4
  FFF7678E  393AFC            bsr.w   sub_FFF763C8  ; XREF OUT: 0xFFF763C8:sub_FFF763C8
  FFF76791  6280              add     #8, sp
  FFF76793  FBF2E02B0000      mov.l   #byte_2BE0, r15  ; XREF OUT: 0x00002BE0:byte_2BE0
  FFF76799  F8F600            mov.l   #0, [r15]
  FFF7679C  7EA0              push.l  sp
  FFF7679E  710518            add     #88h+var_70, sp, r5
  FFF767A1  7EA5              push.l  r5
  FFF767A3  AD01              mov.l   8Ch+var_3C[sp], r1
  FFF767A5  EF93              mov.l   r9, r3
  FFF767A7  EF82              mov.l   r8, r2
  FFF767A9  EF74              mov.l   r7, r4
  FFF767AB  391DFC            bsr.w   sub_FFF763C8  ; XREF OUT: 0xFFF763C8:sub_FFF763C8
  FFF767AE  6280              add     #8, sp
  FFF767B0  EF16              mov.l   r1, r6
  FFF767B2  0D                bra.s   loc_FFF767B7  ; XREF OUT: 0xFFF767B7:loc_FFF767B7
loc_FFF767B3:
  ; XREF IN: 0xFFF76628(Code_Near_Jump), 0xFFF7664F(Code_Near_Jump), 0xFFF76656(Code_Near_Jump), 0xFFF7665D(Code_Near_Jump)
  FFF767B3  FB6AEAB9          mov.l   #-4616h, r6
loc_FFF767B7:
  ; XREF IN: 0xFFF76611(Code_Near_Jump), 0xFFF7667D(Code_Near_Jump), 0xFFF766B2(Code_Near_Jump), 0xFFF766D8(Code_Near_Jump), 0xFFF767B2(Code_Near_Jump)
  FFF767B7  EDB501            mov.l   4[r11], r5
  FFF767BA  AC81              mov.l   84h+var_3C[sp], r1
  FFF767BC  EF82              mov.l   r8, r2
  FFF767BE  7F15              jsr     r5
  FFF767C0  6109              cmp     #0, r9
  FFF767C2  17                beq.s   loc_FFF767C9  ; XREF OUT: 0xFFF767C9:loc_FFF767C9
  FFF767C3  EF91              mov.l   r9, r1
  FFF767C5  05D24000          bsr.a   sub_FFF7A897  ; XREF OUT: 0xFFF7A897:sub_FFF7A897
loc_FFF767C9:
  ; XREF IN: 0xFFF765B2(Code_Near_Jump), 0xFFF765D2(Code_Near_Jump), 0xFFF765F2(Code_Near_Jump), 0xFFF767C2(Code_Near_Jump)
  FFF767C9  610A              cmp     #0, r10
  FFF767CB  12                beq.s   loc_FFF767D5  ; XREF OUT: 0xFFF767D5:loc_FFF767D5
  FFF767CC  EFA1              mov.l   r10, r1
  FFF767CE  EF02              mov.l   sp, r2
  FFF767D0  754314            mov.l   #14h, r3
  FFF767D3  7F8F              smovf
loc_FFF767D5:
  ; XREF IN: 0xFFF767CB(Code_Near_Jump)
  FFF767D5  610C              cmp     #0, r12
  FFF767D7  200C              beq.b   loc_FFF767E3  ; XREF OUT: 0xFFF767E3:loc_FFF767E3
  FFF767D9  EFC1              mov.l   r12, r1
  FFF767DB  710214            add     #84h+var_70, sp, r2
  FFF767DE  754334            mov.l   #34h, r3 ; '4'
  FFF767E1  7F8F              smovf
loc_FFF767E3:
  ; XREF IN: 0xFFF767D7(Code_Near_Jump)
  FFF767E3  6106              cmp     #0, r6
  FFF767E5  1B                bne.s   loc_FFF767E8  ; XREF OUT: 0xFFF767E8:loc_FFF767E8
  FFF767E6  B506              movu.b  84h+var_70[sp], r6
loc_FFF767E8:
  ; XREF IN: 0xFFF767E5(Code_Near_Jump)
  FFF767E8  EF61              mov.l   r6, r1
  FFF767EA  3F6C28            rtsd    #0A0h, r6-r12
