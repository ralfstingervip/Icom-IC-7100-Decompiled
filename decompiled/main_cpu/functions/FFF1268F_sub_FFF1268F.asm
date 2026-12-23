; ============================================================================
; Function: sub_FFF1268F
; Address:  0xFFF1268F - 0xFFF126F2 (size=2962 bytes, chunks=2)
; Callers (6):
;   <- 0xFFF1BE0E (sub_FFF1B9B1) [Code_Near_Call]
;   <- 0xFFF1CE32 (sub_FFF1CD23) [Code_Near_Call]
;   <- 0xFFF1CEC6 (sub_FFF1CD23) [Code_Near_Call]
;   <- 0xFFF28DA5 (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF28F22 (sub_FFF28ED0) [Code_Near_Call]
;   <- 0xFFF29087 (sub_FFF28FBC) [Code_Near_Call]
; Callees (25):
;   -> 0xFFF18437 (sub_FFF18437) [Code_Near_Call]
;   -> 0xFFF18461 (sub_FFF18461) [Code_Near_Call]
;   -> 0xFFF18649 (sub_FFF18649) [Code_Near_Call]
;   -> 0xFFF43A56 (sub_FFF43A56) [Code_Near_Call]
;   -> 0xFFF0E49F (sub_FFF0E49F) [Code_Near_Call]
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Call]
;   -> 0xFFF127C3 (sub_FFF127C3) [Code_Near_Call]
;   -> 0xFFF43A88 (sub_FFF43A88) [Code_Near_Call]
;   -> 0xFFF1ED5E (sub_FFF1ED5E) [Code_Near_Call]
;   -> 0xFFF1F38B (sub_FFF1F38B) [Code_Near_Call]
;   -> 0xFFF05B29 (sub_FFF05B29) [Code_Near_Call]
;   -> 0xFFF0E487 (sub_FFF0E487) [Code_Near_Call]
;   -> 0xFFF1A920 (sub_FFF1A920) [Code_Near_Call]
;   -> 0xFFF4382A (sub_FFF4382A) [Code_Near_Call]
;   -> 0xFFF04C49 (sub_FFF04C49) [Code_Near_Call]
;   -> 0xFFF36DC8 (sub_FFF36DC8) [Code_Near_Call]
;   -> 0xFFF04B02 (sub_FFF04B02) [Code_Near_Call]
;   -> 0xFFF1281D (sub_FFF1281D) [Code_Near_Call]
;   -> 0xFFF43A28 (sub_FFF43A28) [Code_Near_Call]
;   -> 0xFFF68830 (sub_FFF68830) [Code_Near_Call]
;   -> 0xFFF6872F (sub_FFF6872F) [Code_Near_Call]
;   -> 0xFFF445DE (sub_FFF445DE) [Code_Near_Call]
;   -> 0xFFF10D4C (sub_FFF10D4C) [Code_Near_Call]
;   -> 0xFFF127AF (sub_FFF127AF) [Code_Near_Call]
;   -> 0xFFF13422 (sub_FFF13422) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF1268F..0xFFF126F2 ---
sub_FFF1268F:
  ; XREF IN: 0xFFF1BE0E(Code_Near_Call), 0xFFF1CE32(Code_Near_Call), 0xFFF1CEC6(Code_Near_Call), 0xFFF28DA5(Code_Near_Call), 0xFFF28F22(Code_Near_Call), 0xFFF29087(Code_Near_Call)
  FFF1268F  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF12695  F456              btst    #6, [r5].b
  FFF12697  205A              beq.b   loc_FFF126F1  ; XREF OUT: 0xFFF126F1:loc_FFF126F1
  FFF12699  F05E              bclr    #6, [r5].b
  FFF1269B  059C5D00          bsr.a   sub_FFF18437  ; XREF OUT: 0xFFF18437:sub_FFF18437
  FFF1269F  05C25D00          bsr.a   sub_FFF18461  ; XREF OUT: 0xFFF18461:sub_FFF18461
  FFF126A3  05A65F00          bsr.a   sub_FFF18649  ; XREF OUT: 0xFFF18649:sub_FFF18649
  FFF126A7  FB4285DA0000      mov.l   #byte_DA85, r4  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF126AD  FB328A8D0000      mov.l   #byte_8D8A, r3  ; XREF OUT: 0x00008D8A:byte_8D8A
  FFF126B3  F444              btst    #4, [r4].b
  FFF126B5  FCDB52            scgeu.l r5
  FFF126B8  F446              btst    #6, [r4].b
  FFF126BA  FCD13201          scgeu.b 1[r3]
  FFF126BE  FB42A8D50000      mov.l   #byte_D5A8, r4  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF126C4  C335              mov.b   r5, [r3]
  FFF126C6  F446              btst    #6, [r4].b
  FFF126C8  FCD13002          sceq.b  2[r3]
  FFF126CC  F447              btst    #7, [r4].b
  FFF126CE  211D              bne.b   loc_FFF126EB  ; XREF OUT: 0xFFF126EB:loc_FFF126EB
  FFF126D0  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF126D6  B245              movu.b  8[r4], r5
  FFF126D8  64F5              and     #0Fh, r5
  FFF126DA  6185              cmp     #8, r5
  FFF126DC  210F              bne.b   loc_FFF126EB  ; XREF OUT: 0xFFF126EB:loc_FFF126EB
  FFF126DE  FB52ACD50000      mov.l   #byte_D5AC, r5  ; XREF OUT: 0x0000D5AC:byte_D5AC
  FFF126E4  F453              btst    #3, [r5].b
  FFF126E6  15                beq.s   loc_FFF126EB  ; XREF OUT: 0xFFF126EB:loc_FFF126EB
  FFF126E7  3C3301            mov.b   #1, 3[r3]
  FFF126EA  0C                bra.s   loc_FFF126EE  ; XREF OUT: 0xFFF126EE:loc_FFF126EE
loc_FFF126EB:
  ; XREF IN: 0xFFF126CE(Code_Near_Jump), 0xFFF126DC(Code_Near_Jump), 0xFFF126E6(Code_Near_Jump)
  FFF126EB  3C3300            mov.b   #0, 3[r3]
loc_FFF126EE:
  ; XREF IN: 0xFFF126EA(Code_Near_Jump)
  FFF126EE  38C401            bra.w   loc_FFF128B2  ; XREF OUT: 0xFFF128B2:loc_FFF128B2
loc_FFF126F1:
  ; XREF IN: 0xFFF12697(Code_Near_Jump)
  FFF126F1  02                rts
; --- Chunk 0xFFF128B2..0xFFF133E1 ---
loc_FFF128B2:
  ; XREF IN: 0xFFF126EE(Code_Near_Jump)
  FFF128B2  6E6D              pushm   r6-r13
  FFF128B4  7100DC            add     #-24h, sp, sp
  FFF128B7  6605              mov.l   #0, r5
  FFF128B9  8205              mov.b   r5, 44h+var_3C[sp]
  FFF128BB  8305              mov.b   r5, 44h+var_38[sp]
  FFF128BD  05991103          bsr.a   sub_FFF43A56  ; XREF OUT: 0xFFF43A56:sub_FFF43A56
  FFF128C1  05DEBBFF          bsr.a   sub_FFF0E49F  ; XREF OUT: 0xFFF0E49F:sub_FFF0E49F
  FFF128C5  FB828A8D0000      mov.l   #byte_8D8A, r8  ; XREF OUT: 0x00008D8A:byte_8D8A
  FFF128CB  598503            movu.b  3[r8], r5
  FFF128CE  EF1A              mov.l   r1, r10
  FFF128D0  8401              mov.b   r1, 44h+var_34[sp]
  FFF128D2  6105              cmp     #0, r5
  FFF128D4  16                beq.s   loc_FFF128DA  ; XREF OUT: 0xFFF128DA:loc_FFF128DA
  FFF128D5  667A              mov.l   #7, r10
  FFF128D7  C70A10            mov.b   r10, 44h+var_34[sp]
loc_FFF128DA:
  ; XREF IN: 0xFFF128D4(Code_Near_Jump)
  FFF128DA  FBD2EAD50000      mov.l   #byte_D5EA, r13  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF128E0  59D10F            movu.b  0Fh[r13], r1
  FFF128E3  F80200000022      mov.l   #22000000h, 44h+var_44[sp]
  FFF128E9  64F1              and     #0Fh, r1
  FFF128EB  05B4BBFF          bsr.a   sub_FFF0E49F  ; XREF OUT: 0xFFF0E49F:sub_FFF0E49F
  FFF128EF  EF16              mov.l   r1, r6
  FFF128F1  EFA1              mov.l   r10, r1
  FFF128F3  0586BBFF          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF128F7  8501              mov.b   r1, 44h+var_30[sp]
  FFF128F9  EF61              mov.l   r6, r1
  FFF128FB  057EBBFF          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF128FF  59D20F            movu.b  0Fh[r13], r2
  FFF12902  8601              mov.b   r1, 44h+var_2C[sp]
  FFF12904  6842              shlr    #4, r2
  FFF12906  6613              mov.l   #1, r3
  FFF12908  EF61              mov.l   r6, r1
  FFF1290A  5B22              movu.b  r2, r2
  FFF1290C  39B7FE            bsr.w   sub_FFF127C3  ; XREF OUT: 0xFFF127C3:sub_FFF127C3
  FFF1290F  8009              mov.b   r1, 44h+var_43[sp]
  FFF12911  05771103          bsr.a   sub_FFF43A88  ; XREF OUT: 0xFFF43A88:sub_FFF43A88
  FFF12915  EF12              mov.l   r1, r2
  FFF12917  6603              mov.l   #0, r3
  FFF12919  EFA1              mov.l   r10, r1
  FFF1291B  39A8FE            bsr.w   sub_FFF127C3  ; XREF OUT: 0xFFF127C3:sub_FFF127C3
  FFF1291E  B00D              movu.b  44h+var_43[sp], r5
  FFF12920  8081              mov.b   r1, 44h+var_42[sp]
  FFF12922  61D5              cmp     #0Dh, r5
  FFF12924  1C                bne.s   loc_FFF12928  ; XREF OUT: 0xFFF12928:loc_FFF12928
  FFF12925  3C0801            mov.b   #1, 44h+var_3C[sp]
loc_FFF12928:
  ; XREF IN: 0xFFF12924(Code_Near_Jump)
  FFF12928  B085              movu.b  44h+var_42[sp], r5
  FFF1292A  61D5              cmp     #0Dh, r5
  FFF1292C  1C                bne.s   loc_FFF12930  ; XREF OUT: 0xFFF12930:loc_FFF12930
  FFF1292D  3C0C01            mov.b   #1, 44h+var_38[sp]
loc_FFF12930:
  ; XREF IN: 0xFFF1292C(Code_Near_Jump)
  FFF12930  FB62B4C20000      mov.l   #byte_C2B4, r6  ; XREF OUT: 0x0000C2B4:byte_C2B4
  FFF12936  5A634C01          movu.b  14Ch[r6], r3
  FFF1293A  B08C              movu.b  44h+var_41[sp], r4
  FFF1293C  6433              and     #3, r3
  FFF1293E  7624CF00          and     #0CFh, r4
  FFF12942  6C43              shll    #4, r3
  FFF12944  5734              or      r3, r4
  FFF12946  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF1294C  808C              mov.b   r4, 44h+var_41[sp]
  FFF1294E  F457              btst    #7, [r5].b
  FFF12950  201F              beq.b   loc_FFF1296F  ; XREF OUT: 0xFFF1296F:loc_FFF1296F
  FFF12952  F5D710            btst    #7, 10h[r13].b
  FFF12955  201A              beq.b   loc_FFF1296F  ; XREF OUT: 0xFFF1296F:loc_FFF1296F
  FFF12957  B08C              movu.b  44h+var_41[sp], r4
  FFF12959  FBC2CFC00000      mov.l   #byte_C0CF, r12  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1295F  7624F300          and     #0F3h, r4
  FFF12963  7834              bset    #3, r4
  FFF12965  7624FC00          and     #0FCh, r4
  FFF12969  7804              bset    #0, r4
  FFF1296B  808C              mov.b   r4, 44h+var_41[sp]
  FFF1296D  2E41              bra.b   loc_FFF129AE  ; XREF OUT: 0xFFF129AE:loc_FFF129AE
loc_FFF1296F:
  ; XREF IN: 0xFFF12950(Code_Near_Jump), 0xFFF12955(Code_Near_Jump)
  FFF1296F  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF12975  FB22D6C00000      mov.l   #byte_C0D6, r2  ; XREF OUT: 0x0000C0D6:byte_C0D6
  FFF1297B  EF5C              mov.l   r5, r12
  FFF1297D  F55601            btst    #6, 1[r5].b
  FFF12980  FCDB52            scgeu.l r5
  FFF12983  FEC524            movu.b  [r5, r2], r4
  FFF12986  FB3209C30000      mov.l   #byte_C309, r3  ; XREF OUT: 0x0000C309:byte_C309
  FFF1298C  6C14              shll    #1, r4
  FFF1298E  4B43              add     r4, r3
  FFF12990  5835              movu.b  [r3], r5
  FFF12992  B08C              movu.b  44h+var_41[sp], r4
  FFF12994  6435              and     #3, r5
  FFF12996  7624F300          and     #0F3h, r4
  FFF1299A  6C25              shll    #2, r5
  FFF1299C  5754              or      r5, r4
  FFF1299E  808C              mov.b   r4, 44h+var_41[sp]
  FFF129A0  B03C              movu.b  1[r3], r4
  FFF129A2  B08D              movu.b  44h+var_41[sp], r5
  FFF129A4  6434              and     #3, r4
  FFF129A6  7625FC00          and     #0FCh, r5
  FFF129AA  5745              or      r4, r5
  FFF129AC  808D              mov.b   r5, 44h+var_41[sp]
