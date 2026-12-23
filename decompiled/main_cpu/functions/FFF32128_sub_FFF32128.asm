; ============================================================================
; Function: sub_FFF32128
; Address:  0xFFF32128 - 0xFFF321D3 (size=171 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2F471 (sub_FFF2F3DC) [Code_Near_Call]
;   <- 0xFFF321E2 (sub_FFF321D3) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF56332 (sub_FFF56332) [Code_Near_Call]
;   -> 0xFFF56322 (sub_FFF56322) [Code_Near_Call]
;   -> 0xFFF25044 (sub_FFF25044) [Code_Near_Call]
;   -> 0xFFF1B36A (sub_FFF1B36A) [Code_Near_Call]
;   -> 0xFFF28053 (sub_FFF28053) [Code_Near_Call]
; ============================================================================

sub_FFF32128:
  ; XREF IN: 0xFFF2F471(Code_Near_Call), 0xFFF321E2(Code_Near_Call)
  FFF32128  6E67              pushm   r6-r7
  FFF3212A  7100F0            add     #-10h, sp, sp
  FFF3212D  EC35              mov.l   [r3], r5
  FFF3212F  EF16              mov.l   r1, r6
  FFF32131  5C54              movu.w  [r5], r4
  FFF32133  5B27              movu.b  r2, r7
  FFF32135  FDA845            shar    #8, r4, r5
  FFF32138  C305              mov.b   r5, 10h+var_10[sp]
  FFF3213A  800C              mov.b   r4, 10h+var_F[sp]
  FFF3213C  EF02              mov.l   sp, r2
  FFF3213E  710104            add     #10h+var_C, sp, r1
  FFF32141  05F14102          bsr.a   sub_FFF56332  ; XREF OUT: 0xFFF56332:sub_FFF56332
  FFF32145  FBF24DC30000      mov.l   #byte_C34D, r15  ; XREF OUT: 0x0000C34D:byte_C34D
  FFF3214B  58F3              movu.b  [r15], r3
  FFF3214D  710204            add     #10h+var_C, sp, r2
  FFF32150  71010C            add     #10h+var_4, sp, r1
  FFF32153  6604              mov.l   #0, r4
  FFF32155  05CD4102          bsr.a   sub_FFF56322  ; XREF OUT: 0xFFF56322:sub_FFF56322
  FFF32159  B305              movu.b  10h+var_4[sp], r5
  FFF3215B  FB36D0            mov.l   #-30h, r3
  FFF3215E  B30C              movu.b  10h+var_3[sp], r4
  FFF32160  4B35              add     r3, r5
  FFF32162  6C45              shll    #4, r5
  FFF32164  4B34              add     r3, r4
  FFF32166  4B45              add     r4, r5
  FFF32168  C305              mov.b   r5, 10h+var_10[sp]
  FFF3216A  B385              movu.b  10h+var_2[sp], r5
  FFF3216C  B38C              movu.b  10h+var_1[sp], r4
  FFF3216E  4B35              add     r3, r5
  FFF32170  6C45              shll    #4, r5
  FFF32172  4B34              add     r3, r4
  FFF32174  4B45              add     r4, r5
  FFF32176  800D              mov.b   r5, 10h+var_F[sp]
  FFF32178  6040              sub     #4, sp
  FFF3217A  3C0206            mov.b   #6, 14h+var_12[sp]
  FFF3217D  F8090102          mov.w   #201h, 14h+var_14[sp]
  FFF32181  710208            add     #14h+var_C, sp, r2
  FFF32184  710104            add     #14h+var_10, sp, r1
  FFF32187  6624              mov.l   #2, r4
  FFF32189  6613              mov.l   #1, r3
  FFF3218B  05B92EFF          bsr.a   sub_FFF25044  ; XREF OUT: 0xFFF25044:sub_FFF25044
  FFF3218F  6240              add     #4, sp
  FFF32191  FBF24DC30000      mov.l   #byte_C34D, r15  ; XREF OUT: 0x0000C34D:byte_C34D
  FFF32197  58F5              movu.b  [r15], r5
  FFF32199  6105              cmp     #0, r5
  FFF3219B  10                beq.s   loc_FFF321A3  ; XREF OUT: 0xFFF321A3:loc_FFF321A3
  FFF3219C  3C0627            mov.b   #27h, 10h+var_A[sp] ; '''
  FFF3219F  3C0922            mov.b   #22h, 10h+var_7[sp] ; '"'
  FFF321A2  0F                bra.s   loc_FFF321A9  ; XREF OUT: 0xFFF321A9:loc_FFF321A9
loc_FFF321A3:
  ; XREF IN: 0xFFF3219B(Code_Near_Jump)
  FFF321A3  3C062E            mov.b   #2Eh, 10h+var_A[sp] ; '.'
  FFF321A6  3C0927            mov.b   #27h, 10h+var_7[sp] ; '''
loc_FFF321A9:
  ; XREF IN: 0xFFF321A2(Code_Near_Jump)
  FFF321A9  EF73              mov.l   r7, r3
  FFF321AB  EF61              mov.l   r6, r1
  FFF321AD  754220            mov.l   #20h, r2 ; ' '
  FFF321B0  7F88              sstr.b
  FFF321B2  710204            add     #10h+var_C, sp, r2
  FFF321B5  6663              mov.l   #6, r3
  FFF321B7  EF61              mov.l   r6, r1
  FFF321B9  7F8F              smovf
  FFF321BB  EF61              mov.l   r6, r1
  FFF321BD  EF72              mov.l   r7, r2
  FFF321BF  05AB91FE          bsr.a   sub_FFF1B36A  ; XREF OUT: 0xFFF1B36A:sub_FFF1B36A
  FFF321C3  EF12              mov.l   r1, r2
  FFF321C5  6644              mov.l   #4, r4
  FFF321C7  754320            mov.l   #20h, r3 ; ' '
  FFF321CA  EF61              mov.l   r6, r1
  FFF321CC  05875EFF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF321D0  3F6706            rtsd    #18h, r6-r7
