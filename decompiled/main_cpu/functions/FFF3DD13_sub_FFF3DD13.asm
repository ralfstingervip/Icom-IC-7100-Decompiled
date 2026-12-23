; ============================================================================
; Function: sub_FFF3DD13
; Address:  0xFFF3DD13 - 0xFFF3DDF2 (size=223 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF292D3 (sub_FFF292D1) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF3DEA8 (sub_FFF3DEA8) [Code_Near_Call]
;   -> 0xFFF40486 (sub_FFF40486) [Code_Near_Call]
;   -> 0xFFF02812 (sub_FFF02812) [Code_Near_Call]
;   -> 0xFFF292F5 (sub_FFF292F5) [Code_Near_Call]
;   -> 0xFFF3E140 (sub_FFF3E140) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9EDEB: '001000'
; ============================================================================

sub_FFF3DD13:
  ; XREF IN: 0xFFF292D3(Code_Near_Call)
  FFF3DD13  6E67              pushm   r6-r7
  FFF3DD15  6080              sub     #8, sp
  FFF3DD17  FB5283D90000      mov.l   #byte_D983, r5  ; XREF OUT: 0x0000D983:byte_D983
  FFF3DD1D  F052              bset    #2, [r5].b
  FFF3DD1F  F053              bset    #3, [r5].b
  FFF3DD21  398701            bsr.w   sub_FFF3DEA8  ; XREF OUT: 0xFFF3DEA8:sub_FFF3DEA8
  FFF3DD24  FB1A0078          mov.l   #7800h, r1
  FFF3DD28  055E2700          bsr.a   sub_FFF40486  ; XREF OUT: 0xFFF40486:sub_FFF40486
  FFF3DD2C  FB7E11C008        mov.l   #byte_8C011, r7  ; XREF OUT: 0x0008C011:byte_8C011
  FFF3DD31  6606              mov.l   #0, r6
loc_FFF3DD33:
  ; XREF IN: 0xFFF3DD42(Code_Near_Jump)
  FFF3DD33  F57640            btst    #6, 40h[r7].b
  FFF3DD36  210E              bne.b   loc_FFF3DD44  ; XREF OUT: 0xFFF3DD44:loc_FFF3DD44
  FFF3DD38  FB5E007008        mov.l   #ICU_IR_BASE, r5  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF3DD3D  F5507A            btst    #0, 7Ah[r5].b
  FFF3DD40  211E              bne.b   loc_FFF3DD5E  ; XREF OUT: 0xFFF3DD5E:loc_FFF3DD5E
  FFF3DD42  2EF1              bra.b   loc_FFF3DD33  ; XREF OUT: 0xFFF3DD33:loc_FFF3DD33
loc_FFF3DD44:
  ; XREF IN: 0xFFF3DD36(Code_Near_Jump)
  FFF3DD44  FB1A0078          mov.l   #7800h, r1
  FFF3DD48  F17D20            bclr    #5, 20h[r7].b
  FFF3DD4B  053B2700          bsr.a   sub_FFF40486  ; XREF OUT: 0xFFF40486:sub_FFF40486
loc_FFF3DD4F:
  ; XREF IN: 0xFFF3DD5C(Code_Near_Jump)
  FFF3DD4F  F57640            btst    #6, 40h[r7].b
  FFF3DD52  2010              beq.b   loc_FFF3DD62  ; XREF OUT: 0xFFF3DD62:loc_FFF3DD62
  FFF3DD54  FB5E007008        mov.l   #ICU_IR_BASE, r5  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF3DD59  F5507A            btst    #0, 7Ah[r5].b
  FFF3DD5C  20F3              beq.b   loc_FFF3DD4F  ; XREF OUT: 0xFFF3DD4F:loc_FFF3DD4F
loc_FFF3DD5E:
  ; XREF IN: 0xFFF3DD40(Code_Near_Jump)
  FFF3DD5E  6616              mov.l   #1, r6
  FFF3DD60  2E40              bra.b   loc_FFF3DDA0  ; XREF OUT: 0xFFF3DDA0:loc_FFF3DDA0
loc_FFF3DD62:
  ; XREF IN: 0xFFF3DD52(Code_Near_Jump)
  FFF3DD62  7541FC            mov.l   #-4, r1
  FFF3DD65  05AD4AFC          bsr.a   sub_FFF02812  ; XREF OUT: 0xFFF02812:sub_FFF02812
  FFF3DD69  FB4271D90000      mov.l   #byte_D971, r4  ; XREF OUT: 0x0000D971:byte_D971
  FFF3DD6F  FB5262D90000      mov.l   #byte_D962, r5  ; XREF OUT: 0x0000D962:byte_D962
  FFF3DD75  4354              sub     r5, r4
  FFF3DD77  5B41              movu.b  r4, r1
  FFF3DD79  05994AFC          bsr.a   sub_FFF02812  ; XREF OUT: 0xFFF02812:sub_FFF02812
  FFF3DD7D  FB4271D90000      mov.l   #byte_D971, r4  ; XREF OUT: 0x0000D971:byte_D971
  FFF3DD83  5841              movu.b  [r4], r1
  FFF3DD85  058D4AFC          bsr.a   sub_FFF02812  ; XREF OUT: 0xFFF02812:sub_FFF02812
  FFF3DD89  7541FE            mov.l   #-2, r1
  FFF3DD8C  05864AFC          bsr.a   sub_FFF02812  ; XREF OUT: 0xFFF02812:sub_FFF02812
  FFF3DD90  FB124BD90000      mov.l   #byte_D94B, r1  ; XREF OUT: 0x0000D94B:byte_D94B
  FFF3DD96  FB22EBEDF9FF      mov.l   #a001000, r2; "001000"  ; XREF OUT: 0xFFF9EDEB:a001000
  FFF3DD9C  6663              mov.l   #6, r3
  FFF3DD9E  7F8F              smovf
loc_FFF3DDA0:
  ; XREF IN: 0xFFF3DD60(Code_Near_Jump)
  FFF3DDA0  F17220            bset    #2, 20h[r7].b
  FFF3DDA3  FB4283D90000      mov.l   #byte_D983, r4  ; XREF OUT: 0x0000D983:byte_D983
  FFF3DDA9  F17520            bset    #5, 20h[r7].b
  FFF3DDAC  F84400            mov.b   #0, [r4]
  FFF3DDAF  FB1A000C          mov.l   #0C00h, r1
  FFF3DDB3  05D32600          bsr.a   sub_FFF40486  ; XREF OUT: 0xFFF40486:sub_FFF40486
  FFF3DDB7  EF01              mov.l   sp, r1
  FFF3DDB9  053CB5FE          bsr.a   sub_FFF292F5  ; XREF OUT: 0xFFF292F5:sub_FFF292F5
  FFF3DDBD  E40001            mov.l   8+var_8[sp], 8+var_4[sp]
  FFF3DDC0  FB5241D90000      mov.l   #byte_D941, r5  ; XREF OUT: 0x0000D941:byte_D941
  FFF3DDC6  C10507            mov.b   8+var_1[sp], [r5]
  FFF3DDC9  C5050601          mov.b   8+var_2[sp], 1[r5]
  FFF3DDCD  C5050502          mov.b   8+var_3[sp], 2[r5]
  FFF3DDD1  C5050403          mov.b   8+var_4[sp], 3[r5]
loc_FFF3DDD5:
  ; XREF IN: 0xFFF3DDE2(Code_Near_Jump)
  FFF3DDD5  F57140            btst    #1, 40h[r7].b
  FFF3DDD8  200E              beq.b   loc_FFF3DDE6  ; XREF OUT: 0xFFF3DDE6:loc_FFF3DDE6
  FFF3DDDA  FB5E007008        mov.l   #ICU_IR_BASE, r5  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF3DDDF  F5507A            btst    #0, 7Ah[r5].b
  FFF3DDE2  20F3              beq.b   loc_FFF3DDD5  ; XREF OUT: 0xFFF3DDD5:loc_FFF3DDD5
  FFF3DDE4  6616              mov.l   #1, r6
loc_FFF3DDE6:
  ; XREF IN: 0xFFF3DDD8(Code_Near_Jump)
  FFF3DDE6  6106              cmp     #0, r6
  FFF3DDE8  1F                bne.s   loc_FFF3DDEF  ; XREF OUT: 0xFFF3DDEF:loc_FFF3DDEF
  FFF3DDE9  395703            bsr.w   sub_FFF3E140  ; XREF OUT: 0xFFF3E140:sub_FFF3E140
  FFF3DDEC  3F6704            rtsd    #10h, r6-r7
loc_FFF3DDEF:
  ; XREF IN: 0xFFF3DDE8(Code_Near_Jump)
  FFF3DDEF  3F6704            rtsd    #10h, r6-r7
