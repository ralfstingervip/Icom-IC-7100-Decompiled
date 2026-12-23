; ============================================================================
; Function: sub_FFF604CE
; Address:  0xFFF604CE - 0xFFF60606 (size=312 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF60C57 (sub_FFF60775) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF5D1D9 (sub_FFF5D1D9) [Code_Near_Call]
;   -> 0xFFF1AE70 (sub_FFF1AE70) [Code_Near_Call]
;   -> 0xFFF1AF11 (sub_FFF1AF11) [Code_Near_Call]
;   -> 0xFFF7AA96 (sub_FFF7AA96) [Code_Near_Call]
;   -> 0xFFF5D1E4 (sub_FFF5D1E4) [Code_Near_Call]
; ============================================================================

sub_FFF604CE:
  ; XREF IN: 0xFFF60C57(Code_Near_Call)
  FFF604CE  6E69              pushm   r6-r9
  FFF604D0  60C0              sub     #0Ch, sp
  FFF604D2  EF35              mov.l   r3, r5
  FFF604D4  EF1F              mov.l   r1, r15
  FFF604D6  B32B              movu.b  0Dh[r2], r3
  FFF604D8  EF29              mov.l   r2, r9
  FFF604DA  EF51              mov.l   r5, r1
  FFF604DC  EFF2              mov.l   r15, r2
  FFF604DE  EF47              mov.l   r4, r7
  FFF604E0  39F9CC            bsr.w   sub_FFF5D1D9  ; XREF OUT: 0xFFF5D1D9:sub_FFF5D1D9
  FFF604E3  6101              cmp     #0, r1
  FFF604E5  3A1E01            beq.w   loc_FFF60603  ; XREF OUT: 0xFFF60603:loc_FFF60603
  FFF604E8  AB04              mov.l   0Ch+arg_10[sp], r4
  FFF604EA  EC45              mov.l   [r4], r5
  FFF604EC  6215              add     #1, r5
  FFF604EE  E345              mov.l   r5, [r4]
  FFF604F0  AA84              mov.l   0Ch+arg_8[sp], r4
  FFF604F2  EC45              mov.l   [r4], r5
  FFF604F4  06899505          add     14h[r9].l, r5
  FFF604F8  E345              mov.l   r5, [r4]
  FFF604FA  AB84              mov.l   0Ch+arg_18[sp], r4
  FFF604FC  EC45              mov.l   [r4], r5
  FFF604FE  755513            cmp     #13h, r5
  FFF60501  2805              bge.b   loc_FFF60506  ; XREF OUT: 0xFFF60506:loc_FFF60506
  FFF60503  38E800            bra.w   loc_FFF605EB  ; XREF OUT: 0xFFF605EB:loc_FFF605EB
loc_FFF60506:
  ; XREF IN: 0xFFF60501(Code_Near_Jump)
  FFF60506  ED080F            mov.l   0Ch+arg_1C[sp], r8
  FFF60509  6662              mov.l   #6, r2
  FFF6050B  718609            add     #9, r8, r6
  FFF6050E  EF61              mov.l   r6, r1
  FFF60510  0560A9FB          bsr.a   sub_FFF1AE70  ; XREF OUT: 0xFFF1AE70:sub_FFF1AE70
  FFF60514  6101              cmp     #0, r1
  FFF60516  3AD500            beq.w   loc_FFF605EB  ; XREF OUT: 0xFFF605EB:loc_FFF605EB
  FFF60519  6682              mov.l   #8, r2
  FFF6051B  EF81              mov.l   r8, r1
  FFF6051D  0553A9FB          bsr.a   sub_FFF1AE70  ; XREF OUT: 0xFFF1AE70:sub_FFF1AE70
  FFF60521  6101              cmp     #0, r1
  FFF60523  3AC800            beq.w   loc_FFF605EB  ; XREF OUT: 0xFFF605EB:loc_FFF605EB
  FFF60526  EF01              mov.l   sp, r1
  FFF60528  6643              mov.l   #4, r3
  FFF6052A  EF82              mov.l   r8, r2
  FFF6052C  05E5A9FB          bsr.a   sub_FFF1AF11  ; XREF OUT: 0xFFF1AF11:sub_FFF1AF11
  FFF60530  5804              movu.b  0Ch+var_C[sp], r4
  FFF60532  718204            add     #4, r8, r2
  FFF60535  751464            mul     #64h, r4 ; 'd'
  FFF60538  490401            add     0Ch+var_B[sp], r4
  FFF6053B  910C              mov.w   r4, 0Ch+var_2[sp]
  FFF6053D  710108            add     #0Ch+var_4, sp, r1
  FFF60540  6623              mov.l   #2, r3
  FFF60542  05CFA9FB          bsr.a   sub_FFF1AF11  ; XREF OUT: 0xFFF1AF11:sub_FFF1AF11
  FFF60546  718206            add     #6, r8, r2
  FFF60549  710107            add     #0Ch+var_5, sp, r1
  FFF6054C  6623              mov.l   #2, r3
  FFF6054E  05C3A9FB          bsr.a   sub_FFF1AF11  ; XREF OUT: 0xFFF1AF11:sub_FFF1AF11
  FFF60552  EF62              mov.l   r6, r2
  FFF60554  710106            add     #0Ch+var_6, sp, r1
  FFF60557  6623              mov.l   #2, r3
  FFF60559  05B8A9FB          bsr.a   sub_FFF1AF11  ; XREF OUT: 0xFFF1AF11:sub_FFF1AF11
  FFF6055D  71820B            add     #0Bh, r8, r2
  FFF60560  710105            add     #0Ch+var_7, sp, r1
  FFF60563  6623              mov.l   #2, r3
  FFF60565  05ACA9FB          bsr.a   sub_FFF1AF11  ; XREF OUT: 0xFFF1AF11:sub_FFF1AF11
  FFF60569  71820D            add     #0Dh, r8, r2
  FFF6056C  710104            add     #0Ch+var_8, sp, r1
  FFF6056F  6623              mov.l   #2, r3
  FFF60571  05A0A9FB          bsr.a   sub_FFF1AF11  ; XREF OUT: 0xFFF1AF11:sub_FFF1AF11
  FFF60575  710104            add     #0Ch+var_8, sp, r1
  FFF60578  051EA501          bsr.a   sub_FFF7AA96  ; XREF OUT: 0xFFF7AA96:sub_FFF7AA96
  FFF6057C  EF16              mov.l   r1, r6
  FFF6057E  7501FF            cmp     #-1, r1
  FFF60581  206A              beq.b   loc_FFF605EB  ; XREF OUT: 0xFFF605EB:loc_FFF605EB
  FFF60583  AA0C              mov.l   0Ch+arg_4[sp], r4
  FFF60585  068446            cmp     [r4].l, r6
  FFF60588  2214              bgeu.b  loc_FFF6059C  ; XREF OUT: 0xFFF6059C:loc_FFF6059C
  FFF6058A  A87D              mov.l   4[r7], r5
  FFF6058C  7505FF            cmp     #-1, r5
  FFF6058F  15                beq.s   loc_FFF60594  ; XREF OUT: 0xFFF60594:loc_FFF60594
  FFF60590  4765              cmp     r6, r5
  FFF60592  2259              bgeu.b  loc_FFF605EB  ; XREF OUT: 0xFFF605EB:loc_FFF605EB
loc_FFF60594:
  ; XREF IN: 0xFFF6058F(Code_Near_Jump)
  FFF60594  AA8D              mov.l   0Ch+arg_C[sp], r5
  FFF60596  E057              mov.l   [r5], [r7]
  FFF60598  A07E              mov.l   r6, 4[r7]
  FFF6059A  2E51              bra.b   loc_FFF605EB  ; XREF OUT: 0xFFF605EB:loc_FFF605EB
loc_FFF6059C:
  ; XREF IN: 0xFFF60588(Code_Near_Jump)
  FFF6059C  ED0F08            mov.l   0Ch+arg_0[sp], r15
  FFF6059F  6603              mov.l   #0, r3
  FFF605A1  71F204            add     #4, r15, r2
loc_FFF605A4:
  ; XREF IN: 0xFFF605E9(Code_Near_Jump)
  FFF605A4  713401            add     #1, r3, r4
  FFF605A7  068426            cmp     [r2].l, r6
  FFF605AA  2237              bgeu.b  loc_FFF605E1  ; XREF OUT: 0xFFF605E1:loc_FFF605E1
  FFF605AC  5B33              movu.b  r3, r3
  FFF605AE  FDC337            shll    #3, r3, r7
  FFF605B1  6213              add     #1, r3
  FFF605B3  6682              mov.l   #8, r2
  FFF605B5  6C33              shll    #3, r3
  FFF605B7  4342              sub     r4, r2
  FFF605B9  4BF7              add     r15, r7
  FFF605BB  4B3F              add     r3, r15
  FFF605BD  5B23              movu.b  r2, r3
  FFF605BF  6C33              shll    #3, r3
  FFF605C1  477F              cmp     r7, r15
  FFF605C3  2A0A              bgt.b   loc_FFF605CD  ; XREF OUT: 0xFFF605CD:loc_FFF605CD
  FFF605C5  EFF1              mov.l   r15, r1
  FFF605C7  EF72              mov.l   r7, r2
  FFF605C9  7F8F              smovf
  FFF605CB  2E0E              bra.b   loc_FFF605D9  ; XREF OUT: 0xFFF605D9:loc_FFF605D9
loc_FFF605CD:
  ; XREF IN: 0xFFF605C3(Code_Near_Jump)
  FFF605CD  FF21F3            add     r15, r3, r1
  FFF605D0  FF2273            add     r7, r3, r2
  FFF605D3  6011              sub     #1, r1
  FFF605D5  6012              sub     #1, r2
  FFF605D7  7F8B              smovb
loc_FFF605D9:
  ; XREF IN: 0xFFF605CB(Code_Near_Jump)
  FFF605D9  AA8D              mov.l   0Ch+arg_C[sp], r5
  FFF605DB  E057              mov.l   [r5], [r7]
  FFF605DD  A07E              mov.l   r6, 4[r7]
  FFF605DF  2E0C              bra.b   loc_FFF605EB  ; XREF OUT: 0xFFF605EB:loc_FFF605EB
loc_FFF605E1:
  ; XREF IN: 0xFFF605AA(Code_Near_Jump)
  FFF605E1  EF43              mov.l   r4, r3
  FFF605E3  5B44              movu.b  r4, r4
  FFF605E5  6282              add     #8, r2
  FFF605E7  6184              cmp     #8, r4
  FFF605E9  29BB              blt.b   loc_FFF605A4  ; XREF OUT: 0xFFF605A4:loc_FFF605A4
loc_FFF605EB:
  ; XREF IN: 0xFFF60503(Code_Near_Jump), 0xFFF60516(Code_Near_Jump), 0xFFF60523(Code_Near_Jump), 0xFFF60581(Code_Near_Jump), 0xFFF60592(Code_Near_Jump), 0xFFF6059A(Code_Near_Jump), 0xFFF605DF(Code_Near_Jump)
  FFF605EB  AB0D              mov.l   0Ch+arg_14[sp], r5
  FFF605ED  DD9206            mov.w   0Ch[r9], r2
  FFF605F0  EC53              mov.l   [r5], r3
  FFF605F2  6042              sub     #4, r2
  FFF605F4  ED9102            mov.l   8[r9], r1
  FFF605F7  5B22              movu.b  r2, r2
  FFF605F9  39EBCB            bsr.w   sub_FFF5D1E4  ; XREF OUT: 0xFFF5D1E4:sub_FFF5D1E4
  FFF605FC  AB0D              mov.l   0Ch+arg_14[sp], r5
  FFF605FE  E351              mov.l   r1, [r5]
  FFF60600  3F6907            rtsd    #1Ch, r6-r9
loc_FFF60603:
  ; XREF IN: 0xFFF604E5(Code_Near_Jump)
  FFF60603  3F6907            rtsd    #1Ch, r6-r9
