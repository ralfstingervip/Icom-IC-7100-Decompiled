; ============================================================================
; Function: sub_FFF38DB3
; Address:  0xFFF38DB3 - 0xFFF38DBA (size=337 bytes, chunks=2)
; Callees (17):
;   -> 0xFFF2DE2F (sub_FFF2DE2F) [Code_Near_Call]
;   -> 0xFFF2B301 (sub_FFF2B301) [Code_Near_Call]
;   -> 0xFFF2BE08 (sub_FFF2BE08) [Code_Near_Call]
;   -> 0xFFF2DEE2 (sub_FFF2DEE2) [Code_Near_Call]
;   -> 0xFFF2CF83 (sub_FFF2CF83) [Code_Near_Call]
;   -> 0xFFF2D01A (sub_FFF2D01A) [Code_Near_Call]
;   -> 0xFFF2D617 (sub_FFF2D617) [Code_Near_Call]
;   -> 0xFFF2D6C1 (sub_FFF2D6C1) [Code_Near_Call]
;   -> 0xFFF168A2 (sub_FFF168A2) [Code_Near_Call]
;   -> 0xFFF55CF4 (sub_FFF55CF4) [Code_Near_Call]
;   -> 0xFFF3BA87 (sub_FFF3BA87) [Code_Near_Call]
;   -> 0xFFF316AD (sub_FFF316AD) [Code_Near_Call]
;   -> 0xFFF2BC7E (sub_FFF2BC7E) [Code_Near_Call]
;   -> 0xFFF3BE25 (sub_FFF3BE25) [Code_Near_Call]
;   -> 0xFFF2B7B5 (sub_FFF2B7B5) [Code_Near_Call]
;   -> 0xFFF2B8AD (sub_FFF2B8AD) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF38DB3..0xFFF38DBA ---
sub_FFF38DB3:
  ; XREF IN: 0xFFF38DBE(Data_Offset)
  FFF38DB3  392BE6            bsr.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
  FFF38DB6  044457FF          bra.a   loc_FFF2E4FA  ; XREF OUT: 0xFFF2E4FA:loc_FFF2E4FA
; --- Chunk 0xFFF2E4FA..0xFFF2E644 ---
loc_FFF2E4FA:
  ; XREF IN: 0xFFF38DB6(Code_Near_Jump)
  FFF2E4FA  6E69              pushm   r6-r9
  FFF2E4FC  7100EC            add     #-14h, sp, sp
  FFF2E4FF  F909040401        mov.w   #104h, 24h+var_1C[sp]
  FFF2E504  3D02AD            mov.w   #-53h, 24h+var_20[sp]
  FFF2E507  F80542            mov.w   #42h, 24h+var_24[sp] ; 'B'
  FFF2E50A  EF03              mov.l   sp, r3
  FFF2E50C  710204            add     #24h+var_20, sp, r2
  FFF2E50F  710108            add     #24h+var_1C, sp, r1
  FFF2E512  391DF9            bsr.w   sub_FFF2DE2F  ; XREF OUT: 0xFFF2DE2F:sub_FFF2DE2F
  FFF2E515  B903              movu.w  24h+var_1C[sp], r3
  FFF2E517  76030401          cmp     #104h, r3
  FFF2E51B  203D              beq.b   loc_FFF2E558  ; XREF OUT: 0xFFF2E558:loc_FFF2E558
  FFF2E51D  FB721C1DF8FF      mov.l   #unk_FFF81D1C, r7  ; XREF OUT: 0xFFF81D1C:unk_FFF81D1C
  FFF2E523  FDC534            shll    #5, r3, r4
  FFF2E526  717518            add     #18h, r7, r5
  FFF2E529  FEC456            movu.b  [r4, r5], r6
  FFF2E52C  717719            add     #19h, r7, r7
  FFF2E52F  EF38              mov.l   r3, r8
  FFF2E531  6609              mov.l   #0, r9
loc_FFF2E533:
  ; XREF IN: 0xFFF2E556(Code_Near_Jump)
  FFF2E533  4769              cmp     r6, r9
  FFF2E535  2905              blt.b   loc_FFF2E53A  ; XREF OUT: 0xFFF2E53A:loc_FFF2E53A
  FFF2E537  38B400            bra.w   loc_FFF2E5EB  ; XREF OUT: 0xFFF2E5EB:loc_FFF2E5EB
loc_FFF2E53A:
  ; XREF IN: 0xFFF2E535(Code_Near_Jump)
  FFF2E53A  FEC475            movu.b  [r4, r7], r5
  FFF2E53D  4759              cmp     r5, r9
  FFF2E53F  2115              bne.b   loc_FFF2E554  ; XREF OUT: 0xFFF2E554:loc_FFF2E554
  FFF2E541  6602              mov.l   #0, r2
  FFF2E543  5F81              movu.w  r8, r1
  FFF2E545  39BCCD            bsr.w   sub_FFF2B301  ; XREF OUT: 0xFFF2B301:sub_FFF2B301
  FFF2E548  5F81              movu.w  r8, r1
  FFF2E54A  6218              add     #1, r8
  FFF2E54C  5F88              movu.w  r8, r8
  FFF2E54E  39BAD8            bsr.w   sub_FFF2BE08  ; XREF OUT: 0xFFF2BE08:sub_FFF2BE08
  FFF2E551  FDC584            shll    #5, r8, r4
