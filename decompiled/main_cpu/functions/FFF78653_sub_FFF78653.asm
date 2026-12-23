; ============================================================================
; Function: sub_FFF78653
; Address:  0xFFF78653 - 0xFFF78782 (size=303 bytes, chunks=1)
; Callers (8):
;   <- 0xFFF60EA9 (sub_FFF60E76) [Code_Near_Call]
;   <- 0xFFF61089 (sub_FFF61071) [Code_Near_Call]
;   <- 0xFFF79B4F (sub_FFF79B1D) [Code_Near_Call]
;   <- 0xFFF79BF4 (sub_FFF79B1D) [Code_Near_Call]
;   <- 0xFFF79C01 (sub_FFF79B1D) [Code_Near_Call]
;   <- 0xFFF7A646 (sub_FFF7A63D) [Code_Near_Call]
;   <- 0xFFF7A66E (sub_FFF7A668) [Code_Near_Call]
;   <- 0xFFF7A679 (sub_FFF7A668) [Code_Near_Call]
; Callees (11):
;   -> 0xFFF77E01 (sub_FFF77E01) [Code_Near_Call]
;   -> 0xFFF7A535 (sub_FFF7A535) [Code_Near_Call]
;   -> 0xFFF78068 (sub_FFF78068) [Code_Near_Call]
;   -> 0xFFF77FA9 (sub_FFF77FA9) [Code_Near_Call]
;   -> 0xFFF77D5A (sub_FFF77D5A) [Code_Near_Call]
;   -> 0xFFF76D44 (sub_FFF76D44) [Code_Near_Call]
;   -> 0xFFF77686 (sub_FFF77686) [Code_Near_Call]
;   -> 0xFFF77CE9 (sub_FFF77CE9) [Code_Near_Call]
;   -> 0xFFF77628 (sub_FFF77628) [Code_Near_Call]
;   -> 0xFFF78099 (sub_FFF78099) [Code_Near_Call]
;   -> 0xFFF7A54B (sub_FFF7A54B) [Code_Near_Call]
; ============================================================================

sub_FFF78653:
  ; XREF IN: 0xFFF60EA9(Code_Near_Call), 0xFFF61089(Code_Near_Call), 0xFFF79B4F(Code_Near_Call), 0xFFF79BF4(Code_Near_Call), 0xFFF79C01(Code_Near_Call), 0xFFF7A646(Code_Near_Call), 0xFFF7A66E(Code_Near_Call), 0xFFF7A679(Code_Near_Call)
  FFF78653  6E6B              pushm   r6-r11
  FFF78655  6040              sub     #4, sp
  FFF78657  FB52EC2B0000      mov.l   #byte_2BEC, r5  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF7865D  EF29              mov.l   r2, r9
  FFF7865F  EC5B              mov.l   [r5], r11
  FFF78661  39A0F7            bsr.w   sub_FFF77E01  ; XREF OUT: 0xFFF77E01:sub_FFF77E01
  FFF78664  711A00            add     #0, r1, r10
  FFF78667  2805              bge.b   loc_FFF7866C  ; XREF OUT: 0xFFF7866C:loc_FFF7866C
  FFF78669  381401            bra.w   loc_FFF7877D  ; XREF OUT: 0xFFF7877D:loc_FFF7877D
loc_FFF7866C:
  ; XREF IN: 0xFFF78667(Code_Near_Jump)
  FFF7866C  ECB1              mov.l   [r11], r1
  FFF7866E  05C71E00          bsr.a   sub_FFF7A535  ; XREF OUT: 0xFFF7A535:sub_FFF7A535
  FFF78672  6611              mov.l   #1, r1
  FFF78674  39F4F9            bsr.w   sub_FFF78068  ; XREF OUT: 0xFFF78068:sub_FFF78068
  FFF78677  711600            add     #0, r1, r6
  FFF7867A  3BF800            bne.w   loc_FFF78772  ; XREF OUT: 0xFFF78772:loc_FFF78772
  FFF7867D  EDB103            mov.l   0Ch[r11], r1
  FFF78680  EFA2              mov.l   r10, r2
  FFF78682  3927F9            bsr.w   sub_FFF77FA9  ; XREF OUT: 0xFFF77FA9:sub_FFF77FA9
  FFF78685  711700            add     #0, r1, r7
  FFF78688  18                bne.s   loc_FFF78690  ; XREF OUT: 0xFFF78690:loc_FFF78690
  FFF78689  FB6AFAB9          mov.l   #-4606h, r6
  FFF7868D  38E200            bra.w   loc_FFF7876F  ; XREF OUT: 0xFFF7876F:loc_FFF7876F
