; ============================================================================
; Function: sub_FFF7C919
; Address:  0xFFF7C919 - 0xFFF7CAC7 (size=430 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF7C1D8 (sub_FFF7C1D4) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF7BAA9 (sub_FFF7BAA9) [Code_Near_Call]
;   -> 0xFFF7BBF0 (sub_FFF7BBF0) [Code_Near_Call]
;   -> 0xFFF7BB78 (sub_FFF7BB78) [Code_Near_Call]
;   -> 0xFFF7BD59 (sub_FFF7BD59) [Code_Near_Call]
;   -> 0xFFF7B834 (sub_FFF7B834) [Code_Near_Call]
; ============================================================================

sub_FFF7C919:
  ; XREF IN: 0xFFF7C1D8(Code_Near_Call)
  FFF7C919  6E69              pushm   r6-r9
  FFF7C91B  7100D8            add     #-28h, sp, sp
  FFF7C91E  E302              mov.l   r2, 28h+var_28[sp]
  FFF7C920  A009              mov.l   r1, 28h+var_24[sp]
  FFF7C922  E40004            mov.l   28h+var_28[sp], 28h+var_18[sp]
  FFF7C925  E5000105          mov.l   28h+var_24[sp], 28h+var_14[sp]
  FFF7C929  A084              mov.l   r4, 28h+var_20[sp]
  FFF7C92B  A08B              mov.l   r3, 28h+var_1C[sp]
  FFF7C92D  A905              mov.l   28h+var_18[sp], r5
  FFF7C92F  A882              mov.l   28h+var_20[sp], r2
  FFF7C931  FB420000F07F      mov.l   #7FF00000h, r4
  FFF7C937  5345              and     r4, r5
  FFF7C939  EF31              mov.l   r3, r1
  FFF7C93B  A182              mov.l   r2, 28h+var_10[sp]
  FFF7C93D  A18B              mov.l   r3, 28h+var_C[sp]
  FFF7C93F  4745              cmp     r4, r5
  FFF7C941  3A6D01            beq.w   loc_FFF7CAAE  ; XREF OUT: 0xFFF7CAAE:loc_FFF7CAAE
  FFF7C944  A985              mov.l   28h+var_10[sp], r5
  FFF7C946  FF4654            and     r5, r4, r6
  FFF7C949  4746              cmp     r4, r6
  FFF7C94B  2112              bne.b   loc_FFF7C95D  ; XREF OUT: 0xFFF7C95D:loc_FFF7C95D
  FFF7C94D  FD7CC5FFFF0F      tst     #0FFFFFh, r5
  FFF7C953  3B5B01            bne.w   loc_FFF7CAAE  ; XREF OUT: 0xFFF7CAAE:loc_FFF7CAAE
  FFF7C956  A98D              mov.l   28h+var_C[sp], r5
  FFF7C958  6105              cmp     #0, r5
  FFF7C95A  3B5401            bne.w   loc_FFF7CAAE  ; XREF OUT: 0xFFF7CAAE:loc_FFF7CAAE
loc_FFF7C95D:
  ; XREF IN: 0xFFF7C94B(Code_Near_Jump)
  FFF7C95D  6603              mov.l   #0, r3
  FFF7C95F  EF34              mov.l   r3, r4
  FFF7C961  0548F1FF          bsr.a   sub_FFF7BAA9  ; XREF OUT: 0xFFF7BAA9:sub_FFF7BAA9
  FFF7C965  6101              cmp     #0, r1
  FFF7C967  3B4701            bne.w   loc_FFF7CAAE  ; XREF OUT: 0xFFF7CAAE:loc_FFF7CAAE
  FFF7C96A  74060000F07F      cmp     #7FF00000h, r6
  FFF7C970  3A3601            beq.w   loc_FFF7CAA6  ; XREF OUT: 0xFFF7CAA6:loc_FFF7CAA6
  FFF7C973  EC02              mov.l   28h+var_28[sp], r2
  FFF7C975  A809              mov.l   28h+var_24[sp], r1
  FFF7C977  6603              mov.l   #0, r3
  FFF7C979  EF34              mov.l   r3, r4
  FFF7C97B  052EF1FF          bsr.a   sub_FFF7BAA9  ; XREF OUT: 0xFFF7BAA9:sub_FFF7BAA9
  FFF7C97F  6101              cmp     #0, r1
  FFF7C981  3B2501            bne.w   loc_FFF7CAA6  ; XREF OUT: 0xFFF7CAA6:loc_FFF7CAA6
  FFF7C984  EC02              mov.l   28h+var_28[sp], r2
  FFF7C986  A809              mov.l   28h+var_24[sp], r1
  FFF7C988  6603              mov.l   #0, r3
  FFF7C98A  EF34              mov.l   r3, r4
  FFF7C98C  0564F2FF          bsr.a   sub_FFF7BBF0  ; XREF OUT: 0xFFF7BBF0:sub_FFF7BBF0
  FFF7C990  6609              mov.l   #0, r9
  FFF7C992  6101              cmp     #0, r1
  FFF7C994  2013              beq.b   loc_FFF7C9A7  ; XREF OUT: 0xFFF7C9A7:loc_FFF7C9A7
  FFF7C996  EC05              mov.l   28h+var_28[sp], r5
  FFF7C998  6619              mov.l   #1, r9
  FFF7C99A  FD70D500000080    xor     #80000000h, r5
  FFF7C9A1  E305              mov.l   r5, 28h+var_28[sp]
  FFF7C9A3  E5000101          mov.l   28h+var_24[sp], 28h+var_24[sp]
loc_FFF7C9A7:
  ; XREF IN: 0xFFF7C994(Code_Near_Jump)
  FFF7C9A7  A882              mov.l   28h+var_20[sp], r2
  FFF7C9A9  A889              mov.l   28h+var_1C[sp], r1
  FFF7C9AB  6603              mov.l   #0, r3
  FFF7C9AD  EF34              mov.l   r3, r4
  FFF7C9AF  0541F2FF          bsr.a   sub_FFF7BBF0  ; XREF OUT: 0xFFF7BBF0:sub_FFF7BBF0
  FFF7C9B3  6101              cmp     #0, r1
  FFF7C9B5  2011              beq.b   loc_FFF7C9C6  ; XREF OUT: 0xFFF7C9C6:loc_FFF7C9C6
  FFF7C9B7  A885              mov.l   28h+var_20[sp], r5
  FFF7C9B9  FD70D500000080    xor     #80000000h, r5
  FFF7C9C0  A085              mov.l   r5, 28h+var_20[sp]
  FFF7C9C2  E5000303          mov.l   28h+var_1C[sp], 28h+var_1C[sp]
loc_FFF7C9C6:
  ; XREF IN: 0xFFF7C9B5(Code_Near_Jump)
  FFF7C9C6  ED0F0F            mov.l   28h+arg_0[sp], r15
  FFF7C9C9  A882              mov.l   28h+var_20[sp], r2
  FFF7C9CB  A889              mov.l   28h+var_1C[sp], r1
  FFF7C9CD  EC04              mov.l   28h+var_28[sp], r4
  FFF7C9CF  A80B              mov.l   28h+var_24[sp], r3
  FFF7C9D1  F8F600            mov.l   #0, [r15]
  FFF7C9D4  05A4F1FF          bsr.a   sub_FFF7BB78  ; XREF OUT: 0xFFF7BB78:sub_FFF7BB78
  FFF7C9D8  6101              cmp     #0, r1
  FFF7C9DA  3AB700            beq.w   loc_FFF7CA91  ; XREF OUT: 0xFFF7CA91:loc_FFF7CA91
  FFF7C9DD  FB524081F8FF      mov.l   #off_FFF88140, r5  ; XREF OUT: 0xFFF88140:off_FFF88140
  FFF7C9E3  6606              mov.l   #0, r6
  FFF7C9E5  EC52              mov.l   [r5], r2
  FFF7C9E7  A859              mov.l   4[r5], r1
  FFF7C9E9  EF63              mov.l   r6, r3
  FFF7C9EB  FB420000E03F      mov.l   #3FE00000h, r4
  FFF7C9F1  0568F3FF          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7C9F5  A202              mov.l   r2, 28h+var_8[sp]
  FFF7C9F7  A209              mov.l   r1, 28h+var_4[sp]
  FFF7C9F9  2E19              bra.b   loc_FFF7CA12  ; XREF OUT: 0xFFF7CA12:loc_FFF7CA12
loc_FFF7C9FB:
  ; XREF IN: 0xFFF7CA30(Code_Near_Jump)
  FFF7C9FB  A882              mov.l   28h+var_20[sp], r2
  FFF7C9FD  A889              mov.l   28h+var_1C[sp], r1
  FFF7C9FF  AA04              mov.l   28h+var_8[sp], r4
  FFF7CA01  AA0B              mov.l   28h+var_4[sp], r3
  FFF7CA03  0575F1FF          bsr.a   sub_FFF7BB78  ; XREF OUT: 0xFFF7BB78:sub_FFF7BB78
  FFF7CA07  6101              cmp     #0, r1
  FFF7CA09  2029              beq.b   loc_FFF7CA32  ; XREF OUT: 0xFFF7CA32:loc_FFF7CA32
  FFF7CA0B  E70802            mov.l   r8, 28h+var_20[sp]
  FFF7CA0E  A08F              mov.l   r7, 28h+var_1C[sp]
  FFF7CA10  6216              add     #1, r6
loc_FFF7CA12:
  ; XREF IN: 0xFFF7C9F9(Code_Near_Jump)
  FFF7CA12  A882              mov.l   28h+var_20[sp], r2
  FFF7CA14  A889              mov.l   28h+var_1C[sp], r1
  FFF7CA16  6603              mov.l   #0, r3
  FFF7CA18  FB4200000040      mov.l   #40000000h, r4
  FFF7CA1E  053BF3FF          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7CA22  EC04              mov.l   28h+var_28[sp], r4
  FFF7CA24  A80B              mov.l   28h+var_24[sp], r3
  FFF7CA26  EF28              mov.l   r2, r8
  FFF7CA28  EF17              mov.l   r1, r7
  FFF7CA2A  054EF1FF          bsr.a   sub_FFF7BB78  ; XREF OUT: 0xFFF7BB78:sub_FFF7BB78
  FFF7CA2E  6101              cmp     #0, r1
  FFF7CA30  21CB              bne.b   loc_FFF7C9FB  ; XREF OUT: 0xFFF7C9FB:loc_FFF7C9FB
loc_FFF7CA32:
  ; XREF IN: 0xFFF7CA09(Code_Near_Jump), 0xFFF7CA8F(Code_Near_Jump)
  FFF7CA32  6106              cmp     #0, r6
  FFF7CA34  295D              blt.b   loc_FFF7CA91  ; XREF OUT: 0xFFF7CA91:loc_FFF7CA91
  FFF7CA36  A882              mov.l   28h+var_20[sp], r2
  FFF7CA38  A889              mov.l   28h+var_1C[sp], r1
  FFF7CA3A  EC04              mov.l   28h+var_28[sp], r4
  FFF7CA3C  A80B              mov.l   28h+var_24[sp], r3
  FFF7CA3E  053AF1FF          bsr.a   sub_FFF7BB78  ; XREF OUT: 0xFFF7BB78:sub_FFF7BB78
  FFF7CA42  6101              cmp     #0, r1
  FFF7CA44  2035              beq.b   loc_FFF7CA79  ; XREF OUT: 0xFFF7CA79:loc_FFF7CA79
  FFF7CA46  EC02              mov.l   28h+var_28[sp], r2
  FFF7CA48  A809              mov.l   28h+var_24[sp], r1
  FFF7CA4A  A884              mov.l   28h+var_20[sp], r4
  FFF7CA4C  A88B              mov.l   28h+var_1C[sp], r3
  FFF7CA4E  05E6EDFF          bsr.a   sub_FFF7B834  ; XREF OUT: 0xFFF7B834:sub_FFF7B834
  FFF7CA52  E302              mov.l   r2, 28h+var_28[sp]
  FFF7CA54  A009              mov.l   r1, 28h+var_24[sp]
  FFF7CA56  75561F            cmp     #1Fh, r6
  FFF7CA59  2A10              bgt.b   loc_FFF7CA69  ; XREF OUT: 0xFFF7CA69:loc_FFF7CA69
  FFF7CA5B  ED0F0F            mov.l   28h+arg_0[sp], r15
  FFF7CA5E  6613              mov.l   #1, r3
  FFF7CA60  ECF5              mov.l   [r15], r5
  FFF7CA62  FD6263            shll    r6, r3
  FFF7CA65  5735              or      r3, r5
  FFF7CA67  E3F5              mov.l   r5, [r15]
loc_FFF7CA69:
  ; XREF IN: 0xFFF7CA59(Code_Near_Jump)
  FFF7CA69  EC02              mov.l   28h+var_28[sp], r2
  FFF7CA6B  A809              mov.l   28h+var_24[sp], r1
  FFF7CA6D  6603              mov.l   #0, r3
  FFF7CA6F  EF34              mov.l   r3, r4
  FFF7CA71  0538F0FF          bsr.a   sub_FFF7BAA9  ; XREF OUT: 0xFFF7BAA9:sub_FFF7BAA9
  FFF7CA75  6101              cmp     #0, r1
  FFF7CA77  211A              bne.b   loc_FFF7CA91  ; XREF OUT: 0xFFF7CA91:loc_FFF7CA91
loc_FFF7CA79:
  ; XREF IN: 0xFFF7CA44(Code_Near_Jump)
  FFF7CA79  A882              mov.l   28h+var_20[sp], r2
  FFF7CA7B  A889              mov.l   28h+var_1C[sp], r1
  FFF7CA7D  6603              mov.l   #0, r3
  FFF7CA7F  FB420000E03F      mov.l   #3FE00000h, r4
  FFF7CA85  05D4F2FF          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7CA89  A082              mov.l   r2, 28h+var_20[sp]
  FFF7CA8B  A089              mov.l   r1, 28h+var_1C[sp]
  FFF7CA8D  6016              sub     #1, r6
  FFF7CA8F  2EA3              bra.b   loc_FFF7CA32  ; XREF OUT: 0xFFF7CA32:loc_FFF7CA32
loc_FFF7CA91:
  ; XREF IN: 0xFFF7C9DA(Code_Near_Jump), 0xFFF7CA34(Code_Near_Jump), 0xFFF7CA77(Code_Near_Jump)
  FFF7CA91  6109              cmp     #0, r9
  FFF7CA93  202D              beq.b   loc_FFF7CAC0  ; XREF OUT: 0xFFF7CAC0:loc_FFF7CAC0
  FFF7CA95  EC05              mov.l   28h+var_28[sp], r5
  FFF7CA97  FD70D500000080    xor     #80000000h, r5
  FFF7CA9E  E305              mov.l   r5, 28h+var_28[sp]
  FFF7CAA0  E5000101          mov.l   28h+var_24[sp], 28h+var_24[sp]
  FFF7CAA4  2E1C              bra.b   loc_FFF7CAC0  ; XREF OUT: 0xFFF7CAC0:loc_FFF7CAC0
loc_FFF7CAA6:
  ; XREF IN: 0xFFF7C970(Code_Near_Jump), 0xFFF7C981(Code_Near_Jump)
  FFF7CAA6  ED0F0F            mov.l   28h+arg_0[sp], r15
  FFF7CAA9  F8F600            mov.l   #0, [r15]
  FFF7CAAC  2E14              bra.b   loc_FFF7CAC0  ; XREF OUT: 0xFFF7CAC0:loc_FFF7CAC0
loc_FFF7CAAE:
  ; XREF IN: 0xFFF7C941(Code_Near_Jump), 0xFFF7C953(Code_Near_Jump), 0xFFF7C95A(Code_Near_Jump), 0xFFF7C967(Code_Near_Jump)
  FFF7CAAE  ED0F0F            mov.l   28h+arg_0[sp], r15
  FFF7CAB1  FB526081F8FF      mov.l   #unk_FFF88160, r5  ; XREF OUT: 0xFFF88160:unk_FFF88160
  FFF7CAB7  F8F600            mov.l   #0, [r15]
  FFF7CABA  E050              mov.l   [r5], 28h+var_28[sp]
  FFF7CABC  E5500101          mov.l   4[r5], 28h+var_24[sp]
loc_FFF7CAC0:
  ; XREF IN: 0xFFF7CA93(Code_Near_Jump), 0xFFF7CAA4(Code_Near_Jump), 0xFFF7CAAC(Code_Near_Jump)
  FFF7CAC0  EC02              mov.l   28h+var_28[sp], r2
  FFF7CAC2  A809              mov.l   28h+var_24[sp], r1
  FFF7CAC4  3F690E            rtsd    #38h, r6-r9
