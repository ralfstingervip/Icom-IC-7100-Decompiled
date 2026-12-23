; ============================================================================
; Function: sub_FFF58AF2
; Address:  0xFFF58AF2 - 0xFFF58C34 (size=322 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF58C34 (sub_FFF58C34) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF5C6E0 (sub_FFF5C6E0) [Code_Near_Call]
;   -> 0xFFF50768 (sub_FFF50768) [Code_Near_Call]
;   -> 0xFFF1AAA0 (sub_FFF1AAA0) [Code_Near_Call]
;   -> 0xFFF5934D (sub_FFF5934D) [Code_Near_Call]
; ============================================================================

sub_FFF58AF2:
  ; XREF IN: 0xFFF58C34(Code_Near_Call)
  FFF58AF2  6E6C              pushm   r6-r12
  FFF58AF4  72007CFF          add     #-84h, sp, sp
  FFF58AF8  EF01              mov.l   sp, r1
  FFF58AFA  6683              mov.l   #8, r3
  FFF58AFC  754220            mov.l   #20h, r2 ; ' '
  FFF58AFF  FB9EFFFF00        mov.l   #byte_FFFF, r9  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF58B04  7F88              sstr.b
  FFF58B06  6605              mov.l   #0, r5
  FFF58B08  FBA26C430000      mov.l   #byte_436C, r10  ; XREF OUT: 0x0000436C:byte_436C
  FFF58B0E  FBC26A430000      mov.l   #byte_436A, r12  ; XREF OUT: 0x0000436A:byte_436A
  FFF58B14  D3A5              mov.w   r5, [r10]
  FFF58B16  D3C5              mov.w   r5, [r12]
  FFF58B18  FB126E430000      mov.l   #byte_436E, r1  ; XREF OUT: 0x0000436E:byte_436E
  FFF58B1E  FB3A0807          mov.l   #708h, r3
  FFF58B22  7542FF            mov.l   #-1, r2
  FFF58B25  7F88              sstr.b
  FFF58B27  754671            mov.l   #71h, r6 ; 'q'
  FFF58B2A  FB1212630000      mov.l   #byte_6312, r1  ; XREF OUT: 0x00006312:byte_6312
  FFF58B30  EF63              mov.l   r6, r3
  FFF58B32  7542FF            mov.l   #-1, r2
  FFF58B35  7F88              sstr.b
  FFF58B37  FB1283630000      mov.l   #byte_6383, r1  ; XREF OUT: 0x00006383:byte_6383
  FFF58B3D  EF63              mov.l   r6, r3
  FFF58B3F  6602              mov.l   #0, r2
  FFF58B41  7F88              sstr.b
  FFF58B43  FB12F4630000      mov.l   #byte_63F4, r1  ; XREF OUT: 0x000063F4:byte_63F4
  FFF58B49  EF63              mov.l   r6, r3
  FFF58B4B  6602              mov.l   #0, r2
  FFF58B4D  7F88              sstr.b
  FFF58B4F  FB1265640000      mov.l   #byte_6465, r1  ; XREF OUT: 0x00006465:byte_6465
  FFF58B55  EF63              mov.l   r6, r3
  FFF58B57  6602              mov.l   #0, r2
  FFF58B59  7F88              sstr.b
  FFF58B5B  FBB2D6640000      mov.l   #byte_64D6, r11  ; XREF OUT: 0x000064D6:byte_64D6
  FFF58B61  EFB1              mov.l   r11, r1
  FFF58B63  EF63              mov.l   r6, r3
  FFF58B65  7542FF            mov.l   #-1, r2
  FFF58B68  7F88              sstr.b
  FFF58B6A  FB1247650000      mov.l   #byte_6547, r1  ; XREF OUT: 0x00006547:byte_6547
  FFF58B70  FB3A8403          mov.l   #384h, r3
  FFF58B74  7542FF            mov.l   #-1, r2
  FFF58B77  7F88              sstr.b
  FFF58B79  6607              mov.l   #0, r7
  FFF58B7B  05653B00          bsr.a   sub_FFF5C6E0  ; XREF OUT: 0xFFF5C6E0:sub_FFF5C6E0
  FFF58B7F  6605              mov.l   #0, r5
  FFF58B81  9105              mov.w   r5, 84h+var_7C[sp]
  FFF58B83  8285              mov.b   r5, 84h+var_7A[sp]
  FFF58B85  F9020599C70000    mov.l   #byte_C799, 84h+var_70[sp]  ; XREF OUT: 0x0000C799:byte_C799
  FFF58B8C  F9090C0807        mov.w   #708h, 84h+var_6C[sp]
  FFF58B91  3C0C05            mov.b   #5, 84h+var_78[sp]
  FFF58B94  710108            add     #84h+var_7C, sp, r1
  FFF58B97  05D17BFF          bsr.a   sub_FFF50768  ; XREF OUT: 0xFFF50768:sub_FFF50768
  FFF58B9B  FB8A8403          mov.l   #384h, r8
loc_FFF58B9F:
  ; XREF IN: 0xFFF58C2E(Code_Near_Jump)
  FFF58B9F  FBF299C70000      mov.l   #byte_C799, r15  ; XREF OUT: 0x0000C799:byte_C799
  FFF58BA5  FED7F5            movu.w  [r7, r15], r5
  FFF58BA8  76058403          cmp     #384h, r5
  FFF58BAC  2305              bltu.b  loc_FFF58BB1  ; XREF OUT: 0xFFF58BB1:loc_FFF58BB1
  FFF58BAE  388300            bra.w   loc_FFF58C31  ; XREF OUT: 0xFFF58C31:loc_FFF58C31
loc_FFF58BB1:
  ; XREF IN: 0xFFF58BAC(Code_Near_Jump)
  FFF58BB1  FDC174            shll    #1, r7, r4
  FFF58BB4  FB5297C70000      mov.l   #byte_C797, r5  ; XREF OUT: 0x0000C797:byte_C797
  FFF58BBA  4B45              add     r4, r5
  FFF58BBC  B85E              movu.w  2[r5], r6
  FFF58BBE  6605              mov.l   #0, r5
  FFF58BC0  D7052E            mov.w   r5, 84h+var_28[sp]
  FFF58BC3  C7055E            mov.b   r5, 84h+var_26[sp]
  FFF58BC6  C70560            mov.b   r5, 84h+var_24[sp]
  FFF58BC9  71051C            add     #84h+var_68, sp, r5
  FFF58BCC  D70632            mov.w   r6, 84h+var_20[sp]
  FFF58BCF  A685              mov.l   r5, 84h+var_1C[sp]
  FFF58BD1  71015C            add     #84h+var_28, sp, r1
  FFF58BD4  05947BFF          bsr.a   sub_FFF50768  ; XREF OUT: 0xFFF50768:sub_FFF50768
  FFF58BD8  710559            add     #84h+var_2B, sp, r5
  FFF58BDB  5C53              movu.w  [r5], r3
  FFF58BDD  76038403          cmp     #384h, r3
  FFF58BE1  2233              bgeu.b  loc_FFF58C14  ; XREF OUT: 0xFFF58C14:loc_FFF58C14
  FFF58BE3  5F99              movu.w  r9, r9
  FFF58BE5  4739              cmp     r3, r9
  FFF58BE7  202D              beq.b   loc_FFF58C14  ; XREF OUT: 0xFFF58C14:loc_FFF58C14
  FFF58BE9  6605              mov.l   #0, r5
  FFF58BEB  D70538            mov.w   r5, 84h+var_14[sp]
  FFF58BEE  C70572            mov.b   r5, 84h+var_12[sp]
  FFF58BF1  F9047403          mov.b   #3, 84h+var_10[sp]
  FFF58BF5  D7033C            mov.w   r3, 84h+var_C[sp]
  FFF58BF8  A788              mov.l   sp, 84h+var_8[sp]
  FFF58BFA  F9054008          mov.w   #8, 84h+var_4[sp]
  FFF58BFE  710170            add     #84h+var_14, sp, r1
  FFF58C01  EF39              mov.l   r3, r9
  FFF58C03  05657BFF          bsr.a   sub_FFF50768  ; XREF OUT: 0xFFF50768:sub_FFF50768
  FFF58C07  710459            add     #84h+var_2B, sp, r4
  FFF58C0A  5C42              movu.w  [r4], r2
  FFF58C0C  6603              mov.l   #0, r3
  FFF58C0E  EFB1              mov.l   r11, r1
  FFF58C10  05901EFC          bsr.a   sub_FFF1AAA0  ; XREF OUT: 0xFFF1AAA0:sub_FFF1AAA0
loc_FFF58C14:
  ; XREF IN: 0xFFF58BE1(Code_Near_Jump), 0xFFF58BE7(Code_Near_Jump)
  FFF58C14  EF02              mov.l   sp, r2
  FFF58C16  71011C            add     #84h+var_68, sp, r1
  FFF58C19  EF63              mov.l   r6, r3
  FFF58C1B  393207            bsr.w   sub_FFF5934D  ; XREF OUT: 0xFFF5934D:sub_FFF5934D
  FFF58C1E  5CA5              movu.w  [r10], r5
  FFF58C20  6217              add     #1, r7
  FFF58C22  6215              add     #1, r5
  FFF58C24  D3A5              mov.w   r5, [r10]
  FFF58C26  5CC5              movu.w  [r12], r5
  FFF58C28  6215              add     #1, r5
  FFF58C2A  D3C5              mov.w   r5, [r12]
  FFF58C2C  6018              sub     #1, r8
  FFF58C2E  3B71FF            bne.w   loc_FFF58B9F  ; XREF OUT: 0xFFF58B9F:loc_FFF58B9F
loc_FFF58C31:
  ; XREF IN: 0xFFF58BAE(Code_Near_Jump)
  FFF58C31  3F6C28            rtsd    #0A0h, r6-r12