loc_FFF78690:
  ; XREF IN: 0xFFF78688(Code_Near_Jump)
  FFF78690  A8F5              mov.l   8[r7], r5
  FFF78692  6105              cmp     #0, r5
  FFF78694  2B09              ble.b   loc_FFF7869D  ; XREF OUT: 0xFFF7869D:loc_FFF7869D
  FFF78696  FB6AF5B9          mov.l   #-460Bh, r6
  FFF7869A  38D500            bra.w   loc_FFF7876F  ; XREF OUT: 0xFFF7876F:loc_FFF7876F
loc_FFF7869D:
  ; XREF IN: 0xFFF78694(Code_Near_Jump)
  FFF7869D  EF98              mov.l   r9, r8
  FFF7869F  6418              and     #1, r8
  FFF786A1  200C              beq.b   loc_FFF786AD  ; XREF OUT: 0xFFF786AD:loc_FFF786AD
  FFF786A3  EFA1              mov.l   r10, r1
  FFF786A5  39B5F6            bsr.w   sub_FFF77D5A  ; XREF OUT: 0xFFF77D5A:sub_FFF77D5A
  FFF786A8  EFA1              mov.l   r10, r1
  FFF786AA  399AE6            bsr.w   sub_FFF76D44  ; XREF OUT: 0xFFF76D44:sub_FFF76D44
loc_FFF786AD:
  ; XREF IN: 0xFFF786A1(Code_Near_Jump)
  FFF786AD  EFA1              mov.l   r10, r1
  FFF786AF  39D7EF            bsr.w   sub_FFF77686  ; XREF OUT: 0xFFF77686:sub_FFF77686
  FFF786B2  711600            add     #0, r1, r6
  FFF786B5  3BBA00            bne.w   loc_FFF7876F  ; XREF OUT: 0xFFF7876F:loc_FFF7876F
  FFF786B8  6612              mov.l   #1, r2
  FFF786BA  6108              cmp     #0, r8
  FFF786BC  13                beq.s   loc_FFF786BF  ; XREF OUT: 0xFFF786BF:loc_FFF786BF
  FFF786BD  6622              mov.l   #2, r2
loc_FFF786BF:
  ; XREF IN: 0xFFF786BC(Code_Near_Jump)
  FFF786BF  EFA1              mov.l   r10, r1
  FFF786C1  3928F6            bsr.w   sub_FFF77CE9  ; XREF OUT: 0xFFF77CE9:sub_FFF77CE9
  FFF786C4  711600            add     #0, r1, r6
  FFF786C7  3BA800            bne.w   loc_FFF7876F  ; XREF OUT: 0xFFF7876F:loc_FFF7876F
  FFF786CA  A975              mov.l   10h[r7], r5
  FFF786CC  7AF9              bclr    #0Fh, r9
  FFF786CE  A8D4              mov.l   8[r5], r4
  FFF786D0  EF92              mov.l   r9, r2
  FFF786D2  EF71              mov.l   r7, r1
  FFF786D4  7F14              jsr     r4
  FFF786D6  711600            add     #0, r1, r6
  FFF786D9  3B9600            bne.w   loc_FFF7876F  ; XREF OUT: 0xFFF7876F:loc_FFF7876F
  FFF786DC  6622              mov.l   #2, r2
  FFF786DE  EFA1              mov.l   r10, r1
  FFF786E0  3909F6            bsr.w   sub_FFF77CE9  ; XREF OUT: 0xFFF77CE9:sub_FFF77CE9
  FFF786E3  FDA8A5            shar    #8, r10, r5
  FFF786E6  5B55              movu.b  r5, r5
  FFF786E8  FB92207FF8FF      mov.l   #byte_FFF87F20, r9; BE32 data -> 0xFFF9F9FC  ; XREF OUT: 0xFFF87F20:byte_FFF87F20
  FFF786EE  6C35              shll    #3, r5
  FFF786F0  4B59              add     r5, r9
  FFF786F2  ED9501            mov.l   4[r9], r5
  FFF786F5  ABF1              mov.l   38h[r7], r1
  FFF786F7  A85C              mov.l   4[r5], r4
  FFF786F9  EFA2              mov.l   r10, r2
  FFF786FB  7F14              jsr     r4
  FFF786FD  AB79              mov.l   34h[r7], r1
  FFF786FF  6101              cmp     #0, r1
  FFF78701  2025              beq.b   loc_FFF78726  ; XREF OUT: 0xFFF78726:loc_FFF78726
  FFF78703  F11D03            bclr    #5, 3[r1].b
  FFF78706  AB79              mov.l   34h[r7], r1
  FFF78708  6602              mov.l   #0, r2
  FFF7870A  ED180D            mov.l   34h[r1], r8
  FFF7870D  391BEF            bsr.w   sub_FFF77628  ; XREF OUT: 0xFFF77628:sub_FFF77628
  FFF78710  A9FC              mov.l   1Ch[r7], r4
  FFF78712  AA75              mov.l   20h[r7], r5
  FFF78714  6104              cmp     #0, r4
  FFF78716  17                beq.s   loc_FFF7871D  ; XREF OUT: 0xFFF7871D:loc_FFF7871D
  FFF78717  A245              mov.l   r5, 20h[r4]
  FFF78719  A9FC              mov.l   1Ch[r7], r4
  FFF7871B  AA75              mov.l   20h[r7], r5
