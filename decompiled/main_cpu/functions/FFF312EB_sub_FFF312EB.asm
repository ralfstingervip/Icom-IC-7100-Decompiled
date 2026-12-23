; ============================================================================
; Function: sub_FFF312EB
; Address:  0xFFF312EB - 0xFFF315A4 (size=697 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF30927 (sub_FFF308DF) [Code_Near_Call]
; Callees (18):
;   -> 0xFFF54DC9 (sub_FFF54DC9) [Code_Near_Call]
;   -> 0xFFF48A01 (sub_FFF48A01) [Code_Near_Call]
;   -> 0xFFF30F6A (sub_FFF30F6A) [Code_Near_Call]
;   -> 0xFFF4A428 (sub_FFF4A428) [Code_Near_Call]
;   -> 0xFFF4A49F (sub_FFF4A49F) [Code_Near_Call]
;   -> 0xFFF54DAC (sub_FFF54DAC) [Code_Near_Call]
;   -> 0xFFF5BCB1 (sub_FFF5BCB1) [Code_Near_Call]
;   -> 0xFFF54DBB (sub_FFF54DBB) [Code_Near_Call]
;   -> 0xFFF30F76 (sub_FFF30F76) [Code_Near_Call]
;   -> 0xFFF30F81 (sub_FFF30F81) [Code_Near_Call]
;   -> 0xFFF2F9C5 (sub_FFF2F9C5) [Code_Near_Call]
;   -> 0xFFF2FA3C (sub_FFF2FA3C) [Code_Near_Call]
;   -> 0xFFF2FAB3 (sub_FFF2FAB3) [Code_Near_Call]
;   -> 0xFFF2FB0D (sub_FFF2FB0D) [Code_Near_Call]
;   -> 0xFFF2BE21 (sub_FFF2BE21) [Code_Near_Call]
;   -> 0xFFF1B387 (sub_FFF1B387) [Code_Near_Call]
;   -> 0xFFF310B5 (sub_FFF310B5) [Code_Near_Call]
;   -> 0xFFF2BE7B (sub_FFF2BE7B) [Code_Near_Call]
; ============================================================================

sub_FFF312EB:
  ; XREF IN: 0xFFF30927(Code_Near_Call)
  FFF312EB  6E6D              pushm   r6-r13
  FFF312ED  71009C            add     #-64h, sp, sp
  FFF312F0  05D93A02          bsr.a   sub_FFF54DC9  ; XREF OUT: 0xFFF54DC9:sub_FFF54DC9
  FFF312F4  EF1C              mov.l   r1, r12
  FFF312F6  050B7701          bsr.a   sub_FFF48A01  ; XREF OUT: 0xFFF48A01:sub_FFF48A01
  FFF312FA  FBD289D10000      mov.l   #byte_D189, r13  ; XREF OUT: 0x0000D189:byte_D189
  FFF31300  58D5              movu.b  [r13], r5
  FFF31302  FB8217B20000      mov.l   #byte_B217, r8  ; XREF OUT: 0x0000B217:byte_B217
  FFF31308  EF1A              mov.l   r1, r10
  FFF3130A  6115              cmp     #1, r5
  FFF3130C  10                beq.s   loc_FFF31314  ; XREF OUT: 0xFFF31314:loc_FFF31314
  FFF3130D  660A              mov.l   #0, r10
  FFF3130F  6135              cmp     #3, r5
  FFF31311  1B                bne.s   loc_FFF31314  ; XREF OUT: 0xFFF31314:loc_FFF31314
  FFF31312  661A              mov.l   #1, r10
loc_FFF31314:
  ; XREF IN: 0xFFF3130C(Code_Near_Jump), 0xFFF31311(Code_Near_Jump)
  FFF31314  EF01              mov.l   sp, r1
  FFF31316  6693              mov.l   #9, r3
  FFF31318  754220            mov.l   #20h, r2 ; ' '
  FFF3131B  7F88              sstr.b
  FFF3131D  71010C            add     #64h+var_58, sp, r1
  FFF31320  394AFC            bsr.w   sub_FFF30F6A  ; XREF OUT: 0xFFF30F6A:sub_FFF30F6A
  FFF31323  610A              cmp     #0, r10
  FFF31325  3A8F00            beq.w   loc_FFF313B4  ; XREF OUT: 0xFFF313B4:loc_FFF313B4
  FFF31328  58D5              movu.b  [r13], r5
  FFF3132A  6115              cmp     #1, r5
  FFF3132C  2134              bne.b   loc_FFF31360  ; XREF OUT: 0xFFF31360:loc_FFF31360
  FFF3132E  FB22AA0B0000      mov.l   #byte_BAA, r2  ; XREF OUT: 0x00000BAA:byte_BAA
  FFF31334  71011C            add     #64h+var_48, sp, r1
  FFF31337  05F19001          bsr.a   sub_FFF4A428  ; XREF OUT: 0xFFF4A428:sub_FFF4A428
  FFF3133B  FB22B30B0000      mov.l   #byte_BB3, r2  ; XREF OUT: 0x00000BB3:byte_BB3
  FFF31341  710120            add     #64h+var_44, sp, r1
  FFF31344  055B9101          bsr.a   sub_FFF4A49F  ; XREF OUT: 0xFFF4A49F:sub_FFF4A49F
  FFF31348  EF01              mov.l   sp, r1
  FFF3134A  FB22A10B0000      mov.l   #byte_BA1, r2  ; XREF OUT: 0x00000BA1:byte_BA1
  FFF31350  6693              mov.l   #9, r3
  FFF31352  7F8F              smovf
  FFF31354  6601              mov.l   #0, r1
  FFF31356  05563A02          bsr.a   sub_FFF54DAC  ; XREF OUT: 0xFFF54DAC:sub_FFF54DAC
  FFF3135A  EF19              mov.l   r1, r9
  FFF3135C  6601              mov.l   #0, r1
  FFF3135E  2E2A              bra.b   loc_FFF31388  ; XREF OUT: 0xFFF31388:loc_FFF31388
loc_FFF31360:
  ; XREF IN: 0xFFF3132C(Code_Near_Jump)
  FFF31360  710224            add     #64h+var_40, sp, r2
  FFF31363  710130            add     #64h+var_34, sp, r1
  FFF31366  054BA902          bsr.a   sub_FFF5BCB1  ; XREF OUT: 0xFFF5BCB1:sub_FFF5BCB1
  FFF3136A  710230            add     #64h+var_34, sp, r2
  FFF3136D  71011C            add     #64h+var_48, sp, r1
  FFF31370  05B89001          bsr.a   sub_FFF4A428  ; XREF OUT: 0xFFF4A428:sub_FFF4A428
  FFF31374  710224            add     #64h+var_40, sp, r2
  FFF31377  710120            add     #64h+var_44, sp, r1
  FFF3137A  05259101          bsr.a   sub_FFF4A49F  ; XREF OUT: 0xFFF4A49F:sub_FFF4A49F
  FFF3137E  6611              mov.l   #1, r1
  FFF31380  052C3A02          bsr.a   sub_FFF54DAC  ; XREF OUT: 0xFFF54DAC:sub_FFF54DAC
  FFF31384  EF19              mov.l   r1, r9
  FFF31386  6611              mov.l   #1, r1
loc_FFF31388:
  ; XREF IN: 0xFFF3135E(Code_Near_Jump)
  FFF31388  05333A02          bsr.a   sub_FFF54DBB  ; XREF OUT: 0xFFF54DBB:sub_FFF54DBB
  FFF3138C  EF16              mov.l   r1, r6
  FFF3138E  6109              cmp     #0, r9
  FFF31390  FCDB70            sceq.l  r7
  FFF31393  1B                bne.s   loc_FFF31396  ; XREF OUT: 0xFFF31396:loc_FFF31396
  FFF31394  6606              mov.l   #0, r6
loc_FFF31396:
  ; XREF IN: 0xFFF31393(Code_Near_Jump)
  FFF31396  EFCB              mov.l   r12, r11
  FFF31398  610C              cmp     #0, r12
  FFF3139A  19                bne.s   loc_FFF313A3  ; XREF OUT: 0xFFF313A3:loc_FFF313A3
  FFF3139B  FB96FF            mov.l   #-1, r9
  FFF3139E  7546FF            mov.l   #-1, r6
  FFF313A1  6607              mov.l   #0, r7
loc_FFF313A3:
  ; XREF IN: 0xFFF3139A(Code_Near_Jump)
  FFF313A3  71013C            add     #64h+var_28, sp, r1
  FFF313A6  39D0FB            bsr.w   sub_FFF30F76  ; XREF OUT: 0xFFF30F76:sub_FFF30F76
  FFF313A9  710140            add     #64h+var_24, sp, r1
  FFF313AC  39D5FB            bsr.w   sub_FFF30F81  ; XREF OUT: 0xFFF30F81:sub_FFF30F81
  FFF313AF  754CFF            mov.l   #-1, r12
  FFF313B2  2E2E              bra.b   loc_FFF313E0  ; XREF OUT: 0xFFF313E0:loc_FFF313E0
loc_FFF313B4:
  ; XREF IN: 0xFFF31325(Code_Near_Jump)
  FFF313B4  71013C            add     #64h+var_28, sp, r1
  FFF313B7  6633              mov.l   #3, r3
  FFF313B9  754299            mov.l   #-67h, r2
  FFF313BC  7F88              sstr.b
  FFF313BE  710140            add     #64h+var_24, sp, r1
  FFF313C1  6633              mov.l   #3, r3
  FFF313C3  754299            mov.l   #-67h, r2
  FFF313C6  7F88              sstr.b
  FFF313C8  FB4297C8F9FF      mov.l   #off_FFF9C897, r4  ; XREF OUT: 0xFFF9C897:off_FFF9C897
  FFF313CE  E44007            mov.l   [r4], 64h+var_48[sp]
  FFF313D1  E44008            mov.l   [r4], 64h+var_44[sp]
  FFF313D4  660B              mov.l   #0, r11
  FFF313D6  754CFF            mov.l   #-1, r12
  FFF313D9  EFC6              mov.l   r12, r6
  FFF313DB  EFB7              mov.l   r11, r7
  FFF313DD  FB96FF            mov.l   #-1, r9
loc_FFF313E0:
  ; XREF IN: 0xFFF313B2(Code_Near_Jump)
  FFF313E0  F9842502          mov.b   #2, 25h[r8]
  FFF313E4  718121            add     #21h, r8, r1 ; '!'
  FFF313E7  FB22A6EAF9FF      mov.l   #aAlm, r2; "ALM"  ; XREF OUT: 0xFFF9EAA6:aAlm
  FFF313ED  6633              mov.l   #3, r3
  FFF313EF  7F8F              smovf
  FFF313F1  F18704            bset    #7, 4[r8].b
  FFF313F4  610A              cmp     #0, r10
  FFF313F6  3A9900            beq.w   loc_FFF3148F  ; XREF OUT: 0xFFF3148F:loc_FFF3148F
  FFF313F9  5B66              movu.b  r6, r6
  FFF313FB  7556FF            cmp     #-1, r6
  FFF313FE  3A9100            beq.w   loc_FFF3148F  ; XREF OUT: 0xFFF3148F:loc_FFF3148F
  FFF31401  F18604            bset    #6, 4[r8].b
  FFF31404  6117              cmp     #1, r7
  FFF31406  2110              bne.b   loc_FFF31416  ; XREF OUT: 0xFFF31416:loc_FFF31416
  FFF31408  598504            movu.b  4[r8], r5
  FFF3140B  7625CF00          and     #0CFh, r5
  FFF3140F  7855              bset    #5, r5
  FFF31411  C78504            mov.b   r5, 4[r8]
  FFF31414  2E0E              bra.b   loc_FFF31422  ; XREF OUT: 0xFFF31422:loc_FFF31422
loc_FFF31416:
  ; XREF IN: 0xFFF31406(Code_Near_Jump)
  FFF31416  598404            movu.b  4[r8], r4
  FFF31419  7624CF00          and     #0CFh, r4
  FFF3141D  7844              bset    #4, r4
  FFF3141F  C78404            mov.b   r4, 4[r8]
loc_FFF31422:
  ; XREF IN: 0xFFF31414(Code_Near_Jump)
  FFF31422  FB724DC30000      mov.l   #byte_C34D, r7  ; XREF OUT: 0x0000C34D:byte_C34D
  FFF31428  5975C5            movu.b  0C5h[r7], r5
  FFF3142B  6125              cmp     #2, r5
  FFF3142D  17                beq.s   loc_FFF31434  ; XREF OUT: 0xFFF31434:loc_FFF31434
  FFF3142E  6105              cmp     #0, r5
  FFF31430  2025              beq.b   loc_FFF31455  ; XREF OUT: 0xFFF31455:loc_FFF31455
  FFF31432  2E4B              bra.b   loc_FFF3147D  ; XREF OUT: 0xFFF3147D:loc_FFF3147D
loc_FFF31434:
  ; XREF IN: 0xFFF3142D(Code_Near_Jump)
  FFF31434  716508            add     #8, r6, r5
  FFF31437  EF54              mov.l   r5, r4
  FFF31439  FD748410          div     #10h, r4
  FFF3143D  751410            mul     #10h, r4
  FFF31440  4345              sub     r4, r5
  FFF31442  598405            movu.b  5[r8], r4
  FFF31445  64F5              and     #0Fh, r5
  FFF31447  64F4              and     #0Fh, r4
  FFF31449  6C45              shll    #4, r5
  FFF3144B  5754              or      r5, r4
  FFF3144D  7624F000          and     #0F0h, r4
  FFF31451  7834              bset    #3, r4
  FFF31453  2E39              bra.b   loc_FFF3148C  ; XREF OUT: 0xFFF3148C:loc_FFF3148C
loc_FFF31455:
  ; XREF IN: 0xFFF31430(Code_Near_Jump)
  FFF31455  598505            movu.b  5[r8], r5
  FFF31458  754410            mov.l   #10h, r4
  FFF3145B  64F5              and     #0Fh, r5
  FFF3145D  4364              sub     r6, r4
  FFF3145F  C78505            mov.b   r5, 5[r8]
  FFF31462  EF45              mov.l   r4, r5
  FFF31464  FD748510          div     #10h, r5
  FFF31468  751510            mul     #10h, r5
  FFF3146B  4354              sub     r5, r4
  FFF3146D  598505            movu.b  5[r8], r5
  FFF31470  64F4              and     #0Fh, r4
  FFF31472  7625F000          and     #0F0h, r5
  FFF31476  5745              or      r4, r5
  FFF31478  C78505            mov.b   r5, 5[r8]
  FFF3147B  2E14              bra.b   loc_FFF3148F  ; XREF OUT: 0xFFF3148F:loc_FFF3148F
loc_FFF3147D:
  ; XREF IN: 0xFFF31432(Code_Near_Jump)
  FFF3147D  598405            movu.b  5[r8], r4
  FFF31480  64F6              and     #0Fh, r6
  FFF31482  64F4              and     #0Fh, r4
  FFF31484  6C46              shll    #4, r6
  FFF31486  5764              or      r6, r4
  FFF31488  7624F000          and     #0F0h, r4
loc_FFF3148C:
  ; XREF IN: 0xFFF31453(Code_Near_Jump)
  FFF3148C  C78405            mov.b   r4, 5[r8]
loc_FFF3148F:
  ; XREF IN: 0xFFF313F6(Code_Near_Jump), 0xFFF313FE(Code_Near_Jump), 0xFFF3147B(Code_Near_Jump)
  FFF3148F  FB724DC30000      mov.l   #byte_C34D, r7  ; XREF OUT: 0x0000C34D:byte_C34D
  FFF31495  5873              movu.b  [r7], r3
  FFF31497  71021C            add     #64h+var_48, sp, r2
  FFF3149A  718106            add     #6, r8, r1
  FFF3149D  3928E5            bsr.w   sub_FFF2F9C5  ; XREF OUT: 0xFFF2F9C5:sub_FFF2F9C5
  FFF314A0  5873              movu.b  [r7], r3
  FFF314A2  710220            add     #64h+var_44, sp, r2
  FFF314A5  718110            add     #10h, r8, r1
  FFF314A8  3994E5            bsr.w   sub_FFF2FA3C  ; XREF OUT: 0xFFF2FA3C:sub_FFF2FA3C
  FFF314AB  710320            add     #64h+var_44, sp, r3
  FFF314AE  71021C            add     #64h+var_48, sp, r2
  FFF314B1  71811B            add     #1Bh, r8, r1
  FFF314B4  39FFE5            bsr.w   sub_FFF2FAB3  ; XREF OUT: 0xFFF2FAB3:sub_FFF2FAB3
  FFF314B7  6040              sub     #4, sp
  FFF314B9  B07C              movu.b  1[r7], r4
  FFF314BB  F8090101          mov.w   #101h, 68h+var_68[sp]
  FFF314BF  718126            add     #26h, r8, r1 ; '&'
  FFF314C2  EF92              mov.l   r9, r2
  FFF314C4  5BB3              movu.b  r11, r3
  FFF314C6  3947E6            bsr.w   sub_FFF2FB0D  ; XREF OUT: 0xFFF2FB0D:sub_FFF2FB0D
  FFF314C9  6240              add     #4, sp
  FFF314CB  FB22F1ECF9FF      mov.l   #unk_FFF9ECF1, r2  ; XREF OUT: 0xFFF9ECF1:unk_FFF9ECF1
  FFF314D1  710144            add     #64h+var_20, sp, r1
  FFF314D4  754320            mov.l   #20h, r3 ; ' '
  FFF314D7  EFC6              mov.l   r12, r6
  FFF314D9  7F8F              smovf
  FFF314DB  58D5              movu.b  [r13], r5
  FFF314DD  6105              cmp     #0, r5
  FFF314DF  200C              beq.b   loc_FFF314EB  ; XREF OUT: 0xFFF314EB:loc_FFF314EB
  FFF314E1  6115              cmp     #1, r5
  FFF314E3  200C              beq.b   loc_FFF314EF  ; XREF OUT: 0xFFF314EF:loc_FFF314EF
  FFF314E5  6125              cmp     #2, r5
  FFF314E7  200C              beq.b   loc_FFF314F3  ; XREF OUT: 0xFFF314F3:loc_FFF314F3
  FFF314E9  2E18              bra.b   loc_FFF31501  ; XREF OUT: 0xFFF31501:loc_FFF31501
loc_FFF314EB:
  ; XREF IN: 0xFFF314DF(Code_Near_Jump)
  FFF314EB  6606              mov.l   #0, r6
  FFF314ED  2E14              bra.b   loc_FFF31501  ; XREF OUT: 0xFFF31501:loc_FFF31501
loc_FFF314EF:
  ; XREF IN: 0xFFF314E3(Code_Near_Jump)
  FFF314EF  6616              mov.l   #1, r6
  FFF314F1  2E10              bra.b   loc_FFF31501  ; XREF OUT: 0xFFF31501:loc_FFF31501
loc_FFF314F3:
  ; XREF IN: 0xFFF314E7(Code_Near_Jump)
  FFF314F3  59D501            movu.b  1[r13], r5
  FFF314F6  6105              cmp     #0, r5
  FFF314F8  1C                bne.s   loc_FFF314FC  ; XREF OUT: 0xFFF314FC:loc_FFF314FC
  FFF314F9  6626              mov.l   #2, r6
  FFF314FB  0E                bra.s   loc_FFF31501  ; XREF OUT: 0xFFF31501:loc_FFF31501
loc_FFF314FC:
  ; XREF IN: 0xFFF314F8(Code_Near_Jump)
  FFF314FC  6115              cmp     #1, r5
  FFF314FE  1B                bne.s   loc_FFF31501  ; XREF OUT: 0xFFF31501:loc_FFF31501
  FFF314FF  6636              mov.l   #3, r6
loc_FFF31501:
  ; XREF IN: 0xFFF314E9(Code_Near_Jump), 0xFFF314ED(Code_Near_Jump), 0xFFF314F1(Code_Near_Jump), 0xFFF314FB(Code_Near_Jump), 0xFFF314FE(Code_Near_Jump)
  FFF31501  718737            add     #37h, r8, r7 ; '7'
  FFF31504  EF71              mov.l   r7, r1
  FFF31506  754313            mov.l   #13h, r3
  FFF31509  754220            mov.l   #20h, r2 ; ' '
  FFF3150C  7F88              sstr.b
  FFF3150E  5B66              movu.b  r6, r6
  FFF31510  6136              cmp     #3, r6
  FFF31512  2B5D              ble.b   loc_FFF3156F  ; XREF OUT: 0xFFF3156F:loc_FFF3156F
  FFF31514  58D5              movu.b  [r13], r5
  FFF31516  6125              cmp     #2, r5
  FFF31518  2121              bne.b   loc_FFF31539  ; XREF OUT: 0xFFF31539:loc_FFF31539
  FFF3151A  59D401            movu.b  1[r13], r4
  FFF3151D  F9842D03          mov.b   #3, 2Dh[r8]
  FFF31521  71453F            add     #3Fh, r4, r5 ; '?'
  FFF31524  C78537            mov.b   r5, 37h[r8]
  FFF31527  F984383A          mov.b   #3Ah, 38h[r8] ; ':'
  FFF3152B  718139            add     #39h, r8, r1 ; '9'
  FFF3152E  71020C            add     #64h+var_58, sp, r2
  FFF31531  754310            mov.l   #10h, r3
  FFF31534  7F8F              smovf
  FFF31536  3F6D21            rtsd    #84h, r6-r13
loc_FFF31539:
  ; XREF IN: 0xFFF31518(Code_Near_Jump)
  FFF31539  39E8A8            bsr.w   sub_FFF2BE21  ; XREF OUT: 0xFFF2BE21:sub_FFF2BE21
  FFF3153C  EF13              mov.l   r1, r3
  FFF3153E  71010C            add     #64h+var_58, sp, r1
  FFF31541  754210            mov.l   #10h, r2
  FFF31544  05439EFE          bsr.a   sub_FFF1B387  ; XREF OUT: 0xFFF1B387:sub_FFF1B387
  FFF31548  6101              cmp     #0, r1
  FFF3154A  2013              beq.b   loc_FFF3155D  ; XREF OUT: 0xFFF3155D:loc_FFF3155D
  FFF3154C  F9842D00          mov.b   #0, 2Dh[r8]
  FFF31550  EF71              mov.l   r7, r1
  FFF31552  71020C            add     #64h+var_58, sp, r2
  FFF31555  754310            mov.l   #10h, r3
  FFF31558  7F8F              smovf
  FFF3155A  3F6D21            rtsd    #84h, r6-r13
loc_FFF3155D:
  ; XREF IN: 0xFFF3154A(Code_Near_Jump)
  FFF3155D  F9842D01          mov.b   #1, 2Dh[r8]
  FFF31561  710340            add     #64h+var_24, sp, r3
  FFF31564  71023C            add     #64h+var_28, sp, r2
  FFF31567  EF71              mov.l   r7, r1
  FFF31569  394CFB            bsr.w   sub_FFF310B5  ; XREF OUT: 0xFFF310B5:sub_FFF310B5
  FFF3156C  3F6D21            rtsd    #84h, r6-r13
loc_FFF3156F:
  ; XREF IN: 0xFFF31512(Code_Near_Jump)
  FFF3156F  F9842D02          mov.b   #2, 2Dh[r8]
  FFF31573  6C16              shll    #1, r6
  FFF31575  3906A9            bsr.w   sub_FFF2BE7B  ; XREF OUT: 0xFFF2BE7B:sub_FFF2BE7B
  FFF31578  4B16              add     r1, r6
  FFF3157A  710444            add     #64h+var_20, sp, r4
  FFF3157D  5B65              movu.b  r6, r5
  FFF3157F  FE6541            mov.l   [r5, r4], r1
  FFF31582  6602              mov.l   #0, r2
  FFF31584  FB36FF            mov.l   #-1, r3
  FFF31587  EF16              mov.l   r1, r6
  FFF31589  7F80              suntil.b
  FFF3158B  EF71              mov.l   r7, r1
  FFF3158D  EF35              mov.l   r3, r5
  FFF3158F  FB36FE            mov.l   #-2, r3
  FFF31592  4353              sub     r5, r3
  FFF31594  EF62              mov.l   r6, r2
  FFF31596  7F8F              smovf
  FFF31598  71812E            add     #2Eh, r8, r1 ; '.'
  FFF3159B  EF02              mov.l   sp, r2
  FFF3159D  6693              mov.l   #9, r3
  FFF3159F  7F8F              smovf
  FFF315A1  3F6D21            rtsd    #84h, r6-r13