loc_FFF129AE:
  ; XREF IN: 0xFFF1296D(Code_Near_Jump)
  FFF129AE  FB6274040000      mov.l   #byte_474, r6  ; XREF OUT: 0x00000474:byte_474
  FFF129B4  E40603            mov.l   44h+var_44[sp], 0Ch[r6]
  FFF129B7  B506              movu.b  44h+var_30[sp], r6
  FFF129B9  FB52F285F9FF      mov.l   #unk_FFF985F2, r5  ; XREF OUT: 0xFFF985F2:unk_FFF985F2
  FFF129BF  FEC654            movu.b  [r6, r5], r4
  FFF129C2  6106              cmp     #0, r6
  FFF129C4  10                beq.s   loc_FFF129CC  ; XREF OUT: 0xFFF129CC:loc_FFF129CC
  FFF129C5  6116              cmp     #1, r6
  FFF129C7  15                beq.s   loc_FFF129CC  ; XREF OUT: 0xFFF129CC:loc_FFF129CC
  FFF129C8  6126              cmp     #2, r6
  FFF129CA  210F              bne.b   loc_FFF129D9  ; XREF OUT: 0xFFF129D9:loc_FFF129D9
loc_FFF129CC:
  ; XREF IN: 0xFFF129C4(Code_Near_Jump), 0xFFF129C7(Code_Near_Jump)
  FFF129CC  FB327E340000      mov.l   #byte_347E, r3  ; XREF OUT: 0x0000347E:byte_347E
  FFF129D2  5835              movu.b  [r3], r5
  FFF129D4  6105              cmp     #0, r5
  FFF129D6  13                beq.s   loc_FFF129D9  ; XREF OUT: 0xFFF129D9:loc_FFF129D9
  FFF129D7  6214              add     #1, r4
loc_FFF129D9:
  ; XREF IN: 0xFFF129CA(Code_Near_Jump), 0xFFF129D6(Code_Near_Jump)
  FFF129D9  5B45              movu.b  r4, r5
  FFF129DB  FB92F985F9FF      mov.l   #unk_FFF985F9, r9  ; XREF OUT: 0xFFF985F9:unk_FFF985F9
  FFF129E1  6335              mul     #3, r5
  FFF129E3  4B59              add     r5, r9
  FFF129E5  719501            add     #1, r9, r5
  FFF129E8  D45002            mov.w   [r5], 44h+var_40[sp]
  FFF129EB  598502            movu.b  2[r8], r5
  FFF129EE  6105              cmp     #0, r5
  FFF129F0  19                bne.s   loc_FFF129F9  ; XREF OUT: 0xFFF129F9:loc_FFF129F9
  FFF129F1  B105              movu.b  44h+var_40[sp], r5
  FFF129F3  7625F100          and     #0F1h, r5
  FFF129F7  8105              mov.b   r5, 44h+var_40[sp]
loc_FFF129F9:
  ; XREF IN: 0xFFF129F0(Code_Near_Jump)
  FFF129F9  5885              movu.b  [r8], r5
  FFF129FB  F80600            mov.l   #0, 44h+var_44[sp]
  FFF129FE  F50304            btst    #3, 44h+var_40[sp].b
  FFF12A01  FCD1021C          scgeu.b 44h+var_28[sp]
  FFF12A05  6105              cmp     #0, r5
  FFF12A07  14                beq.s   loc_FFF12A0B  ; XREF OUT: 0xFFF12A0B:loc_FFF12A0B
  FFF12A08  F10701            bset    #7, 44h+var_43[sp].b
loc_FFF12A0B:
  ; XREF IN: 0xFFF12A07(Code_Near_Jump)
  FFF12A0B  FBF285DA0000      mov.l   #byte_DA85, r15  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF12A11  F4F2              btst    #2, [r15].b
  FFF12A13  14                beq.s   loc_FFF12A17  ; XREF OUT: 0xFFF12A17:loc_FFF12A17
  FFF12A14  F10403            bset    #4, 44h+var_41[sp].b
loc_FFF12A17:
  ; XREF IN: 0xFFF12A13(Code_Near_Jump)
  FFF12A17  598501            movu.b  1[r8], r5
  FFF12A1A  6105              cmp     #0, r5
  FFF12A1C  14                beq.s   loc_FFF12A20  ; XREF OUT: 0xFFF12A20:loc_FFF12A20
  FFF12A1D  F10601            bset    #6, 44h+var_43[sp].b
loc_FFF12A20:
  ; XREF IN: 0xFFF12A1C(Code_Near_Jump)
  FFF12A20  FB42C2890000      mov.l   #byte_89C2, r4  ; XREF OUT: 0x000089C2:byte_89C2
  FFF12A26  F446              btst    #6, [r4].b
  FFF12A28  FCF50201          bmgeu   #5, 44h+var_43[sp].b
  FFF12A2C  F50404            btst    #4, 44h+var_40[sp].b
  FFF12A2F  17                beq.s   loc_FFF12A36  ; XREF OUT: 0xFFF12A36:loc_FFF12A36
  FFF12A30  F4C1              btst    #1, [r12].b
  FFF12A32  FCF90202          bmgeu   #6, 44h+var_42[sp].b
loc_FFF12A36:
  ; XREF IN: 0xFFF12A2F(Code_Near_Jump)
  FFF12A36  B305              movu.b  44h+var_38[sp], r5
  FFF12A38  6105              cmp     #0, r5
  FFF12A3A  212B              bne.b   loc_FFF12A65  ; XREF OUT: 0xFFF12A65:loc_FFF12A65
  FFF12A3C  B705              movu.b  44h+var_28[sp], r5
  FFF12A3E  6105              cmp     #0, r5
  FFF12A40  200C              beq.b   loc_FFF12A4C  ; XREF OUT: 0xFFF12A4C:loc_FFF12A4C
  FFF12A42  051CC300          bsr.a   sub_FFF1ED5E  ; XREF OUT: 0xFFF1ED5E:sub_FFF1ED5E
  FFF12A46  7C01              btst    #0, r1
  FFF12A48  FCF50202          bmgeu   #5, 44h+var_42[sp].b
loc_FFF12A4C:
  ; XREF IN: 0xFFF12A40(Code_Near_Jump)
  FFF12A4C  F50204            btst    #2, 44h+var_40[sp].b
  FFF12A4F  2016              beq.b   loc_FFF12A65  ; XREF OUT: 0xFFF12A65:loc_FFF12A65
  FFF12A51  FB72CFC00000      mov.l   #byte_C0CF, r7  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF12A57  B27D              movu.b  9[r7], r5
  FFF12A59  6115              cmp     #1, r5
  FFF12A5B  1A                bne.s   loc_FFF12A65  ; XREF OUT: 0xFFF12A65:loc_FFF12A65
  FFF12A5C  598503            movu.b  3[r8], r5
  FFF12A5F  6105              cmp     #0, r5
  FFF12A61  1C                bne.s   loc_FFF12A65  ; XREF OUT: 0xFFF12A65:loc_FFF12A65
  FFF12A62  F10402            bset    #4, 44h+var_42[sp].b
loc_FFF12A65:
  ; XREF IN: 0xFFF12A3A(Code_Near_Jump), 0xFFF12A4F(Code_Near_Jump), 0xFFF12A5B(Code_Near_Jump), 0xFFF12A61(Code_Near_Jump)
  FFF12A65  F50104            btst    #1, 44h+var_40[sp].b
  FFF12A68  2010              beq.b   loc_FFF12A78  ; XREF OUT: 0xFFF12A78:loc_FFF12A78
  FFF12A6A  FB72CFC00000      mov.l   #byte_C0CF, r7  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF12A70  B27D              movu.b  9[r7], r5
  FFF12A72  6125              cmp     #2, r5
  FFF12A74  1C                bne.s   loc_FFF12A78  ; XREF OUT: 0xFFF12A78:loc_FFF12A78
  FFF12A75  F10603            bset    #6, 44h+var_41[sp].b
loc_FFF12A78:
  ; XREF IN: 0xFFF12A68(Code_Near_Jump), 0xFFF12A74(Code_Near_Jump)
  FFF12A78  FB423AAA0000      mov.l   #byte_AA3A, r4  ; XREF OUT: 0x0000AA3A:byte_AA3A
  FFF12A7E  F447              btst    #7, [r4].b
  FFF12A80  FCE10201          bmgeu   #0, 44h+var_43[sp].b
  FFF12A84  F446              btst    #6, [r4].b
  FFF12A86  FCFD0202          bmgeu   #7, 44h+var_42[sp].b
  FFF12A8A  F445              btst    #5, [r4].b
  FFF12A8C  FCED0203          bmgeu   #3, 44h+var_41[sp].b
  FFF12A90  FB42AC080000      mov.l   #byte_8AC, r4  ; XREF OUT: 0x000008AC:byte_8AC
  FFF12A96  59454D            movu.b  4Dh[r4], r5
  FFF12A99  6105              cmp     #0, r5
  FFF12A9B  14                beq.s   loc_FFF12A9F  ; XREF OUT: 0xFFF12A9F:loc_FFF12A9F
  FFF12A9C  F10503            bset    #5, 44h+var_41[sp].b
loc_FFF12A9F:
  ; XREF IN: 0xFFF12A9B(Code_Near_Jump)
  FFF12A9F  6126              cmp     #2, r6
  FFF12AA1  1C                bne.s   loc_FFF12AA5  ; XREF OUT: 0xFFF12AA5:loc_FFF12AA5
  FFF12AA2  F10302            bset    #3, 44h+var_42[sp].b
loc_FFF12AA5:
  ; XREF IN: 0xFFF12AA1(Code_Near_Jump)
  FFF12AA5  FB42D0040000      mov.l   #byte_4D0, r4  ; XREF OUT: 0x000004D0:byte_4D0
  FFF12AAB  F54202            btst    #2, 2[r4].b
  FFF12AAE  FCE90202          bmgeu   #2, 44h+var_42[sp].b
  FFF12AB2  FB42808D0000      mov.l   #byte_8D80, r4  ; XREF OUT: 0x00008D80:byte_8D80
  FFF12AB8  5845              movu.b  [r4], r5
  FFF12ABA  6105              cmp     #0, r5
  FFF12ABC  14                beq.s   loc_FFF12AC0  ; XREF OUT: 0xFFF12AC0:loc_FFF12AC0
  FFF12ABD  F10203            bset    #2, 44h+var_41[sp].b
loc_FFF12AC0:
  ; XREF IN: 0xFFF12ABC(Code_Near_Jump)
  FFF12AC0  FB42818D0000      mov.l   #byte_8D81, r4  ; XREF OUT: 0x00008D81:byte_8D81
  FFF12AC6  5845              movu.b  [r4], r5
  FFF12AC8  6105              cmp     #0, r5
  FFF12ACA  14                beq.s   loc_FFF12ACE  ; XREF OUT: 0xFFF12ACE:loc_FFF12ACE
  FFF12ACB  F10103            bset    #1, 44h+var_41[sp].b
loc_FFF12ACE:
  ; XREF IN: 0xFFF12ACA(Code_Near_Jump)
  FFF12ACE  FB42848D0000      mov.l   #byte_8D84, r4  ; XREF OUT: 0x00008D84:byte_8D84
  FFF12AD4  5845              movu.b  [r4], r5
  FFF12AD6  6105              cmp     #0, r5
  FFF12AD8  14                beq.s   loc_FFF12ADC  ; XREF OUT: 0xFFF12ADC:loc_FFF12ADC
  FFF12AD9  F10003            bset    #0, 44h+var_41[sp].b
loc_FFF12ADC:
  ; XREF IN: 0xFFF12AD8(Code_Near_Jump)
  FFF12ADC  FBB274040000      mov.l   #byte_474, r11  ; XREF OUT: 0x00000474:byte_474
  FFF12AE2  E00B              mov.l   44h+var_44[sp], [r11]
  FFF12AE4  F5B007            btst    #0, 7[r11].b
  FFF12AE7  FCDB52            scgeu.l r5
  FFF12AEA  FB72B4C20000      mov.l   #byte_C2B4, r7  ; XREF OUT: 0x0000C2B4:byte_C2B4
  FFF12AF0  EF56              mov.l   r5, r6
  FFF12AF2  597560            movu.b  60h[r7], r5
  FFF12AF5  F80200000001      mov.l   #1000000h, 44h+var_44[sp]
  FFF12AFB  6105              cmp     #0, r5
  FFF12AFD  15                beq.s   loc_FFF12B02  ; XREF OUT: 0xFFF12B02:loc_FFF12B02
  FFF12AFE  F10403            bset    #4, 44h+var_41[sp].b
  FFF12B01  0C                bra.s   loc_FFF12B05  ; XREF OUT: 0xFFF12B05:loc_FFF12B05
