; ============================================================================
; Function: sub_FFF76841
; Address:  0xFFF76841 - 0xFFF76A6C (size=555 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF60F8E (sub_FFF60E76) [Code_Near_Call]
; Callees (9):
;   -> 0xFFF77E01 (sub_FFF77E01) [Code_Near_Call]
;   -> 0xFFF79E51 (sub_FFF79E51) [Code_Near_Call]
;   -> 0xFFF79EA8 (sub_FFF79EA8) [Code_Near_Call]
;   -> 0xFFF767ED (sub_FFF767ED) [Code_Near_Call]
;   -> 0xFFF7644F (sub_FFF7644F) [Code_Near_Call]
;   -> 0xFFF767FF (sub_FFF767FF) [Code_Near_Call]
;   -> 0xFFF76815 (sub_FFF76815) [Code_Near_Call]
;   -> 0xFFF7A315 (sub_FFF7A315) [Code_Near_Call]
;   -> 0xFFF76584 (sub_FFF76584) [Code_Near_Call]
; ============================================================================

sub_FFF76841:
  ; XREF IN: 0xFFF60F8E(Code_Near_Call)
  FFF76841  6E6D              pushm   r6-r13
  FFF76843  72004CFF          add     #-0B4h, sp, sp
  FFF76847  FBD6FF            mov.l   #-1, r13
  FFF7684A  EF38              mov.l   r3, r8
  FFF7684C  EF2C              mov.l   r2, r12
  FFF7684E  6602              mov.l   #0, r2
  FFF76850  EFD3              mov.l   r13, r3
  FFF76852  EF4B              mov.l   r4, r11
  FFF76854  EF16              mov.l   r1, r6
  FFF76856  7F80              suntil.b
  FFF76858  FB56FE            mov.l   #-2, r5
  FFF7685B  4335              sub     r3, r5
  FFF7685D  EF5A              mov.l   r5, r10
  FFF7685F  61F5              cmp     #0Fh, r5
  FFF76861  2905              blt.b   loc_FFF76866  ; XREF OUT: 0xFFF76866:loc_FFF76866
  FFF76863  380202            bra.w   loc_FFF76A65  ; XREF OUT: 0xFFF76A65:loc_FFF76A65
loc_FFF76866:
  ; XREF IN: 0xFFF76861(Code_Near_Jump)
  FFF76866  EF01              mov.l   sp, r1
  FFF76868  EF62              mov.l   r6, r2
  FFF7686A  EFD3              mov.l   r13, r3
  FFF7686C  7F87              smovu
  FFF7686E  6016              sub     #1, r6
  FFF76870  FE4A65            mov.b   [r10, r6], r5
  FFF76873  75552A            cmp     #2Ah, r5 ; '*'
  FFF76876  200F              beq.b   loc_FFF76885  ; XREF OUT: 0xFFF76885:loc_FFF76885
  FFF76878  75452A            mov.l   #2Ah, r5 ; '*'
  FFF7687B  FE0A05            mov.b   r5, [r10, sp]
  FFF7687E  621A              add     #1, r10
  FFF76880  6605              mov.l   #0, r5
  FFF76882  FE0A05            mov.b   r5, [r10, sp]
loc_FFF76885:
  ; XREF IN: 0xFFF76876(Code_Near_Jump)
  FFF76885  EFB1              mov.l   r11, r1
  FFF76887  754334            mov.l   #34h, r3 ; '4'
  FFF7688A  6602              mov.l   #0, r2
  FFF7688C  7F88              sstr.b
  FFF7688E  754314            mov.l   #14h, r3
  FFF76891  ED0136            mov.l   0B4h+arg_0[sp], r1
  FFF76894  6602              mov.l   #0, r2
  FFF76896  7F88              sstr.b
  FFF76898  EF01              mov.l   sp, r1
  FFF7689A  05671500          bsr.a   sub_FFF77E01  ; XREF OUT: 0xFFF77E01:sub_FFF77E01
  FFF7689E  711600            add     #0, r1, r6
  FFF768A1  2805              bge.b   loc_FFF768A6  ; XREF OUT: 0xFFF768A6:loc_FFF768A6
  FFF768A3  38BD01            bra.w   loc_FFF76A60  ; XREF OUT: 0xFFF76A60:loc_FFF76A60
loc_FFF768A6:
  ; XREF IN: 0xFFF768A1(Code_Near_Jump)
  FFF768A6  FDA465            shar    #4, r6, r5
  FFF768A9  64F5              and     #0Fh, r5
  FFF768AB  61F5              cmp     #0Fh, r5
  FFF768AD  3BB801            bne.w   loc_FFF76A65  ; XREF OUT: 0xFFF76A65:loc_FFF76A65
  FFF768B0  710310            add     #0B4h+var_A4, sp, r3
  FFF768B3  6602              mov.l   #0, r2
  FFF768B5  EF61              mov.l   r6, r1
  FFF768B7  059A3500          bsr.a   sub_FFF79E51  ; XREF OUT: 0xFFF79E51:sub_FFF79E51
  FFF768BB  6101              cmp     #0, r1
  FFF768BD  2805              bge.b   loc_FFF768C2  ; XREF OUT: 0xFFF768C2:loc_FFF768C2
  FFF768BF  38A101            bra.w   loc_FFF76A60  ; XREF OUT: 0xFFF76A60:loc_FFF76A60
loc_FFF768C2:
  ; XREF IN: 0xFFF768BD(Code_Near_Jump)
  FFF768C2  A901              mov.l   0B4h+var_A4[sp], r1
  FFF768C4  EF62              mov.l   r6, r2
  FFF768C6  05E23500          bsr.a   sub_FFF79EA8  ; XREF OUT: 0xFFF79EA8:sub_FFF79EA8
  FFF768CA  A98D              mov.l   0B4h+var_98[sp], r5
  FFF768CC  6195              cmp     #9, r5
  FFF768CE  3B9701            bne.w   loc_FFF76A65  ; XREF OUT: 0xFFF76A65:loc_FFF76A65
  FFF768D1  A985              mov.l   0B4h+var_9C[sp], r5
  FFF768D3  7705000040        cmp     #400000h, r5
  FFF768D8  2305              bltu.b  loc_FFF768DD  ; XREF OUT: 0xFFF768DD:loc_FFF768DD
  FFF768DA  388B01            bra.w   loc_FFF76A65  ; XREF OUT: 0xFFF76A65:loc_FFF76A65
loc_FFF768DD:
  ; XREF IN: 0xFFF768D8(Code_Near_Jump)
  FFF768DD  6108              cmp     #0, r8
  FFF768DF  201E              beq.b   loc_FFF768FD  ; XREF OUT: 0xFFF768FD:loc_FFF768FD
  FFF768E1  7708000040        cmp     #400000h, r8
  FFF768E6  2305              bltu.b  loc_FFF768EB  ; XREF OUT: 0xFFF768EB:loc_FFF768EB
  FFF768E8  387101            bra.w   loc_FFF76A59  ; XREF OUT: 0xFFF76A59:loc_FFF76A59
loc_FFF768EB:
  ; XREF IN: 0xFFF768E6(Code_Near_Jump)
  FFF768EB  6105              cmp     #0, r5
  FFF768ED  18                bne.s   loc_FFF768F5  ; XREF OUT: 0xFFF768F5:loc_FFF768F5
  FFF768EE  EF85              mov.l   r8, r5
  FFF768F0  E70806            mov.l   r8, 0B4h+var_9C[sp]
  FFF768F3  2E0C              bra.b   loc_FFF768FF  ; XREF OUT: 0xFFF768FF:loc_FFF768FF
loc_FFF768F5:
  ; XREF IN: 0xFFF768ED(Code_Near_Jump)
  FFF768F5  4785              cmp     r8, r5
  FFF768F7  2205              bgeu.b  loc_FFF768FC  ; XREF OUT: 0xFFF768FC:loc_FFF768FC
  FFF768F9  386001            bra.w   loc_FFF76A59  ; XREF OUT: 0xFFF76A59:loc_FFF76A59
loc_FFF768FC:
  ; XREF IN: 0xFFF768F7(Code_Near_Jump)
  FFF768FC  0B                bra.s   loc_FFF768FF  ; XREF OUT: 0xFFF768FF:loc_FFF768FF
loc_FFF768FD:
  ; XREF IN: 0xFFF768DF(Code_Near_Jump)
  FFF768FD  EF58              mov.l   r5, r8
loc_FFF768FF:
  ; XREF IN: 0xFFF768F3(Code_Near_Jump), 0xFFF768FC(Code_Near_Jump)
  FFF768FF  EF67              mov.l   r6, r7
  FFF76901  64F7              and     #0Fh, r7
  FFF76903  EF74              mov.l   r7, r4
  FFF76905  6A86              shar    #8, r6
  FFF76907  FD74D408          xor     #8, r4
  FFF7690B  EF59              mov.l   r5, r9
  FFF7690D  5B65              movu.b  r6, r5
  FFF7690F  64F4              and     #0Fh, r4
  FFF76911  FDC856            shll    #8, r5, r6
  FFF76914  7634F000          or      #0F0h, r4
  FFF76918  5746              or      r4, r6
  FFF7691A  710320            add     #0B4h+var_94, sp, r3
  FFF7691D  6602              mov.l   #0, r2
  FFF7691F  EF61              mov.l   r6, r1
  FFF76921  05303500          bsr.a   sub_FFF79E51  ; XREF OUT: 0xFFF79E51:sub_FFF79E51
  FFF76925  6101              cmp     #0, r1
  FFF76927  210F              bne.b   loc_FFF76936  ; XREF OUT: 0xFFF76936:loc_FFF76936
  FFF76929  AA01              mov.l   0B4h+var_94[sp], r1
  FFF7692B  EF62              mov.l   r6, r2
  FFF7692D  0689090A          add     0B4h+var_8C[sp].l, r9
  FFF76931  05773500          bsr.a   sub_FFF79EA8  ; XREF OUT: 0xFFF79EA8:sub_FFF79EA8
  FFF76935  0C                bra.s   loc_FFF76939  ; XREF OUT: 0xFFF76939:loc_FFF76939
loc_FFF76936:
  ; XREF IN: 0xFFF76927(Code_Near_Jump)
  FFF76936  3E0A00            mov.l   #0, 0B4h+var_8C[sp]
loc_FFF76939:
  ; XREF IN: 0xFFF76935(Code_Near_Jump)
  FFF76939  7C37              btst    #3, r7
  FFF7693B  12                beq.s   loc_FFF76945  ; XREF OUT: 0xFFF76945:loc_FFF76945
  FFF7693C  FB12887EF8FF      mov.l   #unk_FFF87E88, r1  ; XREF OUT: 0xFFF87E88:unk_FFF87E88
  FFF76942  AA82              mov.l   0B4h+var_8C[sp], r2
  FFF76944  09                bra.s   loc_FFF7694D  ; XREF OUT: 0xFFF7694D:loc_FFF7694D
loc_FFF76945:
  ; XREF IN: 0xFFF7693B(Code_Near_Jump)
  FFF76945  FB12607EF8FF      mov.l   #unk_FFF87E60, r1  ; XREF OUT: 0xFFF87E60:unk_FFF87E60
  FFF7694B  EF92              mov.l   r9, r2
loc_FFF7694D:
  ; XREF IN: 0xFFF76944(Code_Near_Jump)
  FFF7694D  39A0FE            bsr.w   sub_FFF767ED  ; XREF OUT: 0xFFF767ED:sub_FFF767ED
  FFF76950  B11D              movu.b  5[r1], r5
  FFF76952  EF17              mov.l   r1, r7
  FFF76954  4758              cmp     r5, r8
  FFF76956  2405              bgtu.b  loc_FFF7695B  ; XREF OUT: 0xFFF7695B:loc_FFF7695B
  FFF76958  380101            bra.w   loc_FFF76A59  ; XREF OUT: 0xFFF76A59:loc_FFF76A59
loc_FFF7695B:
  ; XREF IN: 0xFFF76956(Code_Near_Jump)
  FFF7695B  710130            add     #0B4h+var_84, sp, r1
  FFF7695E  754334            mov.l   #34h, r3 ; '4'
  FFF76961  6602              mov.l   #0, r2
  FFF76963  4358              sub     r5, r8
  FFF76965  7F88              sstr.b
  FFF76967  610C              cmp     #0, r12
  FFF76969  2028              beq.b   loc_FFF76991  ; XREF OUT: 0xFFF76991:loc_FFF76991
  FFF7696B  EFC1              mov.l   r12, r1
  FFF7696D  6602              mov.l   #0, r2
  FFF7696F  EFD3              mov.l   r13, r3
  FFF76971  7F80              suntil.b
  FFF76973  FB66FE            mov.l   #-2, r6
  FFF76976  4336              sub     r3, r6
  FFF76978  710131            add     #0B4h+var_83, sp, r1
  FFF7697B  66B3              mov.l   #0Bh, r3
  FFF7697D  754220            mov.l   #20h, r2 ; ' '
  FFF76980  7F88              sstr.b
  FFF76982  61B6              cmp     #0Bh, r6
  FFF76984  2504              bleu.b  loc_FFF76988  ; XREF OUT: 0xFFF76988:loc_FFF76988
  FFF76986  66B6              mov.l   #0Bh, r6
loc_FFF76988:
  ; XREF IN: 0xFFF76984(Code_Near_Jump)
  FFF76988  710131            add     #0B4h+var_83, sp, r1
  FFF7698B  EF63              mov.l   r6, r3
  FFF7698D  EFC2              mov.l   r12, r2
  FFF7698F  7F8F              smovf
loc_FFF76991:
  ; XREF IN: 0xFFF76969(Code_Near_Jump)
  FFF76991  B175              movu.b  4[r7], r5
  FFF76993  F90A100002        mov.l   #200h, 0B4h+var_74[sp]
  FFF76998  A38D              mov.l   r5, 0B4h+var_78[sp]
  FFF7699A  3E8101            mov.l   #1, 0B4h+var_70[sp]
  FFF7699D  B17D              movu.b  5[r7], r5
  FFF7699F  3E8303            mov.l   #3, 0B4h+var_68[sp]
  FFF769A2  A485              mov.l   r5, 0B4h+var_6C[sp]
  FFF769A4  7EAB              push.l  r11
  FFF769A6  710434            add     #0B8h+var_84, sp, r4
  FFF769A9  6693              mov.l   #9, r3
  FFF769AB  6602              mov.l   #0, r2
  FFF769AD  EF81              mov.l   r8, r1
  FFF769AF  05A0FAFF          bsr.a   sub_FFF7644F  ; XREF OUT: 0xFFF7644F:sub_FFF7644F
  FFF769B3  6240              add     #4, sp
  FFF769B5  6101              cmp     #0, r1
  FFF769B7  2805              bge.b   loc_FFF769BC  ; XREF OUT: 0xFFF769BC:loc_FFF769BC
  FFF769B9  38AC00            bra.w   loc_FFF76A65  ; XREF OUT: 0xFFF76A65:loc_FFF76A65
loc_FFF769BC:
  ; XREF IN: 0xFFF769B7(Code_Near_Jump)
  FFF769BC  58B5              movu.b  [r11], r5
  FFF769BE  6135              cmp     #3, r5
  FFF769C0  3AA500            beq.w   loc_FFF76A65  ; XREF OUT: 0xFFF76A65:loc_FFF76A65
  FFF769C3  EF91              mov.l   r9, r1
  FFF769C5  393AFE            bsr.w   sub_FFF767FF  ; XREF OUT: 0xFFF767FF:sub_FFF767FF
  FFF769C8  EF16              mov.l   r1, r6
  FFF769CA  710164            add     #0B4h+var_50, sp, r1
  FFF769CD  754350            mov.l   #50h, r3 ; 'P'
  FFF769D0  6602              mov.l   #0, r2
  FFF769D2  7F88              sstr.b
  FFF769D4  F9046400          mov.b   #0, 0B4h+var_50[sp]
  FFF769D8  EDB10C            mov.l   30h[r11], r1
  FFF769DB  497105            add     5[r7], r1
  FFF769DE  A701              mov.l   r1, 0B4h+var_44[sp]
  FFF769E0  EDB50B            mov.l   2Ch[r11], r5
  FFF769E3  FF0458            sub     r5, r8, r4
  FFF769E6  A70C              mov.l   r4, 0B4h+var_40[sp]
  FFF769E8  58B5              movu.b  [r11], r5
  FFF769EA  6115              cmp     #1, r5
  FFF769EC  1D                bne.s   loc_FFF769F1  ; XREF OUT: 0xFFF769F1:loc_FFF769F1
  FFF769ED  6615              mov.l   #1, r5
  FFF769EF  2E0D              bra.b   loc_FFF769FC  ; XREF OUT: 0xFFF769FC:loc_FFF769FC
loc_FFF769F1:
  ; XREF IN: 0xFFF769EC(Code_Near_Jump)
  FFF769F1  6645              mov.l   #4, r5
  FFF769F3  7704000001        cmp     #10000h, r4
  FFF769F8  2304              bltu.b  loc_FFF769FC  ; XREF OUT: 0xFFF769FC:loc_FFF769FC
  FFF769FA  6665              mov.l   #6, r5
loc_FFF769FC:
  ; XREF IN: 0xFFF769EF(Code_Near_Jump), 0xFFF769F8(Code_Near_Jump)
  FFF769FC  C70565            mov.b   r5, 0B4h+var_4F[sp]
  FFF769FF  710366            add     #0B4h+var_4E, sp, r3
  FFF76A02  EF62              mov.l   r6, r2
  FFF76A04  3911FE            bsr.w   sub_FFF76815  ; XREF OUT: 0xFFF76815:sub_FFF76815
  FFF76A07  AF01              mov.l   0B4h+var_44[sp], r1
  FFF76A09  71036A            add     #0B4h+var_4A, sp, r3
  FFF76A0C  0689011D          add     0B4h+var_40[sp].l, r1
  FFF76A10  6011              sub     #1, r1
  FFF76A12  EF62              mov.l   r6, r2
  FFF76A14  3901FE            bsr.w   sub_FFF76815  ; XREF OUT: 0xFFF76815:sub_FFF76815
  FFF76A17  710364            add     #0B4h+var_50, sp, r3
  FFF76A1A  EF01              mov.l   sp, r1
  FFF76A1C  6602              mov.l   #0, r2
  FFF76A1E  05F73800          bsr.a   sub_FFF7A315  ; XREF OUT: 0xFFF7A315:sub_FFF7A315
  FFF76A22  711400            add     #0, r1, r4
  FFF76A25  292F              blt.b   loc_FFF76A54  ; XREF OUT: 0xFFF76A54:loc_FFF76A54
  FFF76A27  B16D              movu.b  5[r6], r5
  FFF76A29  ED0336            mov.l   0B4h+arg_0[sp], r3
  FFF76A2C  7104FF            add     #0B4h+var_B5, sp, r4
  FFF76A2F  9135              mov.w   r5, 8[r3]
  FFF76A31  B165              movu.b  4[r6], r5
  FFF76A33  EF01              mov.l   sp, r1
  FFF76A35  913D              mov.w   r5, 0Ah[r3]
  FFF76A37  6605              mov.l   #0, r5
  FFF76A39  3CB0F8            mov.b   #-8, 10h[r3]
  FFF76A3C  FE0A45            mov.b   r5, [r10, r4]
  FFF76A3F  EFB2              mov.l   r11, r2
  FFF76A41  0543FBFF          bsr.a   sub_FFF76584  ; XREF OUT: 0xFFF76584:sub_FFF76584
  FFF76A45  711400            add     #0, r1, r4
  FFF76A48  290C              blt.b   loc_FFF76A54  ; XREF OUT: 0xFFF76A54:loc_FFF76A54
  FFF76A4A  EDB50C            mov.l   30h[r11], r5
  FFF76A4D  6105              cmp     #0, r5
  FFF76A4F  15                beq.s   loc_FFF76A54  ; XREF OUT: 0xFFF76A54:loc_FFF76A54
  FFF76A50  FB4AFAB9          mov.l   #-4606h, r4
loc_FFF76A54:
  ; XREF IN: 0xFFF76A25(Code_Near_Jump), 0xFFF76A48(Code_Near_Jump), 0xFFF76A4F(Code_Near_Jump)
  FFF76A54  EF41              mov.l   r4, r1
  FFF76A56  3F6D35            rtsd    #0D4h, r6-r13
loc_FFF76A59:
  ; XREF IN: 0xFFF768E8(Code_Near_Jump), 0xFFF768F9(Code_Near_Jump), 0xFFF76958(Code_Near_Jump)
  FFF76A59  FB1AEAB9          mov.l   #-4616h, r1
  FFF76A5D  3F6D35            rtsd    #0D4h, r6-r13
loc_FFF76A60:
  ; XREF IN: 0xFFF768A3(Code_Near_Jump), 0xFFF768BF(Code_Near_Jump)
  FFF76A60  EF61              mov.l   r6, r1
  FFF76A62  3F6D35            rtsd    #0D4h, r6-r13
loc_FFF76A65:
  ; XREF IN: 0xFFF76863(Code_Near_Jump), 0xFFF768AD(Code_Near_Jump), 0xFFF768CE(Code_Near_Jump), 0xFFF768DA(Code_Near_Jump), 0xFFF769B9(Code_Near_Jump), 0xFFF769C0(Code_Near_Jump)
  FFF76A65  FB1AFAB9          mov.l   #-4606h, r1
  FFF76A69  3F6D35            rtsd    #0D4h, r6-r13
