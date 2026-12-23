; ============================================================================
; Function: sub_FFF4C433
; Address:  0xFFF4C433 - 0xFFF4C53A (size=263 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3851E (sub_FFF3851C) [Code_Near_Jump]
;   <- 0xFFF38534 (sub_FFF38522) [Code_Near_Call]
; Callees (11):
;   -> 0xFFF4FA11 (sub_FFF4FA11) [Code_Near_Call]
;   -> 0xFFF4FA47 (sub_FFF4FA47) [Code_Near_Call]
;   -> 0xFFF4F9DB (sub_FFF4F9DB) [Code_Near_Call]
;   -> 0xFFF522D2 (sub_FFF522D2) [Code_Near_Call]
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Call]
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF57B6D (sub_FFF57B6D) [Code_Near_Call]
;   -> 0xFFF57AB7 (sub_FFF57AB7) [Code_Near_Call]
;   -> 0xFFF51217 (sub_FFF51217) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Call]
; ============================================================================

sub_FFF4C433:
  ; XREF IN: 0xFFF3851E(Code_Near_Jump), 0xFFF38534(Code_Near_Call)
  FFF4C433  6E67              pushm   r6-r7
  FFF4C435  7100D4            add     #-2Ch, sp, sp
  FFF4C438  FB32FA390000      mov.l   #byte_39FA, r3  ; XREF OUT: 0x000039FA:byte_39FA
  FFF4C43E  593597            movu.b  97h[r3], r5
  FFF4C441  5B16              movu.b  r1, r6
  FFF4C443  6617              mov.l   #1, r7
  FFF4C445  6115              cmp     #1, r5
  FFF4C447  16                beq.s   loc_FFF4C44D  ; XREF OUT: 0xFFF4C44D:loc_FFF4C44D
  FFF4C448  6125              cmp     #2, r5
  FFF4C44A  10                beq.s   loc_FFF4C452  ; XREF OUT: 0xFFF4C452:loc_FFF4C452
  FFF4C44B  2E0C              bra.b   loc_FFF4C457  ; XREF OUT: 0xFFF4C457:loc_FFF4C457
loc_FFF4C44D:
  ; XREF IN: 0xFFF4C447(Code_Near_Jump)
  FFF4C44D  05C43500          bsr.a   sub_FFF4FA11  ; XREF OUT: 0xFFF4FA11:sub_FFF4FA11
  FFF4C451  0A                bra.s   loc_FFF4C45B  ; XREF OUT: 0xFFF4C45B:loc_FFF4C45B
loc_FFF4C452:
  ; XREF IN: 0xFFF4C44A(Code_Near_Jump)
  FFF4C452  05F53500          bsr.a   sub_FFF4FA47  ; XREF OUT: 0xFFF4FA47:sub_FFF4FA47
  FFF4C456  0D                bra.s   loc_FFF4C45B  ; XREF OUT: 0xFFF4C45B:loc_FFF4C45B
loc_FFF4C457:
  ; XREF IN: 0xFFF4C44B(Code_Near_Jump)
  FFF4C457  05843500          bsr.a   sub_FFF4F9DB  ; XREF OUT: 0xFFF4F9DB:sub_FFF4F9DB
loc_FFF4C45B:
  ; XREF IN: 0xFFF4C451(Code_Near_Jump), 0xFFF4C456(Code_Near_Jump)
  FFF4C45B  E301              mov.l   r1, 2Ch+var_2C[sp]
  FFF4C45D  05755E00          bsr.a   sub_FFF522D2  ; XREF OUT: 0xFFF522D2:sub_FFF522D2
  FFF4C461  6101              cmp     #0, r1
  FFF4C463  210E              bne.b   loc_FFF4C471  ; XREF OUT: 0xFFF4C471:loc_FFF4C471
  FFF4C465  6106              cmp     #0, r6
  FFF4C467  201E              beq.b   loc_FFF4C485  ; XREF OUT: 0xFFF4C485:loc_FFF4C485
  FFF4C469  6603              mov.l   #0, r3
  FFF4C46B  6612              mov.l   #1, r2
  FFF4C46D  6631              mov.l   #3, r1
  FFF4C46F  2E12              bra.b   loc_FFF4C481  ; XREF OUT: 0xFFF4C481:loc_FFF4C481