loc_FFF12B02:
  ; XREF IN: 0xFFF12AFD(Code_Near_Jump)
  FFF12B02  F10C03            bclr    #4, 44h+var_41[sp].b
loc_FFF12B05:
  ; XREF IN: 0xFFF12B01(Code_Near_Jump)
  FFF12B05  F50705            btst    #7, 44h+var_3F[sp].b
  FFF12B08  2017              beq.b   loc_FFF12B1F  ; XREF OUT: 0xFFF12B1F:loc_FFF12B1F
  FFF12B0A  0581C800          bsr.a   sub_FFF1F38B  ; XREF OUT: 0xFFF1F38B:sub_FFF1F38B
  FFF12B0E  6101              cmp     #0, r1
  FFF12B10  200F              beq.b   loc_FFF12B1F  ; XREF OUT: 0xFFF12B1F:loc_FFF12B1F
  FFF12B12  F5D709            btst    #7, 9[r13].b
  FFF12B15  1A                bne.s   loc_FFF12B1F  ; XREF OUT: 0xFFF12B1F:loc_FFF12B1F
  FFF12B16  598503            movu.b  3[r8], r5
  FFF12B19  6105              cmp     #0, r5
  FFF12B1B  1C                bne.s   loc_FFF12B1F  ; XREF OUT: 0xFFF12B1F:loc_FFF12B1F
  FFF12B1C  F10203            bset    #2, 44h+var_41[sp].b
loc_FFF12B1F:
  ; XREF IN: 0xFFF12B08(Code_Near_Jump), 0xFFF12B10(Code_Near_Jump), 0xFFF12B15(Code_Near_Jump), 0xFFF12B1B(Code_Near_Jump)
  FFF12B1F  EFA5              mov.l   r10, r5
  FFF12B21  FB826882F9FF      mov.l   #unk_FFF98268, r8  ; XREF OUT: 0xFFF98268:unk_FFF98268
  FFF12B27  6335              mul     #3, r5
  FFF12B29  4B58              add     r5, r8
  FFF12B2B  598501            movu.b  1[r8], r5
  FFF12B2E  5884              movu.b  [r8], r4
  FFF12B30  7555FF            cmp     #-1, r5
  FFF12B33  2023              beq.b   loc_FFF12B56  ; XREF OUT: 0xFFF12B56:loc_FFF12B56
  FFF12B35  7554FF            cmp     #-1, r4
  FFF12B38  201B              beq.b   loc_FFF12B53  ; XREF OUT: 0xFFF12B53:loc_FFF12B53
  FFF12B3A  FB32F5C20000      mov.l   #byte_C2F5, r3  ; XREF OUT: 0x0000C2F5:byte_C2F5
  FFF12B40  FEC435            movu.b  [r4, r3], r5
  FFF12B43  6155              cmp     #5, r5
  FFF12B45  2111              bne.b   loc_FFF12B56  ; XREF OUT: 0xFFF12B56:loc_FFF12B56
  FFF12B47  FB32FAC20000      mov.l   #byte_C2FA, r3  ; XREF OUT: 0x0000C2FA:byte_C2FA
  FFF12B4D  FEC435            movu.b  [r4, r3], r5
  FFF12B50  6155              cmp     #5, r5
  FFF12B52  1C                bne.s   loc_FFF12B56  ; XREF OUT: 0xFFF12B56:loc_FFF12B56
loc_FFF12B53:
  ; XREF IN: 0xFFF12B38(Code_Near_Jump)
  FFF12B53  F10303            bset    #3, 44h+var_41[sp].b
loc_FFF12B56:
  ; XREF IN: 0xFFF12B33(Code_Near_Jump), 0xFFF12B45(Code_Near_Jump), 0xFFF12B52(Code_Near_Jump)
  FFF12B56  F50004            btst    #0, 44h+var_40[sp].b
  FFF12B59  FCDB52            scgeu.l r5
  FFF12B5C  C70520            mov.b   r5, 44h+var_24[sp]
  FFF12B5F  6105              cmp     #0, r5
  FFF12B61  200C              beq.b   loc_FFF12B6D  ; XREF OUT: 0xFFF12B6D:loc_FFF12B6D
  FFF12B63  05C62FFF          bsr.a   sub_FFF05B29  ; XREF OUT: 0xFFF05B29:sub_FFF05B29
  FFF12B67  6101              cmp     #0, r1
  FFF12B69  14                beq.s   loc_FFF12B6D  ; XREF OUT: 0xFFF12B6D:loc_FFF12B6D
  FFF12B6A  F10103            bset    #1, 44h+var_41[sp].b
loc_FFF12B6D:
  ; XREF IN: 0xFFF12B61(Code_Near_Jump), 0xFFF12B69(Code_Near_Jump)
  FFF12B6D  7C06              btst    #0, r6
  FFF12B6F  FCE10203          bmgeu   #0, 44h+var_41[sp].b
  FFF12B73  FB6274040000      mov.l   #byte_474, r6  ; XREF OUT: 0x00000474:byte_474
  FFF12B79  E40601            mov.l   44h+var_44[sp], 4[r6]
  FFF12B7C  6602              mov.l   #0, r2
  FFF12B7E  EFA1              mov.l   r10, r1
  FFF12B80  0507B9FF          bsr.a   sub_FFF0E487  ; XREF OUT: 0xFFF0E487:sub_FFF0E487
  FFF12B84  59D308            movu.b  8[r13], r3
  FFF12B87  FB52E9D50000      mov.l   #byte_D5E9, r5  ; XREF OUT: 0x0000D5E9:byte_D5E9
  FFF12B8D  EF12              mov.l   r1, r2
  FFF12B8F  6843              shlr    #4, r3
  FFF12B91  5851              movu.b  [r5], r1
  FFF12B93  5B33              movu.b  r3, r3
  FFF12B95  058B7D00          bsr.a   sub_FFF1A920  ; XREF OUT: 0xFFF1A920:sub_FFF1A920
  FFF12B99  EF16              mov.l   r1, r6
  FFF12B9B  6607              mov.l   #0, r7
  FFF12B9D  449A              cmp     [r9], r10
  FFF12B9F  1B                bne.s   loc_FFF12BA2  ; XREF OUT: 0xFFF12BA2:loc_FFF12BA2
  FFF12BA0  6617              mov.l   #1, r7
loc_FFF12BA2:
  ; XREF IN: 0xFFF12B9F(Code_Near_Jump)
  FFF12BA2  6116              cmp     #1, r6
  FFF12BA4  2B04              ble.b   loc_FFF12BA8  ; XREF OUT: 0xFFF12BA8:loc_FFF12BA8
  FFF12BA6  6606              mov.l   #0, r6
loc_FFF12BA8:
  ; XREF IN: 0xFFF12BA4(Code_Near_Jump)
  FFF12BA8  6601              mov.l   #0, r1
  FFF12BAA  05800C03          bsr.a   sub_FFF4382A  ; XREF OUT: 0xFFF4382A:sub_FFF4382A
  FFF12BAE  6101              cmp     #0, r1
  FFF12BB0  2020              beq.b   loc_FFF12BD0  ; XREF OUT: 0xFFF12BD0:loc_FFF12BD0
  FFF12BB2  F80200000021      mov.l   #21000000h, 44h+var_44[sp]
  FFF12BB8  B08D              movu.b  44h+var_41[sp], r5
  FFF12BBA  7625C000          and     #0C0h, r5
  FFF12BBE  753527            or      #27h, r5 ; '''
  FFF12BC1  808D              mov.b   r5, 44h+var_41[sp]
  FFF12BC3  EC05              mov.l   44h+var_44[sp], r5
  FFF12BC5  7425FF0700FF      and     #-0FFF801h, r5
  FFF12BCB  E305              mov.l   r5, 44h+var_44[sp]
  FFF12BCD  38C400            bra.w   loc_FFF12C91  ; XREF OUT: 0xFFF12C91:loc_FFF12C91
loc_FFF12BD0:
  ; XREF IN: 0xFFF12BB0(Code_Near_Jump)
  FFF12BD0  F50704            btst    #7, 44h+var_40[sp].b
  FFF12BD3  2056              beq.b   loc_FFF12C29  ; XREF OUT: 0xFFF12C29:loc_FFF12C29
  FFF12BD5  FB327E340000      mov.l   #byte_347E, r3  ; XREF OUT: 0x0000347E:byte_347E
  FFF12BDB  98BC              mov.w   6[r3], r4
  FFF12BDD  F80200000020      mov.l   #20000000h, 44h+var_44[sp]
  FFF12BE3  FD7844C0E0        max     #-1F40h, r4
  FFF12BE8  7245401F          add     #1F40h, r4, r5
  FFF12BEC  7C06              btst    #0, r6
  FFF12BEE  FCFD0201          bmgeu   #7, 44h+var_43[sp].b
  FFF12BF2  FD748519          div     #19h, r5
  FFF12BF6  7C07              btst    #0, r7
  FFF12BF8  FCF90201          bmgeu   #6, 44h+var_43[sp].b
  FFF12BFC  EC04              mov.l   44h+var_44[sp], r4
  FFF12BFE  7625FF01          and     #1FFh, r5
  FFF12C02  7724FF01FC        and     #-3FE01h, r4
  FFF12C07  6C95              shll    #9, r5
  FFF12C09  5754              or      r5, r4
  FFF12C0B  E304              mov.l   r4, 44h+var_44[sp]
  FFF12C0D  9934              mov.w   8[r3], r4
  FFF12C0F  B80D              movu.w  44h+var_42[sp], r5
  FFF12C11  FD7854401F        min     #1F40h, r4
  FFF12C16  FD748419          div     #19h, r4
  FFF12C1A  772500FE00        and     #0FE00h, r5
  FFF12C1F  7624FF01          and     #1FFh, r4
  FFF12C23  5745              or      r4, r5
  FFF12C25  900D              mov.w   r5, 44h+var_42[sp]
  FFF12C27  2E6A              bra.b   loc_FFF12C91  ; XREF OUT: 0xFFF12C91:loc_FFF12C91
loc_FFF12C29:
  ; XREF IN: 0xFFF12BD3(Code_Near_Jump)
  FFF12C29  F50604            btst    #6, 44h+var_40[sp].b
  FFF12C2C  2022              beq.b   loc_FFF12C4E  ; XREF OUT: 0xFFF12C4E:loc_FFF12C4E
  FFF12C2E  F80200000021      mov.l   #21000000h, 44h+var_44[sp]
  FFF12C34  FB327E340000      mov.l   #byte_347E, r3  ; XREF OUT: 0x0000347E:byte_347E
  FFF12C3A  7C06              btst    #0, r6
  FFF12C3C  FCE90202          bmgeu   #2, 44h+var_42[sp].b
  FFF12C40  B93C              movu.w  0Ah[r3], r4
  FFF12C42  7C07              btst    #0, r7
  FFF12C44  FCE50202          bmgeu   #1, 44h+var_42[sp].b
  FFF12C48  FD748432          div     #32h, r4 ; '2'
  FFF12C4C  2E20              bra.b   loc_FFF12C6C  ; XREF OUT: 0xFFF12C6C:loc_FFF12C6C
loc_FFF12C4E:
  ; XREF IN: 0xFFF12C2C(Code_Near_Jump)
  FFF12C4E  F50504            btst    #5, 44h+var_40[sp].b
  FFF12C51  2049              beq.b   loc_FFF12C9A  ; XREF OUT: 0xFFF12C9A:loc_FFF12C9A
  FFF12C53  FB327E340000      mov.l   #byte_347E, r3  ; XREF OUT: 0x0000347E:byte_347E
  FFF12C59  B93D              movu.w  0Ah[r3], r5
  FFF12C5B  F80200000021      mov.l   #21000000h, 44h+var_44[sp]
  FFF12C61  72540CFE          add     #-1F4h, r5, r4
  FFF12C65  FD7884F401        div     #1F4h, r4
  FFF12C6A  62A4              add     #0Ah, r4
loc_FFF12C6C:
  ; XREF IN: 0xFFF12C4C(Code_Near_Jump)
  FFF12C6C  B08D              movu.b  44h+var_41[sp], r5
  FFF12C6E  75243F            and     #3Fh, r4 ; '?'
  FFF12C71  7625C000          and     #0C0h, r5
  FFF12C75  5745              or      r4, r5
  FFF12C77  808D              mov.b   r5, 44h+var_41[sp]
  FFF12C79  99B5              mov.w   0Ch[r3], r5
  FFF12C7B  EC04              mov.l   44h+var_44[sp], r4
  FFF12C7D  FD748505          div     #5, r5
  FFF12C81  7625FF1F          and     #1FFFh, r5
  FFF12C85  7424FF0700FF      and     #-0FFF801h, r4
  FFF12C8B  6CB5              shll    #0Bh, r5
  FFF12C8D  5754              or      r5, r4
  FFF12C8F  E304              mov.l   r4, 44h+var_44[sp]
