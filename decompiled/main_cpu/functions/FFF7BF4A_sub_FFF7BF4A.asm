; ============================================================================
; Function: sub_FFF7BF4A
; Address:  0xFFF7BF4A - 0xFFF7C0B4 (size=362 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF7C118 (sub_FFF7C0B4) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF7BD59 (sub_FFF7BD59) [Code_Near_Call]
;   -> 0xFFF7B83B (sub_FFF7B83B) [Code_Near_Call]
;   -> 0xFFF7BD59 (sub_FFF7BD59) [Code_Near_Jump]
; ============================================================================

sub_FFF7BF4A:
  ; XREF IN: 0xFFF7C118(Code_Near_Call)
  FFF7BF4A  6E6D              pushm   r6-r13
  FFF7BF4C  7100F0            add     #-10h, sp, sp
  FFF7BF4F  EF24              mov.l   r2, r4
  FFF7BF51  EF13              mov.l   r1, r3
  FFF7BF53  EF1D              mov.l   r1, r13
  FFF7BF55  EF2C              mov.l   r2, r12
  FFF7BF57  FB625880F8FF      mov.l   #unk_FFF88058, r6  ; XREF OUT: 0xFFF88058:unk_FFF88058
  FFF7BF5D  05FCFDFF          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7BF61  E46002            mov.l   [r6], 10h+var_8[sp]
  FFF7BF64  E5600103          mov.l   4[r6], 10h+var_4[sp]
  FFF7BF68  E302              mov.l   r2, 10h+var_10[sp]
  FFF7BF6A  A009              mov.l   r1, 10h+var_C[sp]
  FFF7BF6C  6286              add     #8, r6
  FFF7BF6E  A882              mov.l   10h+var_8[sp], r2
  FFF7BF70  A889              mov.l   10h+var_4[sp], r1
  FFF7BF72  EC04              mov.l   10h+var_10[sp], r4
  FFF7BF74  A80B              mov.l   10h+var_C[sp], r3
  FFF7BF76  EC68              mov.l   [r6], r8
  FFF7BF78  A86F              mov.l   4[r6], r7
  FFF7BF7A  05DFFDFF          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7BF7E  EF13              mov.l   r1, r3
  FFF7BF80  EF24              mov.l   r2, r4
  FFF7BF82  EF82              mov.l   r8, r2
  FFF7BF84  EF71              mov.l   r7, r1
  FFF7BF86  05B5F8FF          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7BF8A  6286              add     #8, r6
  FFF7BF8C  EC04              mov.l   10h+var_10[sp], r4
  FFF7BF8E  A80B              mov.l   10h+var_C[sp], r3
  FFF7BF90  EC68              mov.l   [r6], r8
  FFF7BF92  A86F              mov.l   4[r6], r7
  FFF7BF94  05C5FDFF          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7BF98  EF13              mov.l   r1, r3
  FFF7BF9A  EF24              mov.l   r2, r4
  FFF7BF9C  EF82              mov.l   r8, r2
  FFF7BF9E  EF71              mov.l   r7, r1
  FFF7BFA0  059BF8FF          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7BFA4  6286              add     #8, r6
  FFF7BFA6  EC04              mov.l   10h+var_10[sp], r4
  FFF7BFA8  A80B              mov.l   10h+var_C[sp], r3
  FFF7BFAA  EC68              mov.l   [r6], r8
  FFF7BFAC  A86F              mov.l   4[r6], r7
  FFF7BFAE  05ABFDFF          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7BFB2  EF13              mov.l   r1, r3
  FFF7BFB4  EF24              mov.l   r2, r4
  FFF7BFB6  EF82              mov.l   r8, r2
  FFF7BFB8  EF71              mov.l   r7, r1
  FFF7BFBA  0581F8FF          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7BFBE  6286              add     #8, r6
  FFF7BFC0  EC04              mov.l   10h+var_10[sp], r4
  FFF7BFC2  A80B              mov.l   10h+var_C[sp], r3
  FFF7BFC4  EC68              mov.l   [r6], r8
  FFF7BFC6  A86F              mov.l   4[r6], r7
  FFF7BFC8  0591FDFF          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7BFCC  EF13              mov.l   r1, r3
  FFF7BFCE  EF24              mov.l   r2, r4
  FFF7BFD0  EF82              mov.l   r8, r2
  FFF7BFD2  EF71              mov.l   r7, r1
  FFF7BFD4  0567F8FF          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7BFD8  6286              add     #8, r6
  FFF7BFDA  EC04              mov.l   10h+var_10[sp], r4
  FFF7BFDC  A80B              mov.l   10h+var_C[sp], r3
  FFF7BFDE  EC68              mov.l   [r6], r8
  FFF7BFE0  A86F              mov.l   4[r6], r7
  FFF7BFE2  0577FDFF          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7BFE6  EF13              mov.l   r1, r3
  FFF7BFE8  EF24              mov.l   r2, r4
  FFF7BFEA  EF82              mov.l   r8, r2
  FFF7BFEC  EF71              mov.l   r7, r1
  FFF7BFEE  054DF8FF          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7BFF2  6286              add     #8, r6
  FFF7BFF4  EC04              mov.l   10h+var_10[sp], r4
  FFF7BFF6  A80B              mov.l   10h+var_C[sp], r3
  FFF7BFF8  EC68              mov.l   [r6], r8
  FFF7BFFA  A86F              mov.l   4[r6], r7
  FFF7BFFC  055DFDFF          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7C000  EF13              mov.l   r1, r3
  FFF7C002  EF24              mov.l   r2, r4
  FFF7C004  EF82              mov.l   r8, r2
  FFF7C006  EF71              mov.l   r7, r1
  FFF7C008  0533F8FF          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7C00C  6286              add     #8, r6
  FFF7C00E  EC04              mov.l   10h+var_10[sp], r4
  FFF7C010  A80B              mov.l   10h+var_C[sp], r3
  FFF7C012  EC68              mov.l   [r6], r8
  FFF7C014  A86F              mov.l   4[r6], r7
  FFF7C016  0543FDFF          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7C01A  EF13              mov.l   r1, r3
  FFF7C01C  EF24              mov.l   r2, r4
  FFF7C01E  EF82              mov.l   r8, r2
  FFF7C020  EF71              mov.l   r7, r1
  FFF7C022  0519F8FF          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7C026  6286              add     #8, r6
  FFF7C028  EC04              mov.l   10h+var_10[sp], r4
  FFF7C02A  A80B              mov.l   10h+var_C[sp], r3
  FFF7C02C  EC68              mov.l   [r6], r8
  FFF7C02E  A86F              mov.l   4[r6], r7
  FFF7C030  0529FDFF          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7C034  EF13              mov.l   r1, r3
  FFF7C036  EF24              mov.l   r2, r4
  FFF7C038  EF82              mov.l   r8, r2
  FFF7C03A  EF71              mov.l   r7, r1
  FFF7C03C  05FFF7FF          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7C040  716508            add     #8, r6, r5
  FFF7C043  EC04              mov.l   10h+var_10[sp], r4
  FFF7C045  A80B              mov.l   10h+var_C[sp], r3
  FFF7C047  EC57              mov.l   [r5], r7
  FFF7C049  A85E              mov.l   4[r5], r6
  FFF7C04B  A082              mov.l   r2, 10h+var_8[sp]
  FFF7C04D  A089              mov.l   r1, 10h+var_4[sp]
  FFF7C04F  ED5B04            mov.l   10h[r5], r11
  FFF7C052  ED5A05            mov.l   14h[r5], r10
  FFF7C055  ED5902            mov.l   8[r5], r9
  FFF7C058  ED5803            mov.l   0Ch[r5], r8
  FFF7C05B  05FEFCFF          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7C05F  EF13              mov.l   r1, r3
  FFF7C061  EF24              mov.l   r2, r4
  FFF7C063  EF72              mov.l   r7, r2
  FFF7C065  EF61              mov.l   r6, r1
  FFF7C067  05D4F7FF          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7C06B  EC04              mov.l   10h+var_10[sp], r4
  FFF7C06D  A80B              mov.l   10h+var_C[sp], r3
  FFF7C06F  05EAFCFF          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7C073  EF13              mov.l   r1, r3
  FFF7C075  EF24              mov.l   r2, r4
  FFF7C077  EF92              mov.l   r9, r2
  FFF7C079  EF81              mov.l   r8, r1
  FFF7C07B  05C0F7FF          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7C07F  EC04              mov.l   10h+var_10[sp], r4
  FFF7C081  A80B              mov.l   10h+var_C[sp], r3
  FFF7C083  05D6FCFF          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7C087  EF13              mov.l   r1, r3
  FFF7C089  EF24              mov.l   r2, r4
  FFF7C08B  EFB2              mov.l   r11, r2
  FFF7C08D  EFA1              mov.l   r10, r1
  FFF7C08F  05ACF7FF          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7C093  EC04              mov.l   10h+var_10[sp], r4
  FFF7C095  A80B              mov.l   10h+var_C[sp], r3
  FFF7C097  05C2FCFF          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7C09B  6603              mov.l   #0, r3
  FFF7C09D  FB420000F03F      mov.l   #3FF00000h, r4
  FFF7C0A3  0598F7FF          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7C0A7  EFC4              mov.l   r12, r4
  FFF7C0A9  EFD3              mov.l   r13, r3
  FFF7C0AB  710010            add     #10h, sp, sp
  FFF7C0AE  6F6D              popm    r6-r13
  FFF7C0B0  04A9FCFF          bra.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