loc_FFF4C471:
  ; XREF IN: 0xFFF4C463(Code_Near_Jump)
  FFF4C471  5805              movu.b  2Ch+var_2C[sp], r5
  FFF4C473  6125              cmp     #2, r5
  FFF4C475  2115              bne.b   loc_FFF4C48A  ; XREF OUT: 0xFFF4C48A:loc_FFF4C48A
  FFF4C477  6106              cmp     #0, r6
  FFF4C479  200C              beq.b   loc_FFF4C485  ; XREF OUT: 0xFFF4C485:loc_FFF4C485
  FFF4C47B  6603              mov.l   #0, r3
  FFF4C47D  6612              mov.l   #1, r2
  FFF4C47F  6621              mov.l   #2, r1
loc_FFF4C481:
  ; XREF IN: 0xFFF4C46F(Code_Near_Jump)
  FFF4C481  052D4BFC          bsr.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
loc_FFF4C485:
  ; XREF IN: 0xFFF4C467(Code_Near_Jump), 0xFFF4C479(Code_Near_Jump)
  FFF4C485  6627              mov.l   #2, r7
  FFF4C487  38AE00            bra.w   loc_FFF4C535  ; XREF OUT: 0xFFF4C535:loc_FFF4C535
loc_FFF4C48A:
  ; XREF IN: 0xFFF4C475(Code_Near_Jump)
  FFF4C48A  6106              cmp     #0, r6
  FFF4C48C  3AA900            beq.w   loc_FFF4C535  ; XREF OUT: 0xFFF4C535:loc_FFF4C535
  FFF4C48F  05A524FF          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF4C493  057F25FF          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF4C497  FB22D0D50000      mov.l   #byte_D5D0, r2  ; XREF OUT: 0x0000D5D0:byte_D5D0
  FFF4C49D  710104            add     #2Ch+var_28, sp, r1
  FFF4C4A0  05CDB600          bsr.a   sub_FFF57B6D  ; XREF OUT: 0xFFF57B6D:sub_FFF57B6D
  FFF4C4A4  FB22D7D50000      mov.l   #byte_D5D7, r2  ; XREF OUT: 0x0000D5D7:byte_D5D7
  FFF4C4AA  71010C            add     #2Ch+var_20, sp, r1
  FFF4C4AD  05C0B600          bsr.a   sub_FFF57B6D  ; XREF OUT: 0xFFF57B6D:sub_FFF57B6D
  FFF4C4B1  FB22DED50000      mov.l   #byte_D5DE, r2  ; XREF OUT: 0x0000D5DE:byte_D5DE
  FFF4C4B7  710114            add     #2Ch+var_18, sp, r1
  FFF4C4BA  05B3B600          bsr.a   sub_FFF57B6D  ; XREF OUT: 0xFFF57B6D:sub_FFF57B6D
  FFF4C4BE  FB32FA390000      mov.l   #byte_39FA, r3  ; XREF OUT: 0x000039FA:byte_39FA
  FFF4C4C4  593597            movu.b  97h[r3], r5
  FFF4C4C7  6115              cmp     #1, r5
  FFF4C4C9  17                beq.s   loc_FFF4C4D0  ; XREF OUT: 0xFFF4C4D0:loc_FFF4C4D0
  FFF4C4CA  6125              cmp     #2, r5
  FFF4C4CC  2029              beq.b   loc_FFF4C4F5  ; XREF OUT: 0xFFF4C4F5:loc_FFF4C4F5
  FFF4C4CE  2E3D              bra.b   loc_FFF4C50B  ; XREF OUT: 0xFFF4C50B:loc_FFF4C50B