loc_FFF12C91:
  ; XREF IN: 0xFFF12BCD(Code_Near_Jump), 0xFFF12C27(Code_Near_Jump)
  FFF12C91  FB6274040000      mov.l   #byte_474, r6  ; XREF OUT: 0x00000474:byte_474
  FFF12C97  E40602            mov.l   44h+var_44[sp], 8[r6]
loc_FFF12C9A:
  ; XREF IN: 0xFFF12C51(Code_Near_Jump)
  FFF12C9A  6601              mov.l   #0, r1
  FFF12C9C  058E0B03          bsr.a   sub_FFF4382A  ; XREF OUT: 0xFFF4382A:sub_FFF4382A
  FFF12CA0  F80200000023      mov.l   #23000000h, 44h+var_44[sp]
  FFF12CA6  7545FF            mov.l   #-1, r5
  FFF12CA9  6101              cmp     #0, r1
  FFF12CAB  19                bne.s   loc_FFF12CB4  ; XREF OUT: 0xFFF12CB4:loc_FFF12CB4
  FFF12CAC  FB42BDD50000      mov.l   #byte_D5BD, r4  ; XREF OUT: 0x0000D5BD:byte_D5BD
  FFF12CB2  5845              movu.b  [r4], r5
loc_FFF12CB4:
  ; XREF IN: 0xFFF12CAB(Code_Near_Jump)
  FFF12CB4  8085              mov.b   r5, 44h+var_42[sp]
  FFF12CB6  05732EFF          bsr.a   sub_FFF05B29  ; XREF OUT: 0xFFF05B29:sub_FFF05B29
  FFF12CBA  6101              cmp     #0, r1
  FFF12CBC  15                beq.s   loc_FFF12CC1  ; XREF OUT: 0xFFF12CC1:loc_FFF12CC1
  FFF12CBD  6641              mov.l   #4, r1
  FFF12CBF  2E1D              bra.b   loc_FFF12CDC  ; XREF OUT: 0xFFF12CDC:loc_FFF12CDC
loc_FFF12CC1:
  ; XREF IN: 0xFFF12CBC(Code_Near_Jump)
  FFF12CC1  B501              movu.b  44h+var_30[sp], r1
  FFF12CC3  FB22FFD50000      mov.l   #byte_D5FF, r2  ; XREF OUT: 0x0000D5FF:byte_D5FF
  FFF12CC9  EF15              mov.l   r1, r5
  FFF12CCB  6335              mul     #3, r5
  FFF12CCD  4825              add     [r2], r5
  FFF12CCF  FB427EC10000      mov.l   #byte_C17E, r4  ; XREF OUT: 0x0000C17E:byte_C17E
  FFF12CD5  FEC542            movu.b  [r5, r4], r2
  FFF12CD8  05711FFF          bsr.a   sub_FFF04C49  ; XREF OUT: 0xFFF04C49:sub_FFF04C49
loc_FFF12CDC:
  ; XREF IN: 0xFFF12CBF(Code_Near_Jump)
  FFF12CDC  FB52B4D50000      mov.l   #byte_D5B4, r5  ; XREF OUT: 0x0000D5B4:byte_D5B4
  FFF12CE2  5854              movu.b  [r5], r4
  FFF12CE4  FB32B6D50000      mov.l   #byte_D5B6, r3  ; XREF OUT: 0x0000D5B6:byte_D5B6
  FFF12CEA  FC3034            tst     [r3], r4
  FFF12CED  14                beq.s   loc_FFF12CF1  ; XREF OUT: 0xFFF12CF1:loc_FFF12CF1
  FFF12CEE  F1B102            bset    #1, 2[r11].b
loc_FFF12CF1:
  ; XREF IN: 0xFFF12CED(Code_Near_Jump)
  FFF12CF1  6101              cmp     #0, r1
  FFF12CF3  2013              beq.b   loc_FFF12D06  ; XREF OUT: 0xFFF12D06:loc_FFF12D06
  FFF12CF5  B08D              movu.b  44h+var_41[sp], r5
  FFF12CF7  6011              sub     #1, r1
  FFF12CF9  7625F000          and     #0F0h, r5
  FFF12CFD  64F1              and     #0Fh, r1
  FFF12CFF  5715              or      r1, r5
  FFF12D01  808D              mov.b   r5, 44h+var_41[sp]
  FFF12D03  F1B002            bset    #0, 2[r11].b
loc_FFF12D06:
  ; XREF IN: 0xFFF12CF3(Code_Near_Jump)
  FFF12D06  F5C732            btst    #7, 32h[r12].b
  FFF12D09  200C              beq.b   loc_FFF12D15  ; XREF OUT: 0xFFF12D15:loc_FFF12D15
  FFF12D0B  FB521FD90000      mov.l   #byte_D91F, r5  ; XREF OUT: 0x0000D91F:byte_D91F
  FFF12D11  F457              btst    #7, [r5].b
  FFF12D13  2131              bne.b   loc_FFF12D44  ; XREF OUT: 0xFFF12D44:loc_FFF12D44
loc_FFF12D15:
  ; XREF IN: 0xFFF12D09(Code_Near_Jump)
  FFF12D15  05B34002          bsr.a   sub_FFF36DC8  ; XREF OUT: 0xFFF36DC8:sub_FFF36DC8
  FFF12D19  6101              cmp     #0, r1
  FFF12D1B  200C              beq.b   loc_FFF12D27  ; XREF OUT: 0xFFF12D27:loc_FFF12D27
  FFF12D1D  FB521FD90000      mov.l   #byte_D91F, r5  ; XREF OUT: 0x0000D91F:byte_D91F
  FFF12D23  F457              btst    #7, [r5].b
  FFF12D25  211F              bne.b   loc_FFF12D44  ; XREF OUT: 0xFFF12D44:loc_FFF12D44
loc_FFF12D27:
  ; XREF IN: 0xFFF12D1B(Code_Near_Jump)
  FFF12D27  6611              mov.l   #1, r1
  FFF12D29  05010B03          bsr.a   sub_FFF4382A  ; XREF OUT: 0xFFF4382A:sub_FFF4382A
  FFF12D2D  6101              cmp     #0, r1
  FFF12D2F  2115              bne.b   loc_FFF12D44  ; XREF OUT: 0xFFF12D44:loc_FFF12D44
  FFF12D31  FB42B7D50000      mov.l   #byte_D5B7, r4  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF12D37  5845              movu.b  [r4], r5
  FFF12D39  6115              cmp     #1, r5
  FFF12D3B  210C              bne.b   loc_FFF12D47  ; XREF OUT: 0xFFF12D47:loc_FFF12D47
  FFF12D3D  05C51DFF          bsr.a   sub_FFF04B02  ; XREF OUT: 0xFFF04B02:sub_FFF04B02
  FFF12D41  6101              cmp     #0, r1
  FFF12D43  14                beq.s   loc_FFF12D47  ; XREF OUT: 0xFFF12D47:loc_FFF12D47
loc_FFF12D44:
  ; XREF IN: 0xFFF12D13(Code_Near_Jump), 0xFFF12D25(Code_Near_Jump), 0xFFF12D2F(Code_Near_Jump)
  FFF12D44  F1B703            bset    #7, 3[r11].b
loc_FFF12D47:
  ; XREF IN: 0xFFF12D3B(Code_Near_Jump), 0xFFF12D43(Code_Near_Jump)
  FFF12D47  FB6274040000      mov.l   #byte_474, r6  ; XREF OUT: 0x00000474:byte_474
  FFF12D4D  E40604            mov.l   44h+var_44[sp], 10h[r6]
  FFF12D50  F80200000024      mov.l   #24000000h, 44h+var_44[sp]
  FFF12D56  FB72B4C20000      mov.l   #byte_C2B4, r7  ; XREF OUT: 0x0000C2B4:byte_C2B4
  FFF12D5C  B00D              movu.b  44h+var_43[sp], r5
  FFF12D5E  5A736101          movu.b  161h[r7], r3
  FFF12D62  7625F000          and     #0F0h, r5
  FFF12D66  64F3              and     #0Fh, r3
  FFF12D68  C670620102        mov.b   162h[r7], 44h+var_42[sp]
  FFF12D6D  C670600103        mov.b   160h[r7], 44h+var_41[sp]
  FFF12D72  5735              or      r3, r5
  FFF12D74  800D              mov.b   r5, 44h+var_43[sp]
  FFF12D76  E40605            mov.l   44h+var_44[sp], 14h[r6]
  FFF12D79  6602              mov.l   #0, r2
  FFF12D7B  449A              cmp     [r9], r10
  FFF12D7D  1B                bne.s   loc_FFF12D80  ; XREF OUT: 0xFFF12D80:loc_FFF12D80
  FFF12D7E  6612              mov.l   #1, r2
loc_FFF12D80:
  ; XREF IN: 0xFFF12D7D(Code_Near_Jump)
  FFF12D80  F5B603            btst    #6, 3[r11].b
  FFF12D83  2015              beq.b   loc_FFF12D98  ; XREF OUT: 0xFFF12D98:loc_FFF12D98
  FFF12D85  B501              movu.b  44h+var_30[sp], r1
  FFF12D87  FB6274040000      mov.l   #byte_474, r6  ; XREF OUT: 0x00000474:byte_474
  FFF12D8D  3990FA            bsr.w   sub_FFF1281D  ; XREF OUT: 0xFFF1281D:sub_FFF1281D
  FFF12D90  743100000025      or      #25000000h, r1
  FFF12D96  A1E1              mov.l   r1, 18h[r6]
loc_FFF12D98:
  ; XREF IN: 0xFFF12D83(Code_Near_Jump)
  FFF12D98  05900C03          bsr.a   sub_FFF43A28  ; XREF OUT: 0xFFF43A28:sub_FFF43A28
  FFF12D9C  F80200000027      mov.l   #27000000h, 44h+var_44[sp]
  FFF12DA2  755116            cmp     #16h, r1
  FFF12DA5  2A1E              bgt.b   loc_FFF12DC3  ; XREF OUT: 0xFFF12DC3:loc_FFF12DC3
  FFF12DA7  FB4200D60000      mov.l   #byte_D600, r4  ; XREF OUT: 0x0000D600:byte_D600
  FFF12DAD  5845              movu.b  [r4], r5
  FFF12DAF  FB420AD50000      mov.l   #byte_D50A, r4  ; XREF OUT: 0x0000D50A:byte_D50A
  FFF12DB5  FD78C5C000        tst     #0C0h, r5
  FFF12DBA  1D                bne.s   loc_FFF12DBF  ; XREF OUT: 0xFFF12DBF:loc_FFF12DBF
  FFF12DBB  5845              movu.b  [r4], r5
  FFF12DBD  2E16              bra.b   loc_FFF12DD3  ; XREF OUT: 0xFFF12DD3:loc_FFF12DD3
loc_FFF12DBF:
  ; XREF IN: 0xFFF12DBA(Code_Near_Jump)
  FFF12DBF  B04D              movu.b  1[r4], r5
  FFF12DC1  2E12              bra.b   loc_FFF12DD3  ; XREF OUT: 0xFFF12DD3:loc_FFF12DD3
loc_FFF12DC3:
  ; XREF IN: 0xFFF12DA5(Code_Near_Jump)
  FFF12DC3  FB420AD50000      mov.l   #byte_D50A, r4  ; XREF OUT: 0x0000D50A:byte_D50A
  FFF12DC9  75511B            cmp     #1Bh, r1
  FFF12DCC  2A05              bgt.b   loc_FFF12DD1  ; XREF OUT: 0xFFF12DD1:loc_FFF12DD1
  FFF12DCE  B0C5              movu.b  2[r4], r5
  FFF12DD0  0B                bra.s   loc_FFF12DD3  ; XREF OUT: 0xFFF12DD3:loc_FFF12DD3
loc_FFF12DD1:
  ; XREF IN: 0xFFF12DCC(Code_Near_Jump)
  FFF12DD1  B0CD              movu.b  3[r4], r5
loc_FFF12DD3:
  ; XREF IN: 0xFFF12DBD(Code_Near_Jump), 0xFFF12DC1(Code_Near_Jump), 0xFFF12DD0(Code_Near_Jump)
  FFF12DD3  FB32E8D50000      mov.l   #byte_D5E8, r3  ; XREF OUT: 0x0000D5E8:byte_D5E8
  FFF12DD9  5834              movu.b  [r3], r4
  FFF12DDB  8085              mov.b   r5, 44h+var_42[sp]
  FFF12DDD  FB52DD73F8FF      mov.l   #unk_FFF873DD, r5  ; XREF OUT: 0xFFF873DD:unk_FFF873DD
  FFF12DE3  6C44              shll    #4, r4
  FFF12DE5  FEC454            movu.b  [r4, r5], r4
  FFF12DE8  FB2261D40000      mov.l   #byte_D461, r2  ; XREF OUT: 0x0000D461:byte_D461
  FFF12DEE  FEC425            movu.b  [r4, r2], r5
  FFF12DF1  FB6274040000      mov.l   #byte_474, r6  ; XREF OUT: 0x00000474:byte_474
  FFF12DF7  808D              mov.b   r5, 44h+var_41[sp]
  FFF12DF9  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF12DFF  E40607            mov.l   44h+var_44[sp], 1Ch[r6]
  FFF12E02  F80255550040      mov.l   #40005555h, 44h+var_44[sp]
  FFF12E08  F457              btst    #7, [r5].b
  FFF12E0A  16                beq.s   loc_FFF12E10  ; XREF OUT: 0xFFF12E10:loc_FFF12E10
  FFF12E0B  F5D710            btst    #7, 10h[r13].b
  FFF12E0E  2155              bne.b   loc_FFF12E63  ; XREF OUT: 0xFFF12E63:loc_FFF12E63