loc_FFF7871D:
  ; XREF IN: 0xFFF78716(Code_Near_Jump)
  FFF7871D  6105              cmp     #0, r5
  FFF7871F  211B              bne.b   loc_FFF7873A  ; XREF OUT: 0xFFF7873A:loc_FFF7873A
  FFF78721  E78406            mov.l   r4, 18h[r8]
  FFF78724  2E18              bra.b   loc_FFF7873C  ; XREF OUT: 0xFFF7873C:loc_FFF7873C
loc_FFF78726:
  ; XREF IN: 0xFFF78701(Code_Near_Jump)
  FFF78726  A9FC              mov.l   1Ch[r7], r4
  FFF78728  AA75              mov.l   20h[r7], r5
  FFF7872A  6104              cmp     #0, r4
  FFF7872C  17                beq.s   loc_FFF78733  ; XREF OUT: 0xFFF78733:loc_FFF78733
  FFF7872D  A245              mov.l   r5, 20h[r4]
  FFF7872F  A9FC              mov.l   1Ch[r7], r4
  FFF78731  AA75              mov.l   20h[r7], r5
loc_FFF78733:
  ; XREF IN: 0xFFF7872C(Code_Near_Jump)
  FFF78733  6105              cmp     #0, r5
  FFF78735  1D                bne.s   loc_FFF7873A  ; XREF OUT: 0xFFF7873A:loc_FFF7873A
  FFF78736  E7B403            mov.l   r4, 0Ch[r11]
  FFF78739  0B                bra.s   loc_FFF7873C  ; XREF OUT: 0xFFF7873C:loc_FFF7873C
loc_FFF7873A:
  ; XREF IN: 0xFFF7871F(Code_Near_Jump), 0xFFF78735(Code_Near_Jump)
  FFF7873A  A1DC              mov.l   r4, 1Ch[r5]
loc_FFF7873C:
  ; XREF IN: 0xFFF78724(Code_Near_Jump), 0xFFF78739(Code_Near_Jump)
  FFF7873C  3E7700            mov.l   #0, 1Ch[r7]
  FFF7873F  3E7800            mov.l   #0, 20h[r7]
  FFF78742  0685B704          cmp     10h[r11].l, r7
  FFF78746  1D                bne.s   loc_FFF7874B  ; XREF OUT: 0xFFF7874B:loc_FFF7874B
  FFF78747  F9B60400          mov.l   #0, 10h[r11]
loc_FFF7874B:
  ; XREF IN: 0xFFF78746(Code_Near_Jump)
  FFF7874B  3D7200            mov.w   #0, 4[r7]
  FFF7874E  E5B70207          mov.l   8[r11], 1Ch[r7]
  FFF78752  E7B702            mov.l   r7, 8[r11]
  FFF78755  ED9401            mov.l   4[r9], r4
  FFF78758  A945              mov.l   10h[r4], r5
  FFF7875A  6105              cmp     #0, r5
  FFF7875C  2013              beq.b   loc_FFF7876F  ; XREF OUT: 0xFFF7876F:loc_FFF7876F
  FFF7875E  F80601            mov.l   #1, 4+var_4[sp]
  FFF78761  A945              mov.l   10h[r4], r5
  FFF78763  EF03              mov.l   sp, r3
  FFF78765  FB2204000240      mov.l   #40020004h, r2
  FFF7876B  EFA1              mov.l   r10, r1
  FFF7876D  7F15              jsr     r5
loc_FFF7876F:
  ; XREF IN: 0xFFF7868D(Code_Near_Jump), 0xFFF7869A(Code_Near_Jump), 0xFFF786B5(Code_Near_Jump), 0xFFF786C7(Code_Near_Jump), 0xFFF786D9(Code_Near_Jump), 0xFFF7875C(Code_Near_Jump)
  FFF7876F  392AF9            bsr.w   sub_FFF78099  ; XREF OUT: 0xFFF78099:sub_FFF78099
loc_FFF78772:
  ; XREF IN: 0xFFF7867A(Code_Near_Jump)
  FFF78772  ECB1              mov.l   [r11], r1
  FFF78774  05D71D00          bsr.a   sub_FFF7A54B  ; XREF OUT: 0xFFF7A54B:sub_FFF7A54B
  FFF78778  EF61              mov.l   r6, r1
  FFF7877A  3F6B07            rtsd    #1Ch, r6-r11
loc_FFF7877D:
  ; XREF IN: 0xFFF78669(Code_Near_Jump)
  FFF7877D  EFA1              mov.l   r10, r1
  FFF7877F  3F6B07            rtsd    #1Ch, r6-r11