loc_FFF4C4D0:
  ; XREF IN: 0xFFF4C4C9(Code_Near_Jump)
  FFF4C4D0  71011C            add     #2Ch+var_10, sp, r1
  FFF4C4D3  71020C            add     #2Ch+var_20, sp, r2
  FFF4C4D6  6683              mov.l   #8, r3
  FFF4C4D8  7F8F              smovf
  FFF4C4DA  710124            add     #2Ch+var_8, sp, r1
  FFF4C4DD  B68D              movu.b  2Ch+var_11[sp], r5
  FFF4C4DF  755547            cmp     #47h, r5 ; 'G'
  FFF4C4E2  1A                bne.s   loc_FFF4C4EC  ; XREF OUT: 0xFFF4C4EC:loc_FFF4C4EC
  FFF4C4E3  710214            add     #2Ch+var_18, sp, r2
  FFF4C4E6  6683              mov.l   #8, r3
  FFF4C4E8  7F8F              smovf
  FFF4C4EA  2E39              bra.b   loc_FFF4C523  ; XREF OUT: 0xFFF4C523:loc_FFF4C523
loc_FFF4C4EC:
  ; XREF IN: 0xFFF4C4E2(Code_Near_Jump)
  FFF4C4EC  71021C            add     #2Ch+var_10, sp, r2
  FFF4C4EF  6683              mov.l   #8, r3
  FFF4C4F1  7F8F              smovf
  FFF4C4F3  2E2C              bra.b   loc_FFF4C51F  ; XREF OUT: 0xFFF4C51F:loc_FFF4C51F
loc_FFF4C4F5:
  ; XREF IN: 0xFFF4C4CC(Code_Near_Jump)
  FFF4C4F5  71011C            add     #2Ch+var_10, sp, r1
  FFF4C4F8  710214            add     #2Ch+var_18, sp, r2
  FFF4C4FB  6683              mov.l   #8, r3
  FFF4C4FD  7F8F              smovf
  FFF4C4FF  710124            add     #2Ch+var_8, sp, r1
  FFF4C502  71021C            add     #2Ch+var_10, sp, r2
  FFF4C505  6683              mov.l   #8, r3
  FFF4C507  7F8F              smovf
  FFF4C509  2E16              bra.b   loc_FFF4C51F  ; XREF OUT: 0xFFF4C51F:loc_FFF4C51F
loc_FFF4C50B:
  ; XREF IN: 0xFFF4C4CE(Code_Near_Jump)
  FFF4C50B  710204            add     #2Ch+var_28, sp, r2
  FFF4C50E  71011C            add     #2Ch+var_10, sp, r1
  FFF4C511  05A6B500          bsr.a   sub_FFF57AB7  ; XREF OUT: 0xFFF57AB7:sub_FFF57AB7
  FFF4C515  710124            add     #2Ch+var_8, sp, r1
  FFF4C518  71021C            add     #2Ch+var_10, sp, r2
  FFF4C51B  6683              mov.l   #8, r3
  FFF4C51D  7F8F              smovf
loc_FFF4C51F:
  ; XREF IN: 0xFFF4C4F3(Code_Near_Jump), 0xFFF4C509(Code_Near_Jump)
  FFF4C51F  F9042B47          mov.b   #47h, 2Ch+var_1[sp] ; 'G'
loc_FFF4C523:
  ; XREF IN: 0xFFF4C4EA(Code_Near_Jump)
  FFF4C523  710224            add     #2Ch+var_8, sp, r2
  FFF4C526  71011C            add     #2Ch+var_10, sp, r1
  FFF4C529  6684              mov.l   #8, r4
  FFF4C52B  6603              mov.l   #0, r3
  FFF4C52D  05EA4C00          bsr.a   sub_FFF51217  ; XREF OUT: 0xFFF51217:sub_FFF51217
  FFF4C531  05ADAEFE          bsr.a   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
loc_FFF4C535:
  ; XREF IN: 0xFFF4C487(Code_Near_Jump), 0xFFF4C48C(Code_Near_Jump)
  FFF4C535  EF71              mov.l   r7, r1
  FFF4C537  3F670D            rtsd    #34h, r6-r7