loc_FFF12E10:
  ; XREF IN: 0xFFF12E0A(Code_Near_Jump)
  FFF12E10  F5C601            btst    #6, 1[r12].b
  FFF12E13  200D              beq.b   loc_FFF12E20  ; XREF OUT: 0xFFF12E20:loc_FFF12E20
  FFF12E15  FB72B4C20000      mov.l   #byte_C2B4, r7  ; XREF OUT: 0x0000C2B4:byte_C2B4
  FFF12E1B  C6705F0101        mov.b   15Fh[r7], 44h+var_43[sp]
loc_FFF12E20:
  ; XREF IN: 0xFFF12E13(Code_Near_Jump)
  FFF12E20  59D40F            movu.b  0Fh[r13], r4
  FFF12E23  FB526882F9FF      mov.l   #unk_FFF98268, r5  ; XREF OUT: 0xFFF98268:unk_FFF98268
  FFF12E29  64F4              and     #0Fh, r4
  FFF12E2B  6334              mul     #3, r4
  FFF12E2D  FEC453            movu.b  [r4, r5], r3
  FFF12E30  7553FF            cmp     #-1, r3
  FFF12E33  2030              beq.b   loc_FFF12E63  ; XREF OUT: 0xFFF12E63:loc_FFF12E63
  FFF12E35  6133              cmp     #3, r3
  FFF12E37  202C              beq.b   loc_FFF12E63  ; XREF OUT: 0xFFF12E63:loc_FFF12E63
  FFF12E39  FB4204C30000      mov.l   #byte_C304, r4  ; XREF OUT: 0x0000C304:byte_C304
  FFF12E3F  FEC345            movu.b  [r3, r4], r5
  FFF12E42  B084              movu.b  44h+var_42[sp], r4
  FFF12E44  64F5              and     #0Fh, r5
  FFF12E46  64F4              and     #0Fh, r4
  FFF12E48  6C45              shll    #4, r5
  FFF12E4A  5754              or      r5, r4
  FFF12E4C  8084              mov.b   r4, 44h+var_42[sp]
  FFF12E4E  FB52FFC20000      mov.l   #byte_C2FF, r5  ; XREF OUT: 0x0000C2FF:byte_C2FF
  FFF12E54  FEC354            movu.b  [r3, r5], r4
  FFF12E57  B085              movu.b  44h+var_42[sp], r5
  FFF12E59  64F4              and     #0Fh, r4
  FFF12E5B  7625F000          and     #0F0h, r5
  FFF12E5F  5745              or      r4, r5
  FFF12E61  8085              mov.b   r5, 44h+var_42[sp]
loc_FFF12E63:
  ; XREF IN: 0xFFF12E0E(Code_Near_Jump), 0xFFF12E33(Code_Near_Jump), 0xFFF12E37(Code_Near_Jump)
  FFF12E63  5883              movu.b  [r8], r3
  FFF12E65  7553FF            cmp     #-1, r3
  FFF12E68  2031              beq.b   loc_FFF12E99  ; XREF OUT: 0xFFF12E99:loc_FFF12E99
  FFF12E6A  F5B307            btst    #3, 7[r11].b
  FFF12E6D  212C              bne.b   loc_FFF12E99  ; XREF OUT: 0xFFF12E99:loc_FFF12E99
  FFF12E6F  FB42FAC20000      mov.l   #byte_C2FA, r4  ; XREF OUT: 0x0000C2FA:byte_C2FA
  FFF12E75  FEC345            movu.b  [r3, r4], r5
  FFF12E78  B08C              movu.b  44h+var_41[sp], r4
  FFF12E7A  64F5              and     #0Fh, r5
  FFF12E7C  64F4              and     #0Fh, r4
  FFF12E7E  6C45              shll    #4, r5
  FFF12E80  5754              or      r5, r4
  FFF12E82  808C              mov.b   r4, 44h+var_41[sp]
  FFF12E84  FB42F5C20000      mov.l   #byte_C2F5, r4  ; XREF OUT: 0x0000C2F5:byte_C2F5
  FFF12E8A  FEC345            movu.b  [r3, r4], r5
  FFF12E8D  B08C              movu.b  44h+var_41[sp], r4
  FFF12E8F  64F5              and     #0Fh, r5
  FFF12E91  7624F000          and     #0F0h, r4
  FFF12E95  5754              or      r5, r4
  FFF12E97  808C              mov.b   r4, 44h+var_41[sp]
loc_FFF12E99:
  ; XREF IN: 0xFFF12E68(Code_Near_Jump), 0xFFF12E6D(Code_Near_Jump)
  FFF12E99  FB72CFC00000      mov.l   #byte_C0CF, r7  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF12E9F  B8F5              movu.w  4[r7], r5
  FFF12EA1  FB6274040000      mov.l   #byte_474, r6  ; XREF OUT: 0x00000474:byte_474
  FFF12EA7  7254D4FE          add     #-12Ch, r5, r4
  FFF12EAB  E40608            mov.l   44h+var_44[sp], 20h[r6]
  FFF12EAE  F80200000041      mov.l   #41000000h, 44h+var_44[sp]
  FFF12EB4  FD748405          div     #5, r4
  FFF12EB8  B085              movu.b  44h+var_42[sp], r5
  FFF12EBA  FB72B4C20000      mov.l   #byte_C2B4, r7  ; XREF OUT: 0x0000C2B4:byte_C2B4
  FFF12EC0  76258000          and     #80h, r5
  FFF12EC4  7A74              bclr    #7, r4
  FFF12EC6  F6705701          btst    #0, 157h[r7].b
  FFF12ECA  FCFD0203          bmgeu   #7, 44h+var_41[sp].b
  FFF12ECE  5A735801          movu.b  158h[r7], r3
  FFF12ED2  5745              or      r4, r5
  FFF12ED4  B08C              movu.b  44h+var_41[sp], r4
  FFF12ED6  6433              and     #3, r3
  FFF12ED8  8085              mov.b   r5, 44h+var_42[sp]
  FFF12EDA  7624F300          and     #0F3h, r4
  FFF12EDE  FDC235            shll    #2, r3, r5
  FFF12EE1  5A735901          movu.b  159h[r7], r3
  FFF12EE5  5745              or      r4, r5
  FFF12EE7  7625FC00          and     #0FCh, r5
  FFF12EEB  6433              and     #3, r3
  FFF12EED  5735              or      r3, r5
  FFF12EEF  808D              mov.b   r5, 44h+var_41[sp]
  FFF12EF1  FB42C0890000      mov.l   #byte_89C0, r4  ; XREF OUT: 0x000089C0:byte_89C0
  FFF12EF7  E40609            mov.l   44h+var_44[sp], 24h[r6]
  FFF12EFA  F80200000042      mov.l   #42000000h, 44h+var_44[sp]
  FFF12F00  C44001            mov.b   [r4], 44h+var_43[sp]
  FFF12F03  FB42C1890000      mov.l   #byte_89C1, r4  ; XREF OUT: 0x000089C1:byte_89C1
  FFF12F09  C44002            mov.b   [r4], 44h+var_42[sp]
  FFF12F0C  FB42BBD50000      mov.l   #byte_D5BB, r4  ; XREF OUT: 0x0000D5BB:byte_D5BB
  FFF12F12  C44003            mov.b   [r4], 44h+var_41[sp]
  FFF12F15  FB52C2890000      mov.l   #byte_89C2, r5  ; XREF OUT: 0x000089C2:byte_89C2
  FFF12F1B  E4060A            mov.l   44h+var_44[sp], 28h[r6]
  FFF12F1E  F80200000043      mov.l   #43000000h, 44h+var_44[sp]
  FFF12F24  F455              btst    #5, [r5].b
  FFF12F26  12                beq.s   loc_FFF12F30  ; XREF OUT: 0xFFF12F30:loc_FFF12F30
  FFF12F27  FB42BF890000      mov.l   #byte_89BF, r4  ; XREF OUT: 0x000089BF:byte_89BF
  FFF12F2D  C44001            mov.b   [r4], 44h+var_43[sp]
loc_FFF12F30:
  ; XREF IN: 0xFFF12F26(Code_Near_Jump)
  FFF12F30  FB22B2360000      mov.l   #byte_36B2, r2  ; XREF OUT: 0x000036B2:byte_36B2
  FFF12F36  59252E            movu.b  2Eh[r2], r5
  FFF12F39  FB6274040000      mov.l   #byte_474, r6  ; XREF OUT: 0x00000474:byte_474
  FFF12F3F  E4060B            mov.l   44h+var_44[sp], 2Ch[r6]
  FFF12F42  F80200000048      mov.l   #48000000h, 44h+var_44[sp]
  FFF12F48  6105              cmp     #0, r5
  FFF12F4A  15                beq.s   loc_FFF12F4F  ; XREF OUT: 0xFFF12F4F:loc_FFF12F4F
  FFF12F4B  F10F01            bclr    #7, 44h+var_43[sp].b
  FFF12F4E  0C                bra.s   loc_FFF12F52  ; XREF OUT: 0xFFF12F52:loc_FFF12F52
loc_FFF12F4F:
  ; XREF IN: 0xFFF12F4A(Code_Near_Jump)
  FFF12F4F  F10701            bset    #7, 44h+var_43[sp].b
loc_FFF12F52:
  ; XREF IN: 0xFFF12F4E(Code_Near_Jump)
  FFF12F52  F52030            btst    #0, 30h[r2].b
  FFF12F55  FCF90201          bmgeu   #6, 44h+var_43[sp].b
  FFF12F59  59232B            movu.b  2Bh[r2], r3
  FFF12F5C  EC04              mov.l   44h+var_44[sp], r4
  FFF12F5E  7623FF3F          and     #3FFFh, r3
  FFF12F62  7724FF00C0        and     #-3FFF01h, r4
  FFF12F67  6C83              shll    #8, r3
  FFF12F69  5734              or      r3, r4
  FFF12F6B  FDCA45            shll    #0Ah, r4, r5
  FFF12F6E  6925              shlr    #12h, r5
  FFF12F70  E304              mov.l   r4, 44h+var_44[sp]
  FFF12F72  7555FD            cmp     #-3, r5
  FFF12F75  2309              bltu.b  loc_FFF12F7E  ; XREF OUT: 0xFFF12F7E:loc_FFF12F7E
  FFF12F77  7724FF00C0        and     #-3FFF01h, r4
  FFF12F7C  E304              mov.l   r4, 44h+var_44[sp]
loc_FFF12F7E:
  ; XREF IN: 0xFFF12F75(Code_Near_Jump)
  FFF12F7E  FB72B4C20000      mov.l   #byte_C2B4, r7  ; XREF OUT: 0x0000C2B4:byte_C2B4
  FFF12F84  C670380103        mov.b   138h[r7], 44h+var_41[sp]
  FFF12F89  FB426A370000      mov.l   #byte_376A, r4  ; XREF OUT: 0x0000376A:byte_376A
  FFF12F8F  5C45              movu.w  [r4], r5
  FFF12F91  FB6274040000      mov.l   #byte_474, r6  ; XREF OUT: 0x00000474:byte_474
  FFF12F97  FB426C370000      mov.l   #byte_376C, r4  ; XREF OUT: 0x0000376C:byte_376C
  FFF12F9D  E4060C            mov.l   44h+var_44[sp], 30h[r6]
  FFF12FA0  F80200000049      mov.l   #49000000h, 44h+var_44[sp]
  FFF12FA6  800D              mov.b   r5, 44h+var_43[sp]
  FFF12FA8  5C45              movu.w  [r4], r5
  FFF12FAA  FB427D8D0000      mov.l   #byte_8D7D, r4  ; XREF OUT: 0x00008D7D:byte_8D7D
  FFF12FB0  8085              mov.b   r5, 44h+var_42[sp]
  FFF12FB2  E4060D            mov.l   44h+var_44[sp], 34h[r6]
  FFF12FB5  F8020000004A      mov.l   #4A000000h, 44h+var_44[sp]
  FFF12FBB  C44001            mov.b   [r4], 44h+var_43[sp]
  FFF12FBE  FB427E8D0000      mov.l   #byte_8D7E, r4  ; XREF OUT: 0x00008D7E:byte_8D7E
  FFF12FC4  C44002            mov.b   [r4], 44h+var_42[sp]
  FFF12FC7  FB427F8D0000      mov.l   #byte_8D7F, r4  ; XREF OUT: 0x00008D7F:byte_8D7F
  FFF12FCD  C44003            mov.b   [r4], 44h+var_41[sp]
  FFF12FD0  FB42F11A0100      mov.l   #byte_11AF1, r4  ; XREF OUT: 0x00011AF1:byte_11AF1
  FFF12FD6  5845              movu.b  [r4], r5
  FFF12FD8  6607              mov.l   #0, r7
  FFF12FDA  E4060E            mov.l   44h+var_44[sp], 38h[r6]
  FFF12FDD  F8020000004B      mov.l   #4B000000h, 44h+var_44[sp]
  FFF12FE3  EF76              mov.l   r7, r6
  FFF12FE5  EF78              mov.l   r7, r8
  FFF12FE7  EF79              mov.l   r7, r9
  FFF12FE9  6125              cmp     #2, r5
  FFF12FEB  15                beq.s   loc_FFF12FF0  ; XREF OUT: 0xFFF12FF0:loc_FFF12FF0
  FFF12FEC  6115              cmp     #1, r5
  FFF12FEE  15                beq.s   loc_FFF12FF3  ; XREF OUT: 0xFFF12FF3:loc_FFF12FF3
  FFF12FEF  0E                bra.s   loc_FFF12FF5  ; XREF OUT: 0xFFF12FF5:loc_FFF12FF5