loc_FFF2E554:
  ; XREF IN: 0xFFF2E53F(Code_Near_Jump)
  FFF2E554  6219              add     #1, r9
  FFF2E556  2EDD              bra.b   loc_FFF2E533  ; XREF OUT: 0xFFF2E533:loc_FFF2E533
loc_FFF2E558:
  ; XREF IN: 0xFFF2E51B(Code_Near_Jump)
  FFF2E558  B881              movu.w  24h+var_20[sp], r1
  FFF2E55A  7551AD            cmp     #-53h, r1
  FFF2E55D  3A8E00            beq.w   loc_FFF2E5EB  ; XREF OUT: 0xFFF2E5EB:loc_FFF2E5EB
  FFF2E560  71030C            add     #24h+var_18, sp, r3
  FFF2E563  6602              mov.l   #0, r2
  FFF2E565  397DF9            bsr.w   sub_FFF2DEE2  ; XREF OUT: 0xFFF2DEE2:sub_FFF2DEE2
  FFF2E568  B301              movu.b  24h+var_18[sp], r1
  FFF2E56A  755111            cmp     #11h, r1
  FFF2E56D  205F              beq.b   loc_FFF2E5CC  ; XREF OUT: 0xFFF2E5CC:loc_FFF2E5CC
  FFF2E56F  3914EA            bsr.w   sub_FFF2CF83  ; XREF OUT: 0xFFF2CF83:sub_FFF2CF83
  FFF2E572  B301              movu.b  24h+var_18[sp], r1
  FFF2E574  39A6EA            bsr.w   sub_FFF2D01A  ; XREF OUT: 0xFFF2D01A:sub_FFF2D01A
  FFF2E577  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2E57D  B94D              movu.w  0Ah[r4], r5
  FFF2E57F  7555C5            cmp     #-3Bh, r5
  FFF2E582  2120              bne.b   loc_FFF2E5A2  ; XREF OUT: 0xFFF2E5A2:loc_FFF2E5A2
  FFF2E584  3993F0            bsr.w   sub_FFF2D617  ; XREF OUT: 0xFFF2D617:sub_FFF2D617
  FFF2E587  FB4252B10000      mov.l   #byte_B152, r4  ; XREF OUT: 0x0000B152:byte_B152
  FFF2E58D  5844              movu.b  [r4], r4
  FFF2E58F  FB52605BF8FF      mov.l   #unk_FFF85B60, r5  ; XREF OUT: 0xFFF85B60:unk_FFF85B60
  FFF2E595  751424            mul     #24h, r4 ; '$'
  FFF2E598  4B45              add     r4, r5
  FFF2E59A  6603              mov.l   #0, r3
  FFF2E59C  EC51              mov.l   [r5], r1
  FFF2E59E  EF32              mov.l   r3, r2
  FFF2E5A0  2E26              bra.b   loc_FFF2E5C6  ; XREF OUT: 0xFFF2E5C6:loc_FFF2E5C6
loc_FFF2E5A2:
  ; XREF IN: 0xFFF2E582(Code_Near_Jump)
  FFF2E5A2  7555C6            cmp     #-3Ah, r5
  FFF2E5A5  2146              bne.b   loc_FFF2E5EB  ; XREF OUT: 0xFFF2E5EB:loc_FFF2E5EB
  FFF2E5A7  710110            add     #24h+var_14, sp, r1
  FFF2E5AA  3917F1            bsr.w   sub_FFF2D6C1  ; XREF OUT: 0xFFF2D6C1:sub_FFF2D6C1
  FFF2E5AD  FB4252B10000      mov.l   #byte_B152, r4  ; XREF OUT: 0x0000B152:byte_B152
  FFF2E5B3  5844              movu.b  [r4], r4
  FFF2E5B5  FB52605BF8FF      mov.l   #unk_FFF85B60, r5  ; XREF OUT: 0xFFF85B60:unk_FFF85B60
  FFF2E5BB  751424            mul     #24h, r4 ; '$'
  FFF2E5BE  4B45              add     r4, r5
  FFF2E5C0  EC51              mov.l   [r5], r1
  FFF2E5C2  6602              mov.l   #0, r2
  FFF2E5C4  B403              movu.b  24h+var_14[sp], r3
loc_FFF2E5C6:
  ; XREF IN: 0xFFF2E5A0(Code_Near_Jump)
  FFF2E5C6  05DC82FE          bsr.a   sub_FFF168A2  ; XREF OUT: 0xFFF168A2:sub_FFF168A2
  FFF2E5CA  2E21              bra.b   loc_FFF2E5EB  ; XREF OUT: 0xFFF2E5EB:loc_FFF2E5EB
