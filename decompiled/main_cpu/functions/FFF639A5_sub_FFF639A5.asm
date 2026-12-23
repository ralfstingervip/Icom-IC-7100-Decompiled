; ============================================================================
; Function: sub_FFF639A5
; Address:  0xFFF639A5 - 0xFFF63AAA (size=261 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF63F84 (sub_FFF63E27) [Code_Near_Call]
;   <- 0xFFF64071 (sub_FFF64029) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF77F19 (sub_FFF77F19) [Code_Near_Call]
;   -> 0xFFF1AEBA (sub_FFF1AEBA) [Code_Near_Call]
;   -> 0xFFF62DB2 (sub_FFF62DB2) [Code_Near_Call]
;   -> 0xFFF62F91 (sub_FFF62F91) [Code_Near_Call]
;   -> 0xFFF61E2D (sub_FFF61E2D) [Code_Near_Call]
;   -> 0xFFF62F9E (sub_FFF62F9E) [Code_Near_Call]
;   -> 0xFFF62F32 (sub_FFF62F32) [Code_Near_Call]
; ============================================================================

sub_FFF639A5:
  ; XREF IN: 0xFFF63F84(Code_Near_Call), 0xFFF64071(Code_Near_Call)
  FFF639A5  6E6B              pushm   r6-r11
  FFF639A7  720008FF          add     #-0F8h, sp, sp
  FFF639AB  FBA2AB160100      mov.l   #byte_116AB, r10  ; XREF OUT: 0x000116AB:byte_116AB
  FFF639B1  E30A              mov.l   r10, 0F8h+var_F8[sp]
  FFF639B3  EF28              mov.l   r2, r8
  FFF639B5  EF19              mov.l   r1, r9
  FFF639B7  FB62BF180100      mov.l   #byte_118BF, r6  ; XREF OUT: 0x000118BF:byte_118BF
loc_FFF639BD:
  ; XREF IN: 0xFFF639CA(Code_Near_Jump)
  FFF639BD  754314            mov.l   #14h, r3
  FFF639C0  EF01              mov.l   sp, r1
  FFF639C2  EF62              mov.l   r6, r2
  FFF639C4  05554501          bsr.a   sub_FFF77F19  ; XREF OUT: 0xFFF77F19:sub_FFF77F19
  FFF639C8  6111              cmp     #1, r1
  FFF639CA  21F3              bne.b   loc_FFF639BD  ; XREF OUT: 0xFFF639BD:loc_FFF639BD
  FFF639CC  FBB20D1A0100      mov.l   #byte_11A0D, r11  ; XREF OUT: 0x00011A0D:byte_11A0D
  FFF639D2  58B5              movu.b  [r11], r5
  FFF639D4  6105              cmp     #0, r5
  FFF639D6  15                beq.s   loc_FFF639DB  ; XREF OUT: 0xFFF639DB:loc_FFF639DB
  FFF639D7  6135              cmp     #3, r5
  FFF639D9  215D              bne.b   loc_FFF63A36  ; XREF OUT: 0xFFF63A36:loc_FFF63A36
loc_FFF639DB:
  ; XREF IN: 0xFFF639D6(Code_Near_Jump)
  FFF639DB  716209            add     #9, r6, r2
  FFF639DE  710104            add     #0F8h+var_F4, sp, r1
  FFF639E1  6663              mov.l   #6, r3
  FFF639E3  05D774FB          bsr.a   sub_FFF1AEBA  ; XREF OUT: 0xFFF1AEBA:sub_FFF1AEBA
  FFF639E7  A80F              mov.l   0F8h+var_F4[sp], r7
  FFF639E9  FB421C78F8FF      mov.l   #unk_FFF8781C, r4  ; XREF OUT: 0xFFF8781C:unk_FFF8781C
  FFF639EF  6887              shlr    #8, r7
  FFF639F1  A945              mov.l   10h[r4], r5
  FFF639F3  A00F              mov.l   r7, 0F8h+var_F4[sp]
  FFF639F5  EC53              mov.l   [r5], r3
  FFF639F7  6601              mov.l   #0, r1
  FFF639F9  ED4F0E            mov.l   38h[r4], r15
  FFF639FC  6013              sub     #1, r3
loc_FFF639FE:
  ; XREF IN: 0xFFF63A2F(Code_Near_Jump), 0xFFF63A34(Code_Near_Jump)
  FFF639FE  DF11              mov.w   r1, r1
  FFF63A00  DF33              mov.w   r3, r3
  FFF63A02  4731              cmp     r3, r1
  FFF63A04  2A32              bgt.b   loc_FFF63A36  ; XREF OUT: 0xFFF63A36:loc_FFF63A36
  FFF63A06  FF2413            add     r1, r3, r4
  FFF63A09  FD748402          div     #2, r4
  FFF63A0D  DF44              mov.w   r4, r4
  FFF63A0F  FDC342            shll    #3, r4, r2
  FFF63A12  4BF2              add     r15, r2
  FFF63A14  A82D              mov.l   4[r2], r5
  FFF63A16  4775              cmp     r7, r5
  FFF63A18  2110              bne.b   loc_FFF63A28  ; XREF OUT: 0xFFF63A28:loc_FFF63A28
  FFF63A1A  EC25              mov.l   [r2], r5
  FFF63A1C  EFA1              mov.l   r10, r1
  FFF63A1E  E30A              mov.l   r10, 0F8h+var_F8[sp]
  FFF63A20  7EA5              push.l  r5
  FFF63A22  EF62              mov.l   r6, r2
  FFF63A24  6604              mov.l   #0, r4
  FFF63A26  2E1C              bra.b   loc_FFF63A42  ; XREF OUT: 0xFFF63A42:loc_FFF63A42
loc_FFF63A28:
  ; XREF IN: 0xFFF63A18(Code_Near_Jump)
  FFF63A28  4775              cmp     r7, r5
  FFF63A2A  2207              bgeu.b  loc_FFF63A31  ; XREF OUT: 0xFFF63A31:loc_FFF63A31
  FFF63A2C  714101            add     #1, r4, r1
  FFF63A2F  2ECF              bra.b   loc_FFF639FE  ; XREF OUT: 0xFFF639FE:loc_FFF639FE
loc_FFF63A31:
  ; XREF IN: 0xFFF63A2A(Code_Near_Jump)
  FFF63A31  7143FF            add     #-1, r4, r3
  FFF63A34  2ECA              bra.b   loc_FFF639FE  ; XREF OUT: 0xFFF639FE:loc_FFF639FE
loc_FFF63A36:
  ; XREF IN: 0xFFF639D9(Code_Near_Jump), 0xFFF63A04(Code_Near_Jump)
  FFF63A36  6605              mov.l   #0, r5
  FFF63A38  EFA1              mov.l   r10, r1
  FFF63A3A  E30A              mov.l   r10, 0F8h+var_F8[sp]
  FFF63A3C  7EA5              push.l  r5
  FFF63A3E  EF62              mov.l   r6, r2
  FFF63A40  6614              mov.l   #1, r4
loc_FFF63A42:
  ; XREF IN: 0xFFF63A26(Code_Near_Jump)
  FFF63A42  EF93              mov.l   r9, r3
  FFF63A44  396EF3            bsr.w   sub_FFF62DB2  ; XREF OUT: 0xFFF62DB2:sub_FFF62DB2
  FFF63A47  6240              add     #4, sp
  FFF63A49  6101              cmp     #0, r1
  FFF63A4B  215C              bne.b   loc_FFF63AA7  ; XREF OUT: 0xFFF63AA7:loc_FFF63AA7
  FFF63A4D  710108            add     #0F8h+var_F0, sp, r1
  FFF63A50  3941F5            bsr.w   sub_FFF62F91  ; XREF OUT: 0xFFF62F91:sub_FFF62F91
  FFF63A53  EF15              mov.l   r1, r5
  FFF63A55  E381              mov.l   r1, [r8]
  FFF63A57  710108            add     #0F8h+var_F0, sp, r1
  FFF63A5A  4B51              add     r5, r1
  FFF63A5C  39D1E3            bsr.w   sub_FFF61E2D  ; XREF OUT: 0xFFF61E2D:sub_FFF61E2D
  FFF63A5F  EC85              mov.l   [r8], r5
  FFF63A61  4B15              add     r1, r5
  FFF63A63  710108            add     #0F8h+var_F0, sp, r1
  FFF63A66  E385              mov.l   r5, [r8]
  FFF63A68  4B51              add     r5, r1
  FFF63A6A  3934F5            bsr.w   sub_FFF62F9E  ; XREF OUT: 0xFFF62F9E:sub_FFF62F9E
  FFF63A6D  EC83              mov.l   [r8], r3
  FFF63A6F  710208            add     #0F8h+var_F0, sp, r2
  FFF63A72  4B13              add     r1, r3
  FFF63A74  E383              mov.l   r3, [r8]
  FFF63A76  EC91              mov.l   [r9], r1
  FFF63A78  39BAF4            bsr.w   sub_FFF62F32  ; XREF OUT: 0xFFF62F32:sub_FFF62F32
  FFF63A7B  FB421C78F8FF      mov.l   #unk_FFF8781C, r4  ; XREF OUT: 0xFFF8781C:unk_FFF8781C
  FFF63A81  AA4D              mov.l   24h[r4], r5
  FFF63A83  F9542C00          mov.b   #0, 2Ch[r5]
  FFF63A87  58B5              movu.b  [r11], r5
  FFF63A89  6125              cmp     #2, r5
  FFF63A8B  211C              bne.b   loc_FFF63AA7  ; XREF OUT: 0xFFF63AA7:loc_FFF63AA7
  FFF63A8D  6101              cmp     #0, r1
  FFF63A8F  2118              bne.b   loc_FFF63AA7  ; XREF OUT: 0xFFF63AA7:loc_FFF63AA7
  FFF63A91  FB52461C0100      mov.l   #byte_11C46, r5  ; XREF OUT: 0x00011C46:byte_11C46
  FFF63A97  5855              movu.b  [r5], r5
  FFF63A99  FB22A8170000      mov.l   #byte_17A8, r2  ; XREF OUT: 0x000017A8:byte_17A8
  FFF63A9F  751518            mul     #18h, r5
  FFF63AA2  6614              mov.l   #1, r4
  FFF63AA4  FE0524            mov.b   r4, [r5, r2]
loc_FFF63AA7:
  ; XREF IN: 0xFFF63A4B(Code_Near_Jump), 0xFFF63A8B(Code_Near_Jump), 0xFFF63A8F(Code_Near_Jump)
  FFF63AA7  3F6B44            rtsd    #110h, r6-r11