loc_FFF12FF0:
  ; XREF IN: 0xFFF12FEB(Code_Near_Jump)
  FFF12FF0  6618              mov.l   #1, r8
  FFF12FF2  0B                bra.s   loc_FFF12FF5  ; XREF OUT: 0xFFF12FF5:loc_FFF12FF5
loc_FFF12FF3:
  ; XREF IN: 0xFFF12FEE(Code_Near_Jump)
  FFF12FF3  6619              mov.l   #1, r9
loc_FFF12FF5:
  ; XREF IN: 0xFFF12FEF(Code_Near_Jump), 0xFFF12FF2(Code_Near_Jump)
  FFF12FF5  053B5805          bsr.a   sub_FFF68830  ; XREF OUT: 0xFFF68830:sub_FFF68830
  FFF12FF9  6111              cmp     #1, r1
  FFF12FFB  2010              beq.b   loc_FFF1300B  ; XREF OUT: 0xFFF1300B:loc_FFF1300B
  FFF12FFD  05325705          bsr.a   sub_FFF6872F  ; XREF OUT: 0xFFF6872F:sub_FFF6872F
  FFF13001  6101              cmp     #0, r1
  FFF13003  12                beq.s   loc_FFF1300D  ; XREF OUT: 0xFFF1300D:loc_FFF1300D
  FFF13004  05DA1503          bsr.a   sub_FFF445DE  ; XREF OUT: 0xFFF445DE:sub_FFF445DE
  FFF13008  6101              cmp     #0, r1
  FFF1300A  13                beq.s   loc_FFF1300D  ; XREF OUT: 0xFFF1300D:loc_FFF1300D
loc_FFF1300B:
  ; XREF IN: 0xFFF12FFB(Code_Near_Jump)
  FFF1300B  6617              mov.l   #1, r7
loc_FFF1300D:
  ; XREF IN: 0xFFF13003(Code_Near_Jump), 0xFFF1300A(Code_Near_Jump)
  FFF1300D  05235805          bsr.a   sub_FFF68830  ; XREF OUT: 0xFFF68830:sub_FFF68830
  FFF13011  6111              cmp     #1, r1
  FFF13013  210D              bne.b   loc_FFF13020  ; XREF OUT: 0xFFF13020:loc_FFF13020
  FFF13015  FBA2CFC00000      mov.l   #byte_C0CF, r10  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1301B  59A641            movu.b  41h[r10], r6
  FFF1301E  2E25              bra.b   loc_FFF13043  ; XREF OUT: 0xFFF13043:loc_FFF13043
loc_FFF13020:
  ; XREF IN: 0xFFF13013(Code_Near_Jump)
  FFF13020  FB42B81A0000      mov.l   #byte_1AB8, r4  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF13026  5845              movu.b  [r4], r5
  FFF13028  6115              cmp     #1, r5
  FFF1302A  1F                bne.s   loc_FFF13031  ; XREF OUT: 0xFFF13031:loc_FFF13031
  FFF1302B  B04D              movu.b  1[r4], r5
  FFF1302D  6115              cmp     #1, r5
  FFF1302F  2011              beq.b   loc_FFF13040  ; XREF OUT: 0xFFF13040:loc_FFF13040
loc_FFF13031:
  ; XREF IN: 0xFFF1302A(Code_Near_Jump)
  FFF13031  05FE5605          bsr.a   sub_FFF6872F  ; XREF OUT: 0xFFF6872F:sub_FFF6872F
  FFF13035  6101              cmp     #0, r1
  FFF13037  200C              beq.b   loc_FFF13043  ; XREF OUT: 0xFFF13043:loc_FFF13043
  FFF13039  05A51503          bsr.a   sub_FFF445DE  ; XREF OUT: 0xFFF445DE:sub_FFF445DE
  FFF1303D  6101              cmp     #0, r1
  FFF1303F  14                beq.s   loc_FFF13043  ; XREF OUT: 0xFFF13043:loc_FFF13043
loc_FFF13040:
  ; XREF IN: 0xFFF1302F(Code_Near_Jump)
  FFF13040  754680            mov.l   #-80h, r6
loc_FFF13043:
  ; XREF IN: 0xFFF1301E(Code_Near_Jump), 0xFFF13037(Code_Near_Jump), 0xFFF1303F(Code_Near_Jump)
  FFF13043  7C07              btst    #0, r7
  FFF13045  FCFD0201          bmgeu   #7, 44h+var_43[sp].b
  FFF13049  7C08              btst    #0, r8
  FFF1304B  FCF90201          bmgeu   #6, 44h+var_43[sp].b
  FFF1304F  B705              movu.b  44h+var_28[sp], r5
  FFF13051  7C09              btst    #0, r9
  FFF13053  FCF50201          bmgeu   #5, 44h+var_43[sp].b
  FFF13057  8086              mov.b   r6, 44h+var_42[sp]
  FFF13059  FB6274040000      mov.l   #byte_474, r6  ; XREF OUT: 0x00000474:byte_474
  FFF1305F  E4060F            mov.l   44h+var_44[sp], 3Ch[r6]
  FFF13062  6105              cmp     #0, r5
  FFF13064  2023              beq.b   loc_FFF13087  ; XREF OUT: 0xFFF13087:loc_FFF13087
  FFF13066  05F8BC00          bsr.a   sub_FFF1ED5E  ; XREF OUT: 0xFFF1ED5E:sub_FFF1ED5E
  FFF1306A  6101              cmp     #0, r1
  FFF1306C  201B              beq.b   loc_FFF13087  ; XREF OUT: 0xFFF13087:loc_FFF13087
  FFF1306E  F8020000004C      mov.l   #4C000000h, 44h+var_44[sp]
  FFF13074  05D8DCFF          bsr.a   sub_FFF10D4C  ; XREF OUT: 0xFFF10D4C:sub_FFF10D4C
  FFF13078  B08D              movu.b  44h+var_41[sp], r5
  FFF1307A  64F1              and     #0Fh, r1
  FFF1307C  7625F000          and     #0F0h, r5
  FFF13080  5715              or      r1, r5
  FFF13082  808D              mov.b   r5, 44h+var_41[sp]
  FFF13084  E40610            mov.l   44h+var_44[sp], 40h[r6]
loc_FFF13087:
  ; XREF IN: 0xFFF13064(Code_Near_Jump), 0xFFF1306C(Code_Near_Jump)
  FFF13087  FBF285DA0000      mov.l   #byte_DA85, r15  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF1308D  6606              mov.l   #0, r6
  FFF1308F  F8020000004D      mov.l   #4D000000h, 44h+var_44[sp]
  FFF13095  F4F4              btst    #4, [r15].b
  FFF13097  2073              beq.b   loc_FFF1310A  ; XREF OUT: 0xFFF1310A:loc_FFF1310A
  FFF13099  F4D7              btst    #7, [r13].b
  FFF1309B  216F              bne.b   loc_FFF1310A  ; XREF OUT: 0xFFF1310A:loc_FFF1310A
  FFF1309D  B605              movu.b  44h+var_2C[sp], r5
  FFF1309F  6115              cmp     #1, r5
  FFF130A1  2069              beq.b   loc_FFF1310A  ; XREF OUT: 0xFFF1310A:loc_FFF1310A
  FFF130A3  6165              cmp     #6, r5
  FFF130A5  2065              beq.b   loc_FFF1310A  ; XREF OUT: 0xFFF1310A:loc_FFF1310A
  FFF130A7  FB52B3C20000      mov.l   #byte_C2B3, r5  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF130AD  5854              movu.b  [r5], r4
  FFF130AF  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF130B5  F453              btst    #3, [r5].b
  FFF130B7  210F              bne.b   loc_FFF130C6  ; XREF OUT: 0xFFF130C6:loc_FFF130C6
  FFF130B9  FB52988D0000      mov.l   #byte_8D98, r5  ; XREF OUT: 0x00008D98:byte_8D98
  FFF130BF  F456              btst    #6, [r5].b
  FFF130C1  1D                bne.s   loc_FFF130C6  ; XREF OUT: 0xFFF130C6:loc_FFF130C6
  FFF130C2  6104              cmp     #0, r4
  FFF130C4  213E              bne.b   loc_FFF13102  ; XREF OUT: 0xFFF13102:loc_FFF13102
loc_FFF130C6:
  ; XREF IN: 0xFFF130B7(Code_Near_Jump), 0xFFF130C1(Code_Near_Jump)
  FFF130C6  FB523AAA0000      mov.l   #byte_AA3A, r5  ; XREF OUT: 0x0000AA3A:byte_AA3A
  FFF130CC  F455              btst    #5, [r5].b
  FFF130CE  2134              bne.b   loc_FFF13102  ; XREF OUT: 0xFFF13102:loc_FFF13102
  FFF130D0  FB52988D0000      mov.l   #byte_8D98, r5  ; XREF OUT: 0x00008D98:byte_8D98
  FFF130D6  F456              btst    #6, [r5].b
  FFF130D8  212A              bne.b   loc_FFF13102  ; XREF OUT: 0xFFF13102:loc_FFF13102
  FFF130DA  FB527EDA0000      mov.l   #byte_DA7E, r5  ; XREF OUT: 0x0000DA7E:byte_DA7E
  FFF130E0  F55201            btst    #2, 1[r5].b
  FFF130E3  2010              beq.b   loc_FFF130F3  ; XREF OUT: 0xFFF130F3:loc_FFF130F3
  FFF130E5  FB72B4C20000      mov.l   #byte_C2B4, r7  ; XREF OUT: 0x0000C2B4:byte_C2B4
  FFF130EB  5A754301          movu.b  143h[r7], r5
  FFF130EF  6105              cmp     #0, r5
  FFF130F1  2111              bne.b   loc_FFF13102  ; XREF OUT: 0xFFF13102:loc_FFF13102
loc_FFF130F3:
  ; XREF IN: 0xFFF130E3(Code_Near_Jump)
  FFF130F3  053C5605          bsr.a   sub_FFF6872F  ; XREF OUT: 0xFFF6872F:sub_FFF6872F
  FFF130F7  6101              cmp     #0, r1
  FFF130F9  2011              beq.b   loc_FFF1310A  ; XREF OUT: 0xFFF1310A:loc_FFF1310A
  FFF130FB  05E31403          bsr.a   sub_FFF445DE  ; XREF OUT: 0xFFF445DE:sub_FFF445DE
  FFF130FF  6101              cmp     #0, r1
  FFF13101  11                beq.s   loc_FFF1310A  ; XREF OUT: 0xFFF1310A:loc_FFF1310A
loc_FFF13102:
  ; XREF IN: 0xFFF130C4(Code_Near_Jump), 0xFFF130CE(Code_Near_Jump), 0xFFF130D8(Code_Near_Jump), 0xFFF130F1(Code_Near_Jump)
  FFF13102  FB72B4C20000      mov.l   #byte_C2B4, r7  ; XREF OUT: 0x0000C2B4:byte_C2B4
  FFF13108  5876              movu.b  [r7], r6
