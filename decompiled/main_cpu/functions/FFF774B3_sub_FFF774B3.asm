; ============================================================================
; Function: sub_FFF774B3
; Address:  0xFFF774B3 - 0xFFF77628 (size=373 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF7762A (sub_FFF77628) [Code_Near_Jump]
;   <- 0xFFF7762D (sub_FFF7762D) [Code_Near_Jump]
; Callees (4):
;   -> 0xFFF7A5CA (sub_FFF7A5CA) [Code_Near_Call]
;   -> 0xFFF773E7 (sub_FFF773E7) [Code_Near_Call]
;   -> 0xFFF7741B (sub_FFF7741B) [Code_Near_Call]
;   -> 0xFFF77CAA (sub_FFF77CAA) [Code_Near_Call]
; Strings referenced (4):
;   0xFFF9F8B2: 'GRP_FS: negative file ref dev:0x%x fid:0x%x st:0x%x ref:%d\n'
;   0xFFF9F921: 'GRP_FS: file not blocked dev:0x%x fid:0x%x st:0x%x\n'
;   0xFFF9F8EE: 'GRP_FS: file still busy dev:0x%x fid:0x%x st:0x%x\n'
;   0xFFF9F955: 'GRP_FS: negative FS open dev:0x%x open:%d\n'
; ============================================================================

sub_FFF774B3:
  ; XREF IN: 0xFFF7762A(Code_Near_Jump), 0xFFF7762D(Code_Near_Jump)
  FFF774B3  6E6B              pushm   r6-r11
  FFF774B5  FB52EC2B0000      mov.l   #byte_2BEC, r5  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF774BB  EC59              mov.l   [r5], r9
  FFF774BD  A895              mov.l   8[r1], r5
  FFF774BF  EF2A              mov.l   r2, r10
  FFF774C1  6015              sub     #1, r5
  FFF774C3  6422              and     #2, r2
  FFF774C5  EF3B              mov.l   r3, r11
  FFF774C7  EF16              mov.l   r1, r6
  FFF774C9  A095              mov.l   r5, 8[r1]
  FFF774CB  EF27              mov.l   r2, r7
  FFF774CD  6105              cmp     #0, r5
  FFF774CF  2B05              ble.b   loc_FFF774D4  ; XREF OUT: 0xFFF774D4:loc_FFF774D4
  FFF774D1  384901            bra.w   loc_FFF7761A  ; XREF OUT: 0xFFF7761A:loc_FFF7761A
loc_FFF774D4:
  ; XREF IN: 0xFFF774CF(Code_Near_Jump)
  FFF774D4  ED680D            mov.l   34h[r6], r8
  FFF774D7  6105              cmp     #0, r5
  FFF774D9  281D              bge.b   loc_FFF774F6  ; XREF OUT: 0xFFF774F6:loc_FFF774F6
  FFF774DB  7EA5              push.l  r5
  FFF774DD  B86D              movu.w  2[r6], r5
  FFF774DF  7EA5              push.l  r5
  FFF774E1  F56A04            push.l  10h[r6]
  FFF774E4  F56A03            push.l  0Ch[r6]
  FFF774E7  FB52B2F8F9FF      mov.l   #aGrpFsNegativeF, r5; "GRP_FS: negative file ref dev:0x%x fid:"...  ; XREF OUT: 0xFFF9F8B2:aGrpFsNegativeF
  FFF774ED  7EA5              push.l  r5
  FFF774EF  05DB3000          bsr.a   sub_FFF7A5CA  ; XREF OUT: 0xFFF7A5CA:sub_FFF7A5CA
  FFF774F3  710014            add     #14h, sp, sp
loc_FFF774F6:
  ; XREF IN: 0xFFF774D9(Code_Near_Jump)
  FFF774F6  3E6200            mov.l   #0, 8[r6]
  FFF774F9  B86D              movu.w  2[r6], r5
  FFF774FB  EF54              mov.l   r5, r4
  FFF774FD  6414              and     #1, r4
  FFF774FF  6107              cmp     #0, r7
  FFF77501  201F              beq.b   loc_FFF77520  ; XREF OUT: 0xFFF77520:loc_FFF77520
  FFF77503  6104              cmp     #0, r4
  FFF77505  213B              bne.b   loc_FFF77540  ; XREF OUT: 0xFFF77540:loc_FFF77540
  FFF77507  7EA5              push.l  r5
  FFF77509  F56A04            push.l  10h[r6]
  FFF7750C  F56A03            push.l  0Ch[r6]
  FFF7750F  FB5221F9F9FF      mov.l   #aGrpFsFileNotBl, r5; "GRP_FS: file not blocked dev:0x%x fid:0"...  ; XREF OUT: 0xFFF9F921:aGrpFsFileNotBl
  FFF77515  7EA5              push.l  r5
  FFF77517  05B33000          bsr.a   sub_FFF7A5CA  ; XREF OUT: 0xFFF7A5CA:sub_FFF7A5CA
  FFF7751B  710010            add     #10h, sp, sp
  FFF7751E  2E22              bra.b   loc_FFF77540  ; XREF OUT: 0xFFF77540:loc_FFF77540
loc_FFF77520:
  ; XREF IN: 0xFFF77501(Code_Near_Jump)
  FFF77520  6104              cmp     #0, r4
  FFF77522  2019              beq.b   loc_FFF7753B  ; XREF OUT: 0xFFF7753B:loc_FFF7753B
  FFF77524  7EA5              push.l  r5
  FFF77526  F56A04            push.l  10h[r6]
  FFF77529  F56A03            push.l  0Ch[r6]
  FFF7752C  FB52EEF8F9FF      mov.l   #aGrpFsFileStill, r5; "GRP_FS: file still busy dev:0x%x fid:0x"...  ; XREF OUT: 0xFFF9F8EE:aGrpFsFileStill
  FFF77532  7EA5              push.l  r5
  FFF77534  05963000          bsr.a   sub_FFF7A5CA  ; XREF OUT: 0xFFF7A5CA:sub_FFF7A5CA
  FFF77538  710010            add     #10h, sp, sp
loc_FFF7753B:
  ; XREF IN: 0xFFF77522(Code_Near_Jump)
  FFF7753B  EF61              mov.l   r6, r1
  FFF7753D  39AAFE            bsr.w   sub_FFF773E7  ; XREF OUT: 0xFFF773E7:sub_FFF773E7
loc_FFF77540:
  ; XREF IN: 0xFFF77505(Code_Near_Jump), 0xFFF7751E(Code_Near_Jump)
  FFF77540  ED8504            mov.l   10h[r8], r5
  FFF77543  A954              mov.l   10h[r5], r4
  FFF77545  7C0A              btst    #0, r10
  FFF77547  210C              bne.b   loc_FFF77553  ; XREF OUT: 0xFFF77553:loc_FFF77553
  FFF77549  6612              mov.l   #1, r2
  FFF7754B  EF61              mov.l   r6, r1
  FFF7754D  EFB3              mov.l   r11, r3
  FFF7754F  7F14              jsr     r4
  FFF77551  2E65              bra.b   loc_FFF775B6  ; XREF OUT: 0xFFF775B6:loc_FFF775B6
loc_FFF77553:
  ; XREF IN: 0xFFF77547(Code_Near_Jump)
  FFF77553  6602              mov.l   #0, r2
  FFF77555  EF61              mov.l   r6, r1
  FFF77557  EFB3              mov.l   r11, r3
  FFF77559  7F14              jsr     r4
  FFF7755B  F96603FF          mov.l   #-1, 0Ch[r6]
  FFF7755F  ACED              mov.l   4Ch[r6], r5
  FFF77561  6105              cmp     #0, r5
  FFF77563  2021              beq.b   loc_FFF77584  ; XREF OUT: 0xFFF77584:loc_FFF77584
  FFF77565  AC6C              mov.l   44h[r6], r4
  FFF77567  ACE5              mov.l   48h[r6], r5
  FFF77569  6104              cmp     #0, r4
  FFF7756B  17                beq.s   loc_FFF77572  ; XREF OUT: 0xFFF77572:loc_FFF77572
  FFF7756C  A4C5              mov.l   r5, 48h[r4]
  FFF7756E  AC6C              mov.l   44h[r6], r4
  FFF77570  ACE5              mov.l   48h[r6], r5
loc_FFF77572:
  ; XREF IN: 0xFFF7756B(Code_Near_Jump)
  FFF77572  6105              cmp     #0, r5
  FFF77574  1E                bne.s   loc_FFF7757A  ; XREF OUT: 0xFFF7757A:loc_FFF7757A
  FFF77575  ACED              mov.l   4Ch[r6], r5
  FFF77577  E354              mov.l   r4, [r5]
  FFF77579  0B                bra.s   loc_FFF7757C  ; XREF OUT: 0xFFF7757C:loc_FFF7757C
loc_FFF7757A:
  ; XREF IN: 0xFFF77574(Code_Near_Jump)
  FFF7757A  A45C              mov.l   r4, 44h[r5]
loc_FFF7757C:
  ; XREF IN: 0xFFF77579(Code_Near_Jump)
  FFF7757C  6605              mov.l   #0, r5
  FFF7757E  A46D              mov.l   r5, 44h[r6]
  FFF77580  A4E5              mov.l   r5, 48h[r6]
  FFF77582  A4ED              mov.l   r5, 4Ch[r6]
loc_FFF77584:
  ; XREF IN: 0xFFF77563(Code_Near_Jump)
  FFF77584  ABED              mov.l   3Ch[r6], r5
  FFF77586  AC64              mov.l   40h[r6], r4
  FFF77588  6105              cmp     #0, r5
  FFF7758A  1D                bne.s   loc_FFF7758F  ; XREF OUT: 0xFFF7758F:loc_FFF7758F
  FFF7758B  E79406            mov.l   r4, 18h[r9]
  FFF7758E  0B                bra.s   loc_FFF77591  ; XREF OUT: 0xFFF77591:loc_FFF77591
loc_FFF7758F:
  ; XREF IN: 0xFFF7758A(Code_Near_Jump)
  FFF7758F  A454              mov.l   r4, 40h[r5]
loc_FFF77591:
  ; XREF IN: 0xFFF7758E(Code_Near_Jump)
  FFF77591  AC65              mov.l   40h[r6], r5
  FFF77593  ABEC              mov.l   3Ch[r6], r4
  FFF77595  6105              cmp     #0, r5
  FFF77597  1D                bne.s   loc_FFF7759C  ; XREF OUT: 0xFFF7759C:loc_FFF7759C
  FFF77598  E79405            mov.l   r4, 14h[r9]
  FFF7759B  0B                bra.s   loc_FFF7759E  ; XREF OUT: 0xFFF7759E:loc_FFF7759E
loc_FFF7759C:
  ; XREF IN: 0xFFF77597(Code_Near_Jump)
  FFF7759C  A3DC              mov.l   r4, 3Ch[r5]
loc_FFF7759E:
  ; XREF IN: 0xFFF7759B(Code_Near_Jump)
  FFF7759E  6605              mov.l   #0, r5
  FFF775A0  A465              mov.l   r5, 40h[r6]
  FFF775A2  A3ED              mov.l   r5, 3Ch[r6]
  FFF775A4  E5960610          mov.l   18h[r9], 40h[r6]
  FFF775A8  E79606            mov.l   r6, 18h[r9]
  FFF775AB  AC65              mov.l   40h[r6], r5
  FFF775AD  6105              cmp     #0, r5
  FFF775AF  1D                bne.s   loc_FFF775B4  ; XREF OUT: 0xFFF775B4:loc_FFF775B4
  FFF775B0  E79605            mov.l   r6, 14h[r9]
  FFF775B3  0B                bra.s   loc_FFF775B6  ; XREF OUT: 0xFFF775B6:loc_FFF775B6
loc_FFF775B4:
  ; XREF IN: 0xFFF775AF(Code_Near_Jump)
  FFF775B4  A3DE              mov.l   r6, 3Ch[r5]
loc_FFF775B6:
  ; XREF IN: 0xFFF77551(Code_Near_Jump), 0xFFF775B3(Code_Near_Jump)
  FFF775B6  EF61              mov.l   r6, r1
  FFF775B8  3963FE            bsr.w   sub_FFF7741B  ; XREF OUT: 0xFFF7741B:sub_FFF7741B
  FFF775BB  5D8502            movu.w  4[r8], r5
  FFF775BE  7C55              btst    #5, r5
  FFF775C0  2016              beq.b   loc_FFF775D6  ; XREF OUT: 0xFFF775D6:loc_FFF775D6
  FFF775C2  EC82              mov.l   [r8], r2
  FFF775C4  719124            add     #24h, r9, r1 ; '$'
  FFF775C7  6603              mov.l   #0, r3
  FFF775C9  39E106            bsr.w   sub_FFF77CAA  ; XREF OUT: 0xFFF77CAA:sub_FFF77CAA
  FFF775CC  EC82              mov.l   [r8], r2
  FFF775CE  71911C            add     #1Ch, r9, r1
  FFF775D1  6603              mov.l   #0, r3
  FFF775D3  39D706            bsr.w   sub_FFF77CAA  ; XREF OUT: 0xFFF77CAA:sub_FFF77CAA
loc_FFF775D6:
  ; XREF IN: 0xFFF775C0(Code_Near_Jump)
  FFF775D6  ED8503            mov.l   0Ch[r8], r5
  FFF775D9  6015              sub     #1, r5
  FFF775DB  E78503            mov.l   r5, 0Ch[r8]
  FFF775DE  6105              cmp     #0, r5
  FFF775E0  2A45              bgt.b   loc_FFF77625  ; XREF OUT: 0xFFF77625:loc_FFF77625
  FFF775E2  6105              cmp     #0, r5
  FFF775E4  2814              bge.b   loc_FFF775F8  ; XREF OUT: 0xFFF775F8:loc_FFF775F8
  FFF775E6  7EA5              push.l  r5
  FFF775E8  F48A              push.l  [r8]
  FFF775EA  FB5255F9F9FF      mov.l   #aGrpFsNegativeF_0, r5; "GRP_FS: negative FS open dev:0x%x open:"...  ; XREF OUT: 0xFFF9F955:aGrpFsNegativeF_0
  FFF775F0  7EA5              push.l  r5
  FFF775F2  05D82F00          bsr.a   sub_FFF7A5CA  ; XREF OUT: 0xFFF7A5CA:sub_FFF7A5CA
  FFF775F6  62C0              add     #0Ch, sp
loc_FFF775F8:
  ; XREF IN: 0xFFF775E4(Code_Near_Jump)
  FFF775F8  F9860300          mov.l   #0, 0Ch[r8]
  FFF775FC  5D8502            movu.w  4[r8], r5
  FFF775FF  7C65              btst    #6, r5
  FFF77601  2024              beq.b   loc_FFF77625  ; XREF OUT: 0xFFF77625:loc_FFF77625
  FFF77603  EC82              mov.l   [r8], r2
  FFF77605  719124            add     #24h, r9, r1 ; '$'
  FFF77608  6603              mov.l   #0, r3
  FFF7760A  39A006            bsr.w   sub_FFF77CAA  ; XREF OUT: 0xFFF77CAA:sub_FFF77CAA
  FFF7760D  EC82              mov.l   [r8], r2
  FFF7760F  71911C            add     #1Ch, r9, r1
  FFF77612  6603              mov.l   #0, r3
  FFF77614  399606            bsr.w   sub_FFF77CAA  ; XREF OUT: 0xFFF77CAA:sub_FFF77CAA
  FFF77617  3F6B06            rtsd    #18h, r6-r11
loc_FFF7761A:
  ; XREF IN: 0xFFF774D1(Code_Near_Jump)
  FFF7761A  6107              cmp     #0, r7
  FFF7761C  11                beq.s   loc_FFF77625  ; XREF OUT: 0xFFF77625:loc_FFF77625
  FFF7761D  EF61              mov.l   r6, r1
  FFF7761F  39FCFD            bsr.w   sub_FFF7741B  ; XREF OUT: 0xFFF7741B:sub_FFF7741B
  FFF77622  3F6B06            rtsd    #18h, r6-r11
loc_FFF77625:
  ; XREF IN: 0xFFF775E0(Code_Near_Jump), 0xFFF77601(Code_Near_Jump), 0xFFF7761C(Code_Near_Jump)
  FFF77625  3F6B06            rtsd    #18h, r6-r11
