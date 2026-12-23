; ============================================================================
; Function: sub_FFF59AB8
; Address:  0xFFF59AB8 - 0xFFF59B9F (size=231 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BBAA (sub_FFF1B9B1) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF5A085 (sub_FFF5A085) [Code_Near_Call]
;   -> 0xFFF57B0A (sub_FFF57B0A) [Code_Near_Call]
;   -> 0xFFF5A0B5 (sub_FFF5A0B5) [Code_Near_Call]
;   -> 0xFFF59D52 (sub_FFF59D52) [Code_Near_Call]
;   -> 0xFFF5A149 (sub_FFF5A149) [Code_Near_Call]
;   -> 0xFFF5A058 (sub_FFF5A058) [Code_Near_Call]
; ============================================================================

sub_FFF59AB8:
  ; XREF IN: 0xFFF1BBAA(Code_Near_Call)
  FFF59AB8  6E6C              pushm   r6-r12
  FFF59ABA  6080              sub     #8, sp
  FFF59ABC  FB820CD00000      mov.l   #byte_D00C, r8  ; XREF OUT: 0x0000D00C:byte_D00C
  FFF59AC2  EF81              mov.l   r8, r1
  FFF59AC4  6602              mov.l   #0, r2
  FFF59AC6  39BF05            bsr.w   sub_FFF5A085  ; XREF OUT: 0xFFF5A085:sub_FFF5A085
  FFF59AC9  FB122DF70000      mov.l   #byte_F72D, r1  ; XREF OUT: 0x0000F72D:byte_F72D
  FFF59ACF  6673              mov.l   #7, r3
  FFF59AD1  6602              mov.l   #0, r2
  FFF59AD3  7F88              sstr.b
  FFF59AD5  FB1234F70000      mov.l   #byte_F734, r1  ; XREF OUT: 0x0000F734:byte_F734
  FFF59ADB  6673              mov.l   #7, r3
  FFF59ADD  6602              mov.l   #0, r2
  FFF59ADF  7F88              sstr.b
  FFF59AE1  EF01              mov.l   sp, r1
  FFF59AE3  6683              mov.l   #8, r3
  FFF59AE5  754220            mov.l   #20h, r2 ; ' '
  FFF59AE8  7F88              sstr.b
  FFF59AEA  EF02              mov.l   sp, r2
  FFF59AEC  FB1299F80000      mov.l   #byte_F899, r1  ; XREF OUT: 0x0000F899:byte_F899
  FFF59AF2  0518E0FF          bsr.a   sub_FFF57B0A  ; XREF OUT: 0xFFF57B0A:sub_FFF57B0A
  FFF59AF6  FB2299F80000      mov.l   #byte_F899, r2  ; XREF OUT: 0x0000F899:byte_F899
  FFF59AFC  712107            add     #7, r2, r1
  FFF59AFF  6673              mov.l   #7, r3
  FFF59B01  7F8F              smovf
  FFF59B03  754932            mov.l   #32h, r9 ; '2'
  FFF59B06  661C              mov.l   #1, r12
  FFF59B08  FB6205FA0000      mov.l   #byte_FA05, r6  ; XREF OUT: 0x0000FA05:byte_FA05
  FFF59B0E  FBB23BF70000      mov.l   #byte_F73B, r11  ; XREF OUT: 0x0000F73B:byte_F73B
  FFF59B14  FBA2A7F80000      mov.l   #byte_F8A7, r10  ; XREF OUT: 0x0000F8A7:byte_F8A7
loc_FFF59B1A:
  ; XREF IN: 0xFFF59B97(Code_Near_Jump)
  FFF59B1A  5885              movu.b  [r8], r5
  FFF59B1C  7555FF            cmp     #-1, r5
  FFF59B1F  206C              beq.b   loc_FFF59B8B  ; XREF OUT: 0xFFF59B8B:loc_FFF59B8B
  FFF59B21  5BC7              movu.b  r12, r7
  FFF59B23  6602              mov.l   #0, r2
  FFF59B25  EF71              mov.l   r7, r1
  FFF59B27  398E05            bsr.w   sub_FFF5A0B5  ; XREF OUT: 0xFFF5A0B5:sub_FFF5A0B5
  FFF59B2A  EF72              mov.l   r7, r2
  FFF59B2C  392602            bsr.w   sub_FFF59D52  ; XREF OUT: 0xFFF59D52:sub_FFF59D52
  FFF59B2F  6604              mov.l   #0, r4
  FFF59B31  6613              mov.l   #1, r3
  FFF59B33  EF01              mov.l   sp, r1
  FFF59B35  EF72              mov.l   r7, r2
  FFF59B37  391206            bsr.w   sub_FFF5A149  ; XREF OUT: 0xFFF5A149:sub_FFF5A149
  FFF59B3A  EFB1              mov.l   r11, r1
  FFF59B3C  EF02              mov.l   sp, r2
  FFF59B3E  05CCDFFF          bsr.a   sub_FFF57B0A  ; XREF OUT: 0xFFF57B0A:sub_FFF57B0A
  FFF59B42  5885              movu.b  [r8], r5
  FFF59B44  6125              cmp     #2, r5
  FFF59B46  281F              bge.b   loc_FFF59B65  ; XREF OUT: 0xFFF59B65:loc_FFF59B65
  FFF59B48  6604              mov.l   #0, r4
  FFF59B4A  6643              mov.l   #4, r3
  FFF59B4C  EF01              mov.l   sp, r1
  FFF59B4E  EF72              mov.l   r7, r2
  FFF59B50  39F905            bsr.w   sub_FFF5A149  ; XREF OUT: 0xFFF5A149:sub_FFF5A149
  FFF59B53  5885              movu.b  [r8], r5
  FFF59B55  FB1299F80000      mov.l   #byte_F899, r1  ; XREF OUT: 0x0000F899:byte_F899
  FFF59B5B  6375              mul     #7, r5
  FFF59B5D  4B51              add     r5, r1
  FFF59B5F  EF02              mov.l   sp, r2
  FFF59B61  05A9DFFF          bsr.a   sub_FFF57B0A  ; XREF OUT: 0xFFF57B0A:sub_FFF57B0A
loc_FFF59B65:
  ; XREF IN: 0xFFF59B46(Code_Near_Jump)
  FFF59B65  6604              mov.l   #0, r4
  FFF59B67  6623              mov.l   #2, r3
  FFF59B69  EF01              mov.l   sp, r1
  FFF59B6B  EF72              mov.l   r7, r2
  FFF59B6D  39DC05            bsr.w   sub_FFF5A149  ; XREF OUT: 0xFFF5A149:sub_FFF5A149
  FFF59B70  EFA1              mov.l   r10, r1
  FFF59B72  EF02              mov.l   sp, r2
  FFF59B74  0596DFFF          bsr.a   sub_FFF57B0A  ; XREF OUT: 0xFFF57B0A:sub_FFF57B0A
  FFF59B78  6604              mov.l   #0, r4
  FFF59B7A  6633              mov.l   #3, r3
  FFF59B7C  EF01              mov.l   sp, r1
  FFF59B7E  EF72              mov.l   r7, r2
  FFF59B80  39C905            bsr.w   sub_FFF5A149  ; XREF OUT: 0xFFF5A149:sub_FFF5A149
  FFF59B83  EF61              mov.l   r6, r1
  FFF59B85  EF02              mov.l   sp, r2
  FFF59B87  0583DFFF          bsr.a   sub_FFF57B0A  ; XREF OUT: 0xFFF57B0A:sub_FFF57B0A
loc_FFF59B8B:
  ; XREF IN: 0xFFF59B1F(Code_Near_Jump)
  FFF59B8B  621C              add     #1, r12
  FFF59B8D  627A              add     #7, r10
  FFF59B8F  627B              add     #7, r11
  FFF59B91  6276              add     #7, r6
  FFF59B93  6218              add     #1, r8
  FFF59B95  6019              sub     #1, r9
  FFF59B97  2183              bne.b   loc_FFF59B1A  ; XREF OUT: 0xFFF59B1A:loc_FFF59B1A
  FFF59B99  39BF04            bsr.w   sub_FFF5A058  ; XREF OUT: 0xFFF5A058:sub_FFF5A058
  FFF59B9C  3F6C09            rtsd    #24h, r6-r12
