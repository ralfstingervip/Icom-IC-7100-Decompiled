; ============================================================================
; Function: sub_FFF6F6F8
; Address:  0xFFF6F6F8 - 0xFFF6F7EF (size=247 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6F5D2 (sub_FFF6F593) [Code_Near_Call]
; Callees (8):
;   -> 0xFFF665AA (sub_FFF665AA) [Code_Near_Call]
;   -> 0xFFF1A958 (sub_FFF1A958) [Code_Near_Call]
;   -> 0xFFF7AA96 (sub_FFF7AA96) [Code_Near_Call]
;   -> 0xFFF6F638 (sub_FFF6F638) [Code_Near_Call]
;   -> 0xFFF6E395 (sub_FFF6E395) [Code_Near_Call]
;   -> 0xFFF6E39C (sub_FFF6E39C) [Code_Near_Call]
;   -> 0xFFF6FECE (sub_FFF6FECE) [Code_Near_Call]
;   -> 0xFFF6E3B9 (sub_FFF6E3B9) [Code_Near_Call]
; ============================================================================

sub_FFF6F6F8:
  ; XREF IN: 0xFFF6F5D2(Code_Near_Call)
  FFF6F6F8  7EA6              push.l  r6
  FFF6F6FA  7100F0            add     #-10h, sp, sp
  FFF6F6FD  EF01              mov.l   sp, r1
  FFF6F6FF  05AB6EFF          bsr.a   sub_FFF665AA  ; XREF OUT: 0xFFF665AA:sub_FFF665AA
  FFF6F703  5801              movu.b  10h+var_10[sp], r1
  FFF6F705  0553B2FA          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF6F709  7215D007          add     #7D0h, r1, r5
  FFF6F70D  B009              movu.b  10h+var_F[sp], r1
  FFF6F70F  918D              mov.w   r5, 10h+var_2[sp]
  FFF6F711  0547B2FA          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF6F715  8301              mov.b   r1, 10h+var_4[sp]
  FFF6F717  B081              movu.b  10h+var_E[sp], r1
  FFF6F719  053FB2FA          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF6F71D  8289              mov.b   r1, 10h+var_5[sp]
  FFF6F71F  B101              movu.b  10h+var_C[sp], r1
  FFF6F721  0537B2FA          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF6F725  8281              mov.b   r1, 10h+var_6[sp]
  FFF6F727  B109              movu.b  10h+var_B[sp], r1
  FFF6F729  052FB2FA          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF6F72D  8209              mov.b   r1, 10h+var_7[sp]
  FFF6F72F  B181              movu.b  10h+var_A[sp], r1
  FFF6F731  0527B2FA          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF6F735  8201              mov.b   r1, 10h+var_8[sp]
  FFF6F737  710108            add     #10h+var_8, sp, r1
  FFF6F73A  055CB300          bsr.a   sub_FFF7AA96  ; XREF OUT: 0xFFF7AA96:sub_FFF7AA96
  FFF6F73E  EF16              mov.l   r1, r6
  FFF6F740  6601              mov.l   #0, r1
  FFF6F742  EF62              mov.l   r6, r2
  FFF6F744  39F4FE            bsr.w   sub_FFF6F638  ; XREF OUT: 0xFFF6F638:sub_FFF6F638
  FFF6F747  6611              mov.l   #1, r1
  FFF6F749  EF62              mov.l   r6, r2
  FFF6F74B  39EDFE            bsr.w   sub_FFF6F638  ; XREF OUT: 0xFFF6F638:sub_FFF6F638
  FFF6F74E  FB4298270100      mov.l   #byte_12798, r4  ; XREF OUT: 0x00012798:byte_12798
  FFF6F754  5845              movu.b  [r4], r5
  FFF6F756  6125              cmp     #2, r5
  FFF6F758  3B9400            bne.w   loc_FFF6F7EC  ; XREF OUT: 0xFFF6F7EC:loc_FFF6F7EC
  FFF6F75B  FB4202DA0000      mov.l   #byte_DA02, r4  ; XREF OUT: 0x0000DA02:byte_DA02
  FFF6F761  B3C5              movu.b  0Eh[r4], r5
  FFF6F763  61A5              cmp     #0Ah, r5
  FFF6F765  2A05              bgt.b   loc_FFF6F76A  ; XREF OUT: 0xFFF6F76A:loc_FFF6F76A
  FFF6F767  388500            bra.w   loc_FFF6F7EC  ; XREF OUT: 0xFFF6F7EC:loc_FFF6F7EC
loc_FFF6F76A:
  ; XREF IN: 0xFFF6F765(Code_Near_Jump)
  FFF6F76A  FB329B2B0100      mov.l   #byte_12B9B, r3  ; XREF OUT: 0x00012B9B:byte_12B9B
  FFF6F770  5835              movu.b  [r3], r5
  FFF6F772  3C4E00            mov.b   #0, 0Eh[r4]
  FFF6F775  6115              cmp     #1, r5
  FFF6F777  2126              bne.b   loc_FFF6F79D  ; XREF OUT: 0xFFF6F79D:loc_FFF6F79D
  FFF6F779  FB12B02B0000      mov.l   #byte_2BB0, r1  ; XREF OUT: 0x00002BB0:byte_2BB0
  FFF6F77F  6612              mov.l   #1, r2
  FFF6F781  0514ECFF          bsr.a   sub_FFF6E395  ; XREF OUT: 0xFFF6E395:sub_FFF6E395
  FFF6F785  FB42B02B0000      mov.l   #byte_2BB0, r4  ; XREF OUT: 0x00002BB0:byte_2BB0
  FFF6F78B  EC45              mov.l   [r4], r5
  FFF6F78D  7505FF            cmp     #-1, r5
  FFF6F790  215C              bne.b   loc_FFF6F7EC  ; XREF OUT: 0xFFF6F7EC:loc_FFF6F7EC
  FFF6F792  FB329B2B0100      mov.l   #byte_12B9B, r3  ; XREF OUT: 0x00012B9B:byte_12B9B
  FFF6F798  F83400            mov.b   #0, [r3]
  FFF6F79B  2E30              bra.b   loc_FFF6F7CB  ; XREF OUT: 0xFFF6F7CB:loc_FFF6F7CB
loc_FFF6F79D:
  ; XREF IN: 0xFFF6F777(Code_Near_Jump)
  FFF6F79D  FB329C2B0100      mov.l   #byte_12B9C, r3  ; XREF OUT: 0x00012B9C:byte_12B9C
  FFF6F7A3  5835              movu.b  [r3], r5
  FFF6F7A5  6115              cmp     #1, r5
  FFF6F7A7  212A              bne.b   loc_FFF6F7D1  ; XREF OUT: 0xFFF6F7D1:loc_FFF6F7D1
  FFF6F7A9  FB12B82B0000      mov.l   #byte_2BB8, r1  ; XREF OUT: 0x00002BB8:byte_2BB8
  FFF6F7AF  6612              mov.l   #1, r2
  FFF6F7B1  05EBEBFF          bsr.a   sub_FFF6E39C  ; XREF OUT: 0xFFF6E39C:sub_FFF6E39C
  FFF6F7B5  FB42B82B0000      mov.l   #byte_2BB8, r4  ; XREF OUT: 0x00002BB8:byte_2BB8
  FFF6F7BB  EC45              mov.l   [r4], r5
  FFF6F7BD  7505FF            cmp     #-1, r5
  FFF6F7C0  212C              bne.b   loc_FFF6F7EC  ; XREF OUT: 0xFFF6F7EC:loc_FFF6F7EC
  FFF6F7C2  FB329C2B0100      mov.l   #byte_12B9C, r3  ; XREF OUT: 0x00012B9C:byte_12B9C
  FFF6F7C8  F83400            mov.b   #0, [r3]
loc_FFF6F7CB:
  ; XREF IN: 0xFFF6F79B(Code_Near_Jump)
  FFF6F7CB  390307            bsr.w   sub_FFF6FECE  ; XREF OUT: 0xFFF6FECE:sub_FFF6FECE
  FFF6F7CE  3F6605            rtsd    #14h, r6-r6
loc_FFF6F7D1:
  ; XREF IN: 0xFFF6F7A7(Code_Near_Jump)
  FFF6F7D1  FB42302B0000      mov.l   #byte_2B30, r4  ; XREF OUT: 0x00002B30:byte_2B30
  FFF6F7D7  59452C            movu.b  2Ch[r4], r5
  FFF6F7DA  6125              cmp     #2, r5
  FFF6F7DC  2010              beq.b   loc_FFF6F7EC  ; XREF OUT: 0xFFF6F7EC:loc_FFF6F7EC
  FFF6F7DE  6135              cmp     #3, r5
  FFF6F7E0  200C              beq.b   loc_FFF6F7EC  ; XREF OUT: 0xFFF6F7EC:loc_FFF6F7EC
  FFF6F7E2  FB12302B0000      mov.l   #byte_2B30, r1  ; XREF OUT: 0x00002B30:byte_2B30
  FFF6F7E8  05D1EBFF          bsr.a   sub_FFF6E3B9  ; XREF OUT: 0xFFF6E3B9:sub_FFF6E3B9
loc_FFF6F7EC:
  ; XREF IN: 0xFFF6F758(Code_Near_Jump), 0xFFF6F767(Code_Near_Jump), 0xFFF6F790(Code_Near_Jump), 0xFFF6F7C0(Code_Near_Jump), 0xFFF6F7DC(Code_Near_Jump), 0xFFF6F7E0(Code_Near_Jump)
  FFF6F7EC  3F6605            rtsd    #14h, r6-r6