loc_FFF2E5CC:
  ; XREF IN: 0xFFF2E56D(Code_Near_Jump)
  FFF2E5CC  B885              movu.w  24h+var_20[sp], r5
  FFF2E5CE  75555B            cmp     #5Bh, r5 ; '['
  FFF2E5D1  211A              bne.b   loc_FFF2E5EB  ; XREF OUT: 0xFFF2E5EB:loc_FFF2E5EB
  FFF2E5D3  05217702          bsr.a   sub_FFF55CF4  ; XREF OUT: 0xFFF55CF4:sub_FFF55CF4
  FFF2E5D7  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2E5DD  B94D              movu.w  0Ah[r4], r5
  FFF2E5DF  75555B            cmp     #5Bh, r5 ; '['
  FFF2E5E2  1E                bne.s   loc_FFF2E5E8  ; XREF OUT: 0xFFF2E5E8:loc_FFF2E5E8
  FFF2E5E3  05A4D400          bsr.a   sub_FFF3BA87  ; XREF OUT: 0xFFF3BA87:sub_FFF3BA87
  FFF2E5E7  0C                bra.s   loc_FFF2E5EB  ; XREF OUT: 0xFFF2E5EB:loc_FFF2E5EB
loc_FFF2E5E8:
  ; XREF IN: 0xFFF2E5E2(Code_Near_Jump)
  FFF2E5E8  39C530            bsr.w   sub_FFF316AD  ; XREF OUT: 0xFFF316AD:sub_FFF316AD
loc_FFF2E5EB:
  ; XREF IN: 0xFFF2E537(Code_Near_Jump), 0xFFF2E55D(Code_Near_Jump), 0xFFF2E5A5(Code_Near_Jump), 0xFFF2E5CA(Code_Near_Jump), 0xFFF2E5D1(Code_Near_Jump), 0xFFF2E5E7(Code_Near_Jump)
  FFF2E5EB  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2E5F1  B949              movu.w  0Ah[r4], r1
  FFF2E5F3  755126            cmp     #26h, r1 ; '&'
  FFF2E5F6  2130              bne.b   loc_FFF2E626  ; XREF OUT: 0xFFF2E626:loc_FFF2E626
  FFF2E5F8  6602              mov.l   #0, r2
  FFF2E5FA  EF21              mov.l   r2, r1
  FFF2E5FC  3982D6            bsr.w   sub_FFF2BC7E  ; XREF OUT: 0xFFF2BC7E:sub_FFF2BC7E
  FFF2E5FF  B902              movu.w  24h+var_1C[sp], r2
  FFF2E601  7552A8            cmp     #-58h, r2
  FFF2E604  293D              blt.b   loc_FFF2E641  ; XREF OUT: 0xFFF2E641:loc_FFF2E641
  FFF2E606  7552AB            cmp     #-55h, r2
  FFF2E609  2A38              bgt.b   loc_FFF2E641  ; XREF OUT: 0xFFF2E641:loc_FFF2E641
  FFF2E60B  722558FF          add     #-0A8h, r2, r5
  FFF2E60F  5B55              movu.b  r5, r5
  FFF2E611  FB42ABC30000      mov.l   #byte_C3AB, r4  ; XREF OUT: 0x0000C3AB:byte_C3AB
  FFF2E617  6C15              shll    #1, r5
  FFF2E619  FB3254B10000      mov.l   #byte_B154, r3  ; XREF OUT: 0x0000B154:byte_B154
  FFF2E61F  4B54              add     r5, r4
  FFF2E621  D043              mov.w   [r4], [r3]
  FFF2E623  3F6909            rtsd    #24h, r6-r9 ; '$'
loc_FFF2E626:
  ; XREF IN: 0xFFF2E5F6(Code_Near_Jump)
  FFF2E626  05FFD700          bsr.a   sub_FFF3BE25  ; XREF OUT: 0xFFF3BE25:sub_FFF3BE25
  FFF2E62A  6111              cmp     #1, r1
  FFF2E62C  2115              bne.b   loc_FFF2E641  ; XREF OUT: 0xFFF2E641:loc_FFF2E641
  FFF2E62E  FB52A8360000      mov.l   #byte_36A8, r5  ; XREF OUT: 0x000036A8:byte_36A8
  FFF2E634  B159              movu.b  5[r5], r1
  FFF2E636  397FD1            bsr.w   sub_FFF2B7B5  ; XREF OUT: 0xFFF2B7B5:sub_FFF2B7B5
  FFF2E639  6101              cmp     #0, r1
  FFF2E63B  16                beq.s   loc_FFF2E641  ; XREF OUT: 0xFFF2E641:loc_FFF2E641
  FFF2E63C  6601              mov.l   #0, r1
  FFF2E63E  396FD2            bsr.w   sub_FFF2B8AD  ; XREF OUT: 0xFFF2B8AD:sub_FFF2B8AD
loc_FFF2E641:
  ; XREF IN: 0xFFF2E604(Code_Near_Jump), 0xFFF2E609(Code_Near_Jump), 0xFFF2E62C(Code_Near_Jump), 0xFFF2E63B(Code_Near_Jump)
  FFF2E641  3F6909            rtsd    #24h, r6-r9 ; '$'
