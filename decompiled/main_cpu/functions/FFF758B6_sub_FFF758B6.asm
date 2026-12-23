; ============================================================================
; Function: sub_FFF758B6
; Address:  0xFFF758B6 - 0xFFF759B2 (size=252 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF7A894 (sub_FFF7A894) [Code_Near_Call]
;   -> 0xFFF7A897 (sub_FFF7A897) [Code_Near_Call]
; ============================================================================

sub_FFF758B6:
  ; XREF IN: 0xFFF87E0C(Data_Offset)
  FFF758B6  6E6C              pushm   r6-r12
  FFF758B8  7200F0FD          add     #-210h, sp, sp
  FFF758BC  EF19              mov.l   r1, r9
  FFF758BE  6A81              shar    #8, r1
  FFF758C0  EF4C              mov.l   r4, r12
  FFF758C2  5B14              movu.b  r1, r4
  FFF758C4  EF3A              mov.l   r3, r10
  FFF758C6  FB32207FF8FF      mov.l   #byte_FFF87F20, r3; BE32 data -> 0xFFF9F9FC  ; XREF OUT: 0xFFF87F20:byte_FFF87F20
  FFF758CC  FDC345            shll    #3, r4, r5
  FFF758CF  EF28              mov.l   r2, r8
  FFF758D1  4B53              add     r5, r3
  FFF758D3  6104              cmp     #0, r4
  FFF758D5  2805              bge.b   loc_FFF758DA  ; XREF OUT: 0xFFF758DA:loc_FFF758DA
  FFF758D7  38D400            bra.w   loc_FFF759AB  ; XREF OUT: 0xFFF759AB:loc_FFF759AB
loc_FFF758DA:
  ; XREF IN: 0xFFF758D5(Code_Near_Jump)
  FFF758DA  FB22307FF8FF      mov.l   #unk_FFF87F30, r2  ; XREF OUT: 0xFFF87F30:unk_FFF87F30
  FFF758E0  068424            cmp     [r2].l, r4
  FFF758E3  2905              blt.b   loc_FFF758E8  ; XREF OUT: 0xFFF758E8:loc_FFF758E8
  FFF758E5  38C600            bra.w   loc_FFF759AB  ; XREF OUT: 0xFFF759AB:loc_FFF759AB
loc_FFF758E8:
  ; XREF IN: 0xFFF758E3(Code_Near_Jump)
  FFF758E8  ED3B01            mov.l   4[r3], r11
  FFF758EB  610B              cmp     #0, r11
  FFF758ED  3ABE00            beq.w   loc_FFF759AB  ; XREF OUT: 0xFFF759AB:loc_FFF759AB
  FFF758F0  6108              cmp     #0, r8
  FFF758F2  2123              bne.b   loc_FFF75915  ; XREF OUT: 0xFFF75915:loc_FFF75915
  FFF758F4  ECBF              mov.l   [r11], r15
  FFF758F6  7EA0              push.l  sp
  FFF758F8  710508            add     #214h+var_20C, sp, r5
  FFF758FB  7EA5              push.l  r5
  FFF758FD  710410            add     #218h+var_208, sp, r4
  FFF75900  710314            add     #218h+var_204, sp, r3
  FFF75903  6602              mov.l   #0, r2
  FFF75905  EF91              mov.l   r9, r1
  FFF75907  7F1F              jsr     r15
  FFF75909  6280              add     #8, sp
  FFF7590B  711600            add     #0, r1, r6
  FFF7590E  2805              bge.b   loc_FFF75913  ; XREF OUT: 0xFFF75913:loc_FFF75913
  FFF75910  389600            bra.w   loc_FFF759A6  ; XREF OUT: 0xFFF759A6:loc_FFF759A6
loc_FFF75913:
  ; XREF IN: 0xFFF7590E(Code_Near_Jump)
  FFF75913  2E0F              bra.b   loc_FFF75922  ; XREF OUT: 0xFFF75922:loc_FFF75922
loc_FFF75915:
  ; XREF IN: 0xFFF758F2(Code_Near_Jump)
  FFF75915  E5800E03          mov.l   38h[r8], 210h+var_204[sp]
  FFF75919  E5801002          mov.l   40h[r8], 210h+var_208[sp]
  FFF7591D  598544            movu.b  44h[r8], r5
  FFF75920  E305              mov.l   r5, 210h+var_210[sp]
loc_FFF75922:
  ; XREF IN: 0xFFF75913(Code_Near_Jump)
  FFF75922  6614              mov.l   #1, r4
  FFF75924  EC05              mov.l   210h+var_210[sp], r5
  FFF75926  EF46              mov.l   r4, r6
  FFF75928  FD6256            shll    r5, r6
  FFF7592B  76060002          cmp     #200h, r6
  FFF7592F  2513              bleu.b  loc_FFF75942  ; XREF OUT: 0xFFF75942:loc_FFF75942
  FFF75931  EF61              mov.l   r6, r1
  FFF75933  05614F00          bsr.a   sub_FFF7A894  ; XREF OUT: 0xFFF7A894:sub_FFF7A894
  FFF75937  711700            add     #0, r1, r7
  FFF7593A  210F              bne.b   loc_FFF75949  ; XREF OUT: 0xFFF75949:loc_FFF75949
  FFF7593C  FB6AFCB9          mov.l   #-4604h, r6
  FFF75940  2E5A              bra.b   loc_FFF7599A  ; XREF OUT: 0xFFF7599A:loc_FFF7599A
loc_FFF75942:
  ; XREF IN: 0xFFF7592F(Code_Near_Jump)
  FFF75942  710710            add     #210h+var_200, sp, r7
  FFF75945  FB6A0002          mov.l   #200h, r6
loc_FFF75949:
  ; XREF IN: 0xFFF7593A(Code_Near_Jump)
  FFF75949  EC05              mov.l   210h+var_210[sp], r5
  FFF7594B  FD6156            shar    r5, r6
  FFF7594E  EDB502            mov.l   8[r11], r5
  FFF75951  7EA6              push.l  r6
  FFF75953  A901              mov.l   214h+var_204[sp], r1
  FFF75955  A88B              mov.l   214h+var_208[sp], r3
  FFF75957  EF92              mov.l   r9, r2
  FFF75959  EF74              mov.l   r7, r4
  FFF7595B  7F15              jsr     r5
  FFF7595D  6240              add     #4, sp
  FFF7595F  4761              cmp     r6, r1
  FFF75961  17                beq.s   loc_FFF75968  ; XREF OUT: 0xFFF75968:loc_FFF75968
  FFF75962  FB6AFFB9          mov.l   #-4601h, r6
  FFF75966  2E28              bra.b   loc_FFF7598E  ; XREF OUT: 0xFFF7598E:loc_FFF7598E
loc_FFF75968:
  ; XREF IN: 0xFFF75961(Code_Near_Jump)
  FFF75968  B5F5              movu.b  16h[r7], r5
  FFF7596A  6105              cmp     #0, r5
  FFF7596C  210E              bne.b   loc_FFF7597A  ; XREF OUT: 0xFFF7597A:loc_FFF7597A
  FFF7596E  B5FD              movu.b  17h[r7], r5
  FFF75970  6105              cmp     #0, r5
  FFF75972  18                bne.s   loc_FFF7597A  ; XREF OUT: 0xFFF7597A:loc_FFF7597A
  FFF75973  717247            add     #47h, r7, r2 ; 'G'
  FFF75976  717643            add     #43h, r7, r6 ; 'C'
  FFF75979  0F                bra.s   loc_FFF75980  ; XREF OUT: 0xFFF75980:loc_FFF75980
loc_FFF7597A:
  ; XREF IN: 0xFFF7596C(Code_Near_Jump), 0xFFF75972(Code_Near_Jump)
  FFF7597A  71722B            add     #2Bh, r7, r2 ; '+'
  FFF7597D  717627            add     #27h, r7, r6 ; '''
loc_FFF75980:
  ; XREF IN: 0xFFF75979(Code_Near_Jump)
  FFF75980  66B3              mov.l   #0Bh, r3
  FFF75982  EFA1              mov.l   r10, r1
  FFF75984  7F8F              smovf
  FFF75986  F9A40B00          mov.b   #0, 0Bh[r10]
  FFF7598A  E06C              mov.l   [r6], [r12]
  FFF7598C  66B6              mov.l   #0Bh, r6
loc_FFF7598E:
  ; XREF IN: 0xFFF75966(Code_Near_Jump)
  FFF7598E  710510            add     #210h+var_200, sp, r5
  FFF75991  4757              cmp     r5, r7
  FFF75993  17                beq.s   loc_FFF7599A  ; XREF OUT: 0xFFF7599A:loc_FFF7599A
  FFF75994  EF71              mov.l   r7, r1
  FFF75996  05014F00          bsr.a   sub_FFF7A897  ; XREF OUT: 0xFFF7A897:sub_FFF7A897
loc_FFF7599A:
  ; XREF IN: 0xFFF75940(Code_Near_Jump), 0xFFF75993(Code_Near_Jump)
  FFF7599A  6108              cmp     #0, r8
  FFF7599C  1A                bne.s   loc_FFF759A6  ; XREF OUT: 0xFFF759A6:loc_FFF759A6
  FFF7599D  EDB501            mov.l   4[r11], r5
  FFF759A0  A889              mov.l   210h+var_204[sp], r1
  FFF759A2  EF92              mov.l   r9, r2
  FFF759A4  7F15              jsr     r5
loc_FFF759A6:
  ; XREF IN: 0xFFF75910(Code_Near_Jump), 0xFFF7599C(Code_Near_Jump)
  FFF759A6  EF61              mov.l   r6, r1
  FFF759A8  3F6C8B            rtsd    #22Ch, r6-r12
loc_FFF759AB:
  ; XREF IN: 0xFFF758D7(Code_Near_Jump), 0xFFF758E5(Code_Near_Jump), 0xFFF758ED(Code_Near_Jump)
  FFF759AB  FB1AFAB9          mov.l   #-4606h, r1
  FFF759AF  3F6C8B            rtsd    #22Ch, r6-r12