loc_FFF1310A:
  ; XREF IN: 0xFFF13097(Code_Near_Jump), 0xFFF1309B(Code_Near_Jump), 0xFFF130A1(Code_Near_Jump), 0xFFF130A5(Code_Near_Jump), 0xFFF130F9(Code_Near_Jump), 0xFFF13101(Code_Near_Jump)
  FFF1310A  808E              mov.b   r6, 44h+var_41[sp]
  FFF1310C  FB6274040000      mov.l   #byte_474, r6  ; XREF OUT: 0x00000474:byte_474
  FFF13112  E40611            mov.l   44h+var_44[sp], 44h[r6]
  FFF13115  590620            movu.b  44h+var_24[sp], r6
  FFF13118  6106              cmp     #0, r6
  FFF1311A  2033              beq.b   loc_FFF1314D  ; XREF OUT: 0xFFF1314D:loc_FFF1314D
  FFF1311C  F5B107            btst    #1, 7[r11].b
  FFF1311F  202E              beq.b   loc_FFF1314D  ; XREF OUT: 0xFFF1314D:loc_FFF1314D
  FFF13121  FBA2CFC00000      mov.l   #byte_C0CF, r10  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF13127  5DA502            movu.w  4[r10], r5
  FFF1312A  F8020000004E      mov.l   #4E000000h, 44h+var_44[sp]
  FFF13130  7254D4FE          add     #-12Ch, r5, r4
  FFF13134  FD748405          div     #5, r4
  FFF13138  B08D              movu.b  44h+var_41[sp], r5
  FFF1313A  7A74              bclr    #7, r4
  FFF1313C  76258000          and     #80h, r5
  FFF13140  5745              or      r4, r5
  FFF13142  808D              mov.b   r5, 44h+var_41[sp]
  FFF13144  FB6274040000      mov.l   #byte_474, r6  ; XREF OUT: 0x00000474:byte_474
  FFF1314A  E40612            mov.l   44h+var_44[sp], 48h[r6]
loc_FFF1314D:
  ; XREF IN: 0xFFF1311A(Code_Near_Jump), 0xFFF1311F(Code_Near_Jump)
  FFF1314D  FB6274040000      mov.l   #byte_474, r6  ; XREF OUT: 0x00000474:byte_474
  FFF13153  F8020000004F      mov.l   #4F000000h, 44h+var_44[sp]
  FFF13159  F56307            btst    #3, 7[r6].b
  FFF1315C  2046              beq.b   loc_FFF131A2  ; XREF OUT: 0xFFF131A2:loc_FFF131A2
  FFF1315E  B404              movu.b  44h+var_34[sp], r4
  FFF13160  FB526982F9FF      mov.l   #unk_FFF98269, r5  ; XREF OUT: 0xFFF98269:unk_FFF98269
  FFF13166  6334              mul     #3, r4
  FFF13168  FEC452            movu.b  [r4, r5], r2
  FFF1316B  FB42E7C20000      mov.l   #byte_C2E7, r4  ; XREF OUT: 0x0000C2E7:byte_C2E7
  FFF13171  FEC245            movu.b  [r2, r4], r5
  FFF13174  B80C              movu.w  44h+var_42[sp], r4
  FFF13176  75251F            and     #1Fh, r5
  FFF13179  77241FFC00        and     #0FC1Fh, r4
  FFF1317E  6C55              shll    #5, r5
  FFF13180  5754              or      r5, r4
  FFF13182  FB52EEC20000      mov.l   #byte_C2EE, r5  ; XREF OUT: 0x0000C2EE:byte_C2EE
  FFF13188  FEC253            movu.b  [r2, r5], r3
  FFF1318B  900C              mov.w   r4, 44h+var_42[sp]
  FFF1318D  755319            cmp     #19h, r3
  FFF13190  1B                bne.s   loc_FFF13193  ; XREF OUT: 0xFFF13193:loc_FFF13193
  FFF13191  6603              mov.l   #0, r3
loc_FFF13193:
  ; XREF IN: 0xFFF13190(Code_Near_Jump)
  FFF13193  B08C              movu.b  44h+var_41[sp], r4
  FFF13195  EF35              mov.l   r3, r5
  FFF13197  7624E000          and     #0E0h, r4
  FFF1319B  75251F            and     #1Fh, r5
  FFF1319E  5754              or      r5, r4
  FFF131A0  808C              mov.b   r4, 44h+var_41[sp]
loc_FFF131A2:
  ; XREF IN: 0xFFF1315C(Code_Near_Jump)
  FFF131A2  FB92C0040000      mov.l   #byte_4C0, r9  ; XREF OUT: 0x000004C0:byte_4C0
  FFF131A8  E009              mov.l   44h+var_44[sp], [r9]
  FFF131AA  6601              mov.l   #0, r1
  FFF131AC  E19001            mov.l   4[r9], 44h+var_44[sp]
  FFF131AF  057B0603          bsr.a   sub_FFF4382A  ; XREF OUT: 0xFFF4382A:sub_FFF4382A
  FFF131B3  F80461            mov.b   #61h, 44h+var_44[sp] ; 'a'
  FFF131B6  6101              cmp     #0, r1
  FFF131B8  3BA201            bne.w   loc_FFF1335A  ; XREF OUT: 0xFFF1335A:loc_FFF1335A
  FFF131BB  FB4234BF0000      mov.l   #byte_BF34, r4  ; XREF OUT: 0x0000BF34:byte_BF34
  FFF131C1  5845              movu.b  [r4], r5
  FFF131C3  6105              cmp     #0, r5
  FFF131C5  10                beq.s   loc_FFF131CD  ; XREF OUT: 0xFFF131CD:loc_FFF131CD
  FFF131C6  B0C5              movu.b  2[r4], r5
  FFF131C8  6105              cmp     #0, r5
  FFF131CA  3B9001            bne.w   loc_FFF1335A  ; XREF OUT: 0xFFF1335A:loc_FFF1335A
loc_FFF131CD:
  ; XREF IN: 0xFFF131C5(Code_Near_Jump)
  FFF131CD  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF131D3  F457              btst    #7, [r5].b
  FFF131D5  3AA100            beq.w   loc_FFF13276  ; XREF OUT: 0xFFF13276:loc_FFF13276
  FFF131D8  B605              movu.b  44h+var_2C[sp], r5
  FFF131DA  6145              cmp     #4, r5
  FFF131DC  3B8101            bne.w   loc_FFF1335D  ; XREF OUT: 0xFFF1335D:loc_FFF1335D
  FFF131DF  7541FF            mov.l   #-1, r1
  FFF131E2  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF131E8  EF12              mov.l   r1, r2
  FFF131EA  660F              mov.l   #0, r15
  FFF131EC  F5570E            btst    #7, 0Eh[r5].b
  FFF131EF  3B6E01            bne.w   loc_FFF1335D  ; XREF OUT: 0xFFF1335D:loc_FFF1335D
  FFF131F2  B453              movu.b  10h[r5], r3
  FFF131F4  6D93              shll    #19h, r3
  FFF131F6  FD9E34            shlr    #1Eh, r3, r4
  FFF131F9  5B44              movu.b  r4, r4
  FFF131FB  6114              cmp     #1, r4
  FFF131FD  1D                bne.s   loc_FFF13202  ; XREF OUT: 0xFFF13202:loc_FFF13202
  FFF131FE  B4D1              movu.b  12h[r5], r1
  FFF13200  2E21              bra.b   loc_FFF13221  ; XREF OUT: 0xFFF13221:loc_FFF13221
loc_FFF13202:
  ; XREF IN: 0xFFF131FD(Code_Near_Jump)
  FFF13202  FD9E34            shlr    #1Eh, r3, r4
  FFF13205  5B44              movu.b  r4, r4
  FFF13207  6124              cmp     #2, r4
  FFF13209  1D                bne.s   loc_FFF1320E  ; XREF OUT: 0xFFF1320E:loc_FFF1320E
  FFF1320A  B4D9              movu.b  13h[r5], r1
  FFF1320C  2E15              bra.b   loc_FFF13221  ; XREF OUT: 0xFFF13221:loc_FFF13221
loc_FFF1320E:
  ; XREF IN: 0xFFF13209(Code_Near_Jump)
  FFF1320E  FD9E34            shlr    #1Eh, r3, r4
  FFF13211  5B44              movu.b  r4, r4
  FFF13213  6134              cmp     #3, r4
  FFF13215  210C              bne.b   loc_FFF13221  ; XREF OUT: 0xFFF13221:loc_FFF13221
  FFF13217  B552              movu.b  14h[r5], r2
  FFF13219  F55711            btst    #7, 11h[r5].b
  FFF1321C  FCDB52            scgeu.l r5
  FFF1321F  EF5F              mov.l   r5, r15
loc_FFF13221:
  ; XREF IN: 0xFFF13200(Code_Near_Jump), 0xFFF1320C(Code_Near_Jump), 0xFFF13215(Code_Near_Jump)
  FFF13221  7551FF            cmp     #-1, r1
  FFF13224  2012              beq.b   loc_FFF13236  ; XREF OUT: 0xFFF13236:loc_FFF13236
  FFF13226  3989F5            bsr.w   sub_FFF127AF  ; XREF OUT: 0xFFF127AF:sub_FFF127AF
  FFF13229  B205              movu.b  44h+var_3C[sp], r5
  FFF1322B  6105              cmp     #0, r5
  FFF1322D  3BF600            bne.w   loc_FFF13323  ; XREF OUT: 0xFFF13323:loc_FFF13323
  FFF13230  F16401            bset    #4, 1[r6].b
  FFF13233  38F000            bra.w   loc_FFF13323  ; XREF OUT: 0xFFF13323:loc_FFF13323
loc_FFF13236:
  ; XREF IN: 0xFFF13224(Code_Near_Jump)
  FFF13236  5B22              movu.b  r2, r2
  FFF13238  7552FF            cmp     #-1, r2
  FFF1323B  3A2201            beq.w   loc_FFF1335D  ; XREF OUT: 0xFFF1335D:loc_FFF1335D
  FFF1323E  FB42848D0000      mov.l   #byte_8D84, r4  ; XREF OUT: 0x00008D84:byte_8D84
  FFF13244  5845              movu.b  [r4], r5
  FFF13246  6105              cmp     #0, r5
  FFF13248  3B1501            bne.w   loc_FFF1335D  ; XREF OUT: 0xFFF1335D:loc_FFF1335D
  FFF1324B  FB527C86F8FF      mov.l   #unk_FFF8867C, r5  ; XREF OUT: 0xFFF8867C:unk_FFF8867C
  FFF13251  FED253            movu.w  [r2, r5], r3
  FFF13254  B205              movu.b  44h+var_3C[sp], r5
  FFF13256  6105              cmp     #0, r5
  FFF13258  1C                bne.s   loc_FFF1325C  ; XREF OUT: 0xFFF1325C:loc_FFF1325C
  FFF13259  F16301            bset    #3, 1[r6].b
loc_FFF1325C:
  ; XREF IN: 0xFFF13258(Code_Near_Jump)
  FFF1325C  7C0F              btst    #0, r15
  FFF1325E  FCE50202          bmgeu   #1, 44h+var_42[sp].b
  FFF13262  B80D              movu.w  44h+var_42[sp], r5
  FFF13264  EF34              mov.l   r3, r4
  FFF13266  772500FE00        and     #0FE00h, r5
  FFF1326B  7624FF01          and     #1FFh, r4
  FFF1326F  5745              or      r4, r5
  FFF13271  900D              mov.w   r5, 44h+var_42[sp]
  FFF13273  38EA00            bra.w   loc_FFF1335D  ; XREF OUT: 0xFFF1335D:loc_FFF1335D
loc_FFF13276:
  ; XREF IN: 0xFFF131D5(Code_Near_Jump)
  FFF13276  B505              movu.b  44h+var_30[sp], r5
  FFF13278  6145              cmp     #4, r5
  FFF1327A  3BE300            bne.w   loc_FFF1335D  ; XREF OUT: 0xFFF1335D:loc_FFF1335D
  FFF1327D  FB42AC080000      mov.l   #byte_8AC, r4  ; XREF OUT: 0x000008AC:byte_8AC
  FFF13283  59454D            movu.b  4Dh[r4], r5
  FFF13286  7541FF            mov.l   #-1, r1
  FFF13289  EF12              mov.l   r1, r2
  FFF1328B  660F              mov.l   #0, r15
  FFF1328D  6105              cmp     #0, r5
  FFF1328F  3BCE00            bne.w   loc_FFF1335D  ; XREF OUT: 0xFFF1335D:loc_FFF1335D
  FFF13292  FB828A8D0000      mov.l   #byte_8D8A, r8  ; XREF OUT: 0x00008D8A:byte_8D8A
  FFF13298  598703            movu.b  3[r8], r7
  FFF1329B  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF132A1  6107              cmp     #0, r7
  FFF132A3  2021              beq.b   loc_FFF132C4  ; XREF OUT: 0xFFF132C4:loc_FFF132C4
  FFF132A5  B25C              movu.b  9[r5], r4
  FFF132A7  6D94              shll    #19h, r4
  FFF132A9  FD9E45            shlr    #1Eh, r4, r5
  FFF132AC  5B55              movu.b  r5, r5
  FFF132AE  6125              cmp     #2, r5
  FFF132B0  1D                bne.s   loc_FFF132B5  ; XREF OUT: 0xFFF132B5:loc_FFF132B5
  FFF132B1  6681              mov.l   #8, r1
  FFF132B3  2E5F              bra.b   loc_FFF13312  ; XREF OUT: 0xFFF13312:loc_FFF13312
loc_FFF132B5:
  ; XREF IN: 0xFFF132B0(Code_Near_Jump)
  FFF132B5  FD9E45            shlr    #1Eh, r4, r5
  FFF132B8  5B55              movu.b  r5, r5
  FFF132BA  6135              cmp     #3, r5
  FFF132BC  2151              bne.b   loc_FFF1330D  ; XREF OUT: 0xFFF1330D:loc_FFF1330D
  FFF132BE  6602              mov.l   #0, r2
  FFF132C0  EF2F              mov.l   r2, r15
  FFF132C2  2E4B              bra.b   loc_FFF1330D  ; XREF OUT: 0xFFF1330D:loc_FFF1330D
