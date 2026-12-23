; ============================================================================
; Function: sub_FFF2CF83
; Address:  0xFFF2CF83 - 0xFFF2D01A (size=151 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2D052 (sub_FFF2D041) [Code_Near_Call]
;   <- 0xFFF2E56F (sub_FFF38DB3) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF3F4D5 (sub_FFF3F4D5) [Code_Near_Call]
;   -> 0xFFF29C03 (sub_FFF29C03) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9E9D0: 'API710,DSTAR*'
; ============================================================================

sub_FFF2CF83:
  ; XREF IN: 0xFFF2D052(Code_Near_Call), 0xFFF2E56F(Code_Near_Call)
  FFF2CF83  7EA6              push.l  r6
  FFF2CF85  5B15              movu.b  r1, r5
  FFF2CF87  FB62585BF8FF      mov.l   #unk_FFF85B58, r6  ; XREF OUT: 0xFFF85B58:unk_FFF85B58
  FFF2CF8D  751524            mul     #24h, r5 ; '$'
  FFF2CF90  4B56              add     r5, r6
  FFF2CF92  B16D              movu.b  5[r6], r5
  FFF2CF94  6115              cmp     #1, r5
  FFF2CF96  2018              beq.b   loc_FFF2CFAE  ; XREF OUT: 0xFFF2CFAE:loc_FFF2CFAE
  FFF2CF98  6125              cmp     #2, r5
  FFF2CF9A  201F              beq.b   loc_FFF2CFB9  ; XREF OUT: 0xFFF2CFB9:loc_FFF2CFB9
  FFF2CF9C  6135              cmp     #3, r5
  FFF2CF9E  2045              beq.b   loc_FFF2CFE3  ; XREF OUT: 0xFFF2CFE3:loc_FFF2CFE3
  FFF2CFA0  6145              cmp     #4, r5
  FFF2CFA2  2063              beq.b   loc_FFF2D005  ; XREF OUT: 0xFFF2D005:loc_FFF2D005
  FFF2CFA4  6155              cmp     #5, r5
  FFF2CFA6  2066              beq.b   loc_FFF2D00C  ; XREF OUT: 0xFFF2D00C:loc_FFF2D00C
  FFF2CFA8  6165              cmp     #6, r5
  FFF2CFAA  2068              beq.b   loc_FFF2D012  ; XREF OUT: 0xFFF2D012:loc_FFF2D012
  FFF2CFAC  2E6B              bra.b   loc_FFF2D017  ; XREF OUT: 0xFFF2D017:loc_FFF2D017
loc_FFF2CFAE:
  ; XREF IN: 0xFFF2CF96(Code_Near_Jump)
  FFF2CFAE  EC61              mov.l   [r6], r1
  FFF2CFB0  B163              movu.b  4[r6], r3
  FFF2CFB2  754220            mov.l   #20h, r2 ; ' '
  FFF2CFB5  7F88              sstr.b
  FFF2CFB7  2E60              bra.b   loc_FFF2D017  ; XREF OUT: 0xFFF2D017:loc_FFF2D017
loc_FFF2CFB9:
  ; XREF IN: 0xFFF2CF9A(Code_Near_Jump)
  FFF2CFB9  EC61              mov.l   [r6], r1
  FFF2CFBB  B163              movu.b  4[r6], r3
  FFF2CFBD  754220            mov.l   #20h, r2 ; ' '
  FFF2CFC0  7F88              sstr.b
  FFF2CFC2  FB12D0E9F9FF      mov.l   #aApi710Dstar, r1; "API710,DSTAR*"  ; XREF OUT: 0xFFF9E9D0:aApi710Dstar
  FFF2CFC8  6602              mov.l   #0, r2
  FFF2CFCA  FB36FF            mov.l   #-1, r3
  FFF2CFCD  EC66              mov.l   [r6], r6
  FFF2CFCF  7F80              suntil.b
  FFF2CFD1  FB56FE            mov.l   #-2, r5
  FFF2CFD4  FF0335            sub     r3, r5, r3
  FFF2CFD7  FB22D0E9F9FF      mov.l   #aApi710Dstar, r2; "API710,DSTAR*"  ; XREF OUT: 0xFFF9E9D0:aApi710Dstar
  FFF2CFDD  EF61              mov.l   r6, r1
  FFF2CFDF  7F8F              smovf
  FFF2CFE1  2E36              bra.b   loc_FFF2D017  ; XREF OUT: 0xFFF2D017:loc_FFF2D017
loc_FFF2CFE3:
  ; XREF IN: 0xFFF2CF9E(Code_Near_Jump)
  FFF2CFE3  05511901          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF2CFE7  052B1A01          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF2CFEB  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF2CFF1  EC41              mov.l   [r4], r1
  FFF2CFF3  05E22401          bsr.a   sub_FFF3F4D5  ; XREF OUT: 0xFFF3F4D5:sub_FFF3F4D5
  FFF2CFF7  050CCCFF          bsr.a   sub_FFF29C03  ; XREF OUT: 0xFFF29C03:sub_FFF29C03
  FFF2CFFB  FB42CBD50000      mov.l   #byte_D5CB, r4  ; XREF OUT: 0x0000D5CB:byte_D5CB
  FFF2D001  E341              mov.l   r1, [r4]
  FFF2D003  2E14              bra.b   loc_FFF2D017  ; XREF OUT: 0xFFF2D017:loc_FFF2D017
loc_FFF2D005:
  ; XREF IN: 0xFFF2CFA2(Code_Near_Jump)
  FFF2D005  EC65              mov.l   [r6], r5
  FFF2D007  F85400            mov.b   #0, [r5]
  FFF2D00A  2E0D              bra.b   loc_FFF2D017  ; XREF OUT: 0xFFF2D017:loc_FFF2D017
loc_FFF2D00C:
  ; XREF IN: 0xFFF2CFA6(Code_Near_Jump)
  FFF2D00C  EC65              mov.l   [r6], r5
  FFF2D00E  F85500            mov.w   #0, [r5]
  FFF2D011  0E                bra.s   loc_FFF2D017  ; XREF OUT: 0xFFF2D017:loc_FFF2D017
loc_FFF2D012:
  ; XREF IN: 0xFFF2CFAA(Code_Near_Jump)
  FFF2D012  EC65              mov.l   [r6], r5
  FFF2D014  F85600            mov.l   #0, [r5]
loc_FFF2D017:
  ; XREF IN: 0xFFF2CFAC(Code_Near_Jump), 0xFFF2CFB7(Code_Near_Jump), 0xFFF2CFE1(Code_Near_Jump), 0xFFF2D003(Code_Near_Jump), 0xFFF2D00A(Code_Near_Jump), 0xFFF2D011(Code_Near_Jump)
  FFF2D017  3F6601            rtsd    #4, r6-r6