loc_FFF132C4:
  ; XREF IN: 0xFFF132A3(Code_Near_Jump)
  FFF132C4  F55707            btst    #7, 7[r5].b
  FFF132C7  2146              bne.b   loc_FFF1330D  ; XREF OUT: 0xFFF1330D:loc_FFF1330D
  FFF132C9  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF132CF  F54232            btst    #2, 32h[r4].b
  FFF132D2  2018              beq.b   loc_FFF132EA  ; XREF OUT: 0xFFF132EA:loc_FFF132EA
  FFF132D4  594532            movu.b  32h[r4], r5
  FFF132D7  FB4202C10000      mov.l   #byte_C102, r4  ; XREF OUT: 0x0000C102:byte_C102
  FFF132DD  6435              and     #3, r5
  FFF132DF  6125              cmp     #2, r5
  FFF132E1  15                beq.s   loc_FFF132E6  ; XREF OUT: 0xFFF132E6:loc_FFF132E6
  FFF132E2  5841              movu.b  [r4], r1
  FFF132E4  2E29              bra.b   loc_FFF1330D  ; XREF OUT: 0xFFF1330D:loc_FFF1330D
loc_FFF132E6:
  ; XREF IN: 0xFFF132E1(Code_Near_Jump)
  FFF132E6  5842              movu.b  [r4], r2
  FFF132E8  2E25              bra.b   loc_FFF1330D  ; XREF OUT: 0xFFF1330D:loc_FFF1330D
loc_FFF132EA:
  ; XREF IN: 0xFFF132D2(Code_Near_Jump)
  FFF132EA  B25B              movu.b  9[r5], r3
  FFF132EC  6D93              shll    #19h, r3
  FFF132EE  FD9E34            shlr    #1Eh, r3, r4
  FFF132F1  5B44              movu.b  r4, r4
  FFF132F3  6124              cmp     #2, r4
  FFF132F5  1D                bne.s   loc_FFF132FA  ; XREF OUT: 0xFFF132FA:loc_FFF132FA
  FFF132F6  B351              movu.b  0Ch[r5], r1
  FFF132F8  2E15              bra.b   loc_FFF1330D  ; XREF OUT: 0xFFF1330D:loc_FFF1330D
loc_FFF132FA:
  ; XREF IN: 0xFFF132F5(Code_Near_Jump)
  FFF132FA  FD9E34            shlr    #1Eh, r3, r4
  FFF132FD  5B44              movu.b  r4, r4
  FFF132FF  6134              cmp     #3, r4
  FFF13301  210C              bne.b   loc_FFF1330D  ; XREF OUT: 0xFFF1330D:loc_FFF1330D
  FFF13303  B35A              movu.b  0Dh[r5], r2
  FFF13305  F55009            btst    #0, 9[r5].b
  FFF13308  FCDB52            scgeu.l r5
  FFF1330B  EF5F              mov.l   r5, r15
loc_FFF1330D:
  ; XREF IN: 0xFFF132BC(Code_Near_Jump), 0xFFF132C2(Code_Near_Jump), 0xFFF132C7(Code_Near_Jump), 0xFFF132E4(Code_Near_Jump), 0xFFF132E8(Code_Near_Jump), 0xFFF132F8(Code_Near_Jump), 0xFFF13301(Code_Near_Jump)
  FFF1330D  7551FF            cmp     #-1, r1
  FFF13310  2017              beq.b   loc_FFF13327  ; XREF OUT: 0xFFF13327:loc_FFF13327
loc_FFF13312:
  ; XREF IN: 0xFFF132B3(Code_Near_Jump)
  FFF13312  399DF4            bsr.w   sub_FFF127AF  ; XREF OUT: 0xFFF127AF:sub_FFF127AF
  FFF13315  B305              movu.b  44h+var_38[sp], r5
  FFF13317  6105              cmp     #0, r5
  FFF13319  1A                bne.s   loc_FFF13323  ; XREF OUT: 0xFFF13323:loc_FFF13323
  FFF1331A  598503            movu.b  3[r8], r5
  FFF1331D  6105              cmp     #0, r5
  FFF1331F  1C                bne.s   loc_FFF13323  ; XREF OUT: 0xFFF13323:loc_FFF13323
  FFF13320  F16201            bset    #2, 1[r6].b
loc_FFF13323:
  ; XREF IN: 0xFFF1322D(Code_Near_Jump), 0xFFF13233(Code_Near_Jump), 0xFFF13319(Code_Near_Jump), 0xFFF1331F(Code_Near_Jump)
  FFF13323  8009              mov.b   r1, 44h+var_43[sp]
  FFF13325  2E38              bra.b   loc_FFF1335D  ; XREF OUT: 0xFFF1335D:loc_FFF1335D
loc_FFF13327:
  ; XREF IN: 0xFFF13310(Code_Near_Jump)
  FFF13327  5B22              movu.b  r2, r2
  FFF13329  7552FF            cmp     #-1, r2
  FFF1332C  2031              beq.b   loc_FFF1335D  ; XREF OUT: 0xFFF1335D:loc_FFF1335D
  FFF1332E  FB527C86F8FF      mov.l   #unk_FFF8867C, r5  ; XREF OUT: 0xFFF8867C:unk_FFF8867C
  FFF13334  FED253            movu.w  [r2, r5], r3
  FFF13337  B305              movu.b  44h+var_38[sp], r5
  FFF13339  6105              cmp     #0, r5
  FFF1333B  1F                bne.s   loc_FFF13342  ; XREF OUT: 0xFFF13342:loc_FFF13342
  FFF1333C  6107              cmp     #0, r7
  FFF1333E  1C                bne.s   loc_FFF13342  ; XREF OUT: 0xFFF13342:loc_FFF13342
  FFF1333F  F16101            bset    #1, 1[r6].b
loc_FFF13342:
  ; XREF IN: 0xFFF1333B(Code_Near_Jump), 0xFFF1333E(Code_Near_Jump)
  FFF13342  7C0F              btst    #0, r15
  FFF13344  FCE50202          bmgeu   #1, 44h+var_42[sp].b
  FFF13348  B80C              movu.w  44h+var_42[sp], r4
  FFF1334A  EF35              mov.l   r3, r5
  FFF1334C  772400FE00        and     #0FE00h, r4
  FFF13351  7625FF01          and     #1FFh, r5
  FFF13355  5754              or      r5, r4
  FFF13357  900C              mov.w   r4, 44h+var_42[sp]
  FFF13359  0C                bra.s   loc_FFF1335D  ; XREF OUT: 0xFFF1335D:loc_FFF1335D
loc_FFF1335A:
  ; XREF IN: 0xFFF131B8(Code_Near_Jump), 0xFFF131CA(Code_Near_Jump)
  FFF1335A  3C0134            mov.b   #34h, 44h+var_43[sp] ; '4'
loc_FFF1335D:
  ; XREF IN: 0xFFF131DC(Code_Near_Jump), 0xFFF131EF(Code_Near_Jump), 0xFFF1323B(Code_Near_Jump), 0xFFF13248(Code_Near_Jump), 0xFFF13273(Code_Near_Jump), 0xFFF1327A(Code_Near_Jump), 0xFFF1328F(Code_Near_Jump), 0xFFF13325(Code_Near_Jump), ... (+2)
  FFF1335D  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF13363  E40901            mov.l   44h+var_44[sp], 4[r9]
  FFF13366  F80200000062      mov.l   #62000000h, 44h+var_44[sp]
  FFF1336C  F5570E            btst    #7, 0Eh[r5].b
  FFF1336F  2168              bne.b   loc_FFF133D7  ; XREF OUT: 0xFFF133D7:loc_FFF133D7
  FFF13371  B605              movu.b  44h+var_2C[sp], r5
  FFF13373  6145              cmp     #4, r5
  FFF13375  15                beq.s   loc_FFF1337A  ; XREF OUT: 0xFFF1337A:loc_FFF1337A
  FFF13376  6155              cmp     #5, r5
  FFF13378  215F              bne.b   loc_FFF133D7  ; XREF OUT: 0xFFF133D7:loc_FFF133D7
loc_FFF1337A:
  ; XREF IN: 0xFFF13375(Code_Near_Jump)
  FFF1337A  FB52988D0000      mov.l   #byte_8D98, r5  ; XREF OUT: 0x00008D98:byte_8D98
  FFF13380  F456              btst    #6, [r5].b
  FFF13382  2055              beq.b   loc_FFF133D7  ; XREF OUT: 0xFFF133D7:loc_FFF133D7
  FFF13384  F455              btst    #5, [r5].b
  FFF13386  2051              beq.b   loc_FFF133D7  ; XREF OUT: 0xFFF133D7:loc_FFF133D7
  FFF13388  FB52978D0000      mov.l   #byte_8D97, r5  ; XREF OUT: 0x00008D97:byte_8D97
  FFF1338E  5854              movu.b  [r5], r4
  FFF13390  6603              mov.l   #0, r3
  FFF13392  6612              mov.l   #1, r2
  FFF13394  755430            cmp     #30h, r4 ; '0'
  FFF13397  290C              blt.b   loc_FFF133A3  ; XREF OUT: 0xFFF133A3:loc_FFF133A3
  FFF13399  755439            cmp     #39h, r4 ; '9'
  FFF1339C  2A07              bgt.b   loc_FFF133A3  ; XREF OUT: 0xFFF133A3:loc_FFF133A3
  FFF1339E  7143D0            add     #-30h, r4, r3
  FFF133A1  2E22              bra.b   loc_FFF133C3  ; XREF OUT: 0xFFF133C3:loc_FFF133C3
loc_FFF133A3:
  ; XREF IN: 0xFFF13397(Code_Near_Jump), 0xFFF1339C(Code_Near_Jump)
  FFF133A3  755441            cmp     #41h, r4 ; 'A'
  FFF133A6  290D              blt.b   loc_FFF133B3  ; XREF OUT: 0xFFF133B3:loc_FFF133B3
  FFF133A8  755444            cmp     #44h, r4 ; 'D'
  FFF133AB  2A08              bgt.b   loc_FFF133B3  ; XREF OUT: 0xFFF133B3:loc_FFF133B3
  FFF133AD  7243C900          add     #0C9h, r4, r3
  FFF133B1  2E12              bra.b   loc_FFF133C3  ; XREF OUT: 0xFFF133C3:loc_FFF133C3
loc_FFF133B3:
  ; XREF IN: 0xFFF133A6(Code_Near_Jump), 0xFFF133AB(Code_Near_Jump)
  FFF133B3  75542A            cmp     #2Ah, r4 ; '*'
  FFF133B6  1C                bne.s   loc_FFF133BA  ; XREF OUT: 0xFFF133BA:loc_FFF133BA
  FFF133B7  66E3              mov.l   #0Eh, r3
  FFF133B9  0A                bra.s   loc_FFF133C3  ; XREF OUT: 0xFFF133C3:loc_FFF133C3
loc_FFF133BA:
  ; XREF IN: 0xFFF133B6(Code_Near_Jump)
  FFF133BA  755423            cmp     #23h, r4 ; '#'
  FFF133BD  1C                bne.s   loc_FFF133C1  ; XREF OUT: 0xFFF133C1:loc_FFF133C1
  FFF133BE  66F3              mov.l   #0Fh, r3
  FFF133C0  0B                bra.s   loc_FFF133C3  ; XREF OUT: 0xFFF133C3:loc_FFF133C3
loc_FFF133C1:
  ; XREF IN: 0xFFF133BD(Code_Near_Jump)
  FFF133C1  6602              mov.l   #0, r2
loc_FFF133C3:
  ; XREF IN: 0xFFF133A1(Code_Near_Jump), 0xFFF133B1(Code_Near_Jump), 0xFFF133B9(Code_Near_Jump), 0xFFF133C0(Code_Near_Jump)
  FFF133C3  B08C              movu.b  44h+var_41[sp], r4
  FFF133C5  EF35              mov.l   r3, r5
  FFF133C7  7624F000          and     #0F0h, r4
  FFF133CB  64F5              and     #0Fh, r5
  FFF133CD  5754              or      r5, r4
  FFF133CF  808C              mov.b   r4, 44h+var_41[sp]
  FFF133D1  7C02              btst    #0, r2
  FFF133D3  FCF10203          bmgeu   #4, 44h+var_41[sp].b
loc_FFF133D7:
  ; XREF IN: 0xFFF1336F(Code_Near_Jump), 0xFFF13378(Code_Near_Jump), 0xFFF13382(Code_Near_Jump), 0xFFF13386(Code_Near_Jump)
  FFF133D7  E40902            mov.l   44h+var_44[sp], 8[r9]
  FFF133DA  710024            add     #24h, sp, sp ; '$'
  FFF133DD  6F6D              popm    r6-r13
  FFF133DF  2E43              bra.b   sub_FFF13422  ; XREF OUT: 0xFFF13422:sub_FFF13422
