; ============================================================================
; Function: sub_FFF341FC
; Address:  0xFFF341FC - 0xFFF342AD (size=177 bytes, chunks=1)
; Callees (13):
;   -> 0xFFF51487 (sub_FFF51487) [Code_Near_Call]
;   -> 0xFFF51462 (sub_FFF51462) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
;   -> 0xFFF5146C (sub_FFF5146C) [Code_Near_Call]
;   -> 0xFFF4CC86 (sub_FFF4CC86) [Code_Near_Call]
;   -> 0xFFF4D040 (sub_FFF4D040) [Code_Near_Call]
;   -> 0xFFF3C2D6 (sub_FFF3C2D6) [Code_Near_Call]
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF514A8 (sub_FFF514A8) [Code_Near_Call]
;   -> 0xFFF57B0A (sub_FFF57B0A) [Code_Near_Call]
;   -> 0xFFF3EEFF (sub_FFF3EEFF) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
; ============================================================================

sub_FFF341FC:
  ; XREF IN: 0xFFF7FCB4(Data_Offset)
  FFF341FC  6E67              pushm   r6-r7
  FFF341FE  7100F0            add     #-10h, sp, sp
  FFF34201  FB42FBAA0000      mov.l   #byte_AAFB, r4  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF34207  5841              movu.b  [r4], r1
  FFF34209  057ED201          bsr.a   sub_FFF51487  ; XREF OUT: 0xFFF51487:sub_FFF51487
  FFF3420D  0555D201          bsr.a   sub_FFF51462  ; XREF OUT: 0xFFF51462:sub_FFF51462
  FFF34211  6101              cmp     #0, r1
  FFF34213  210C              bne.b   loc_FFF3421F  ; XREF OUT: 0xFFF3421F:loc_FFF3421F
  FFF34215  754195            mov.l   #-6Bh, r1
  FFF34218  05D57E00          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF3421C  3F6706            rtsd    #18h, r6-r7
loc_FFF3421F:
  ; XREF IN: 0xFFF34213(Code_Near_Jump)
  FFF3421F  FB42FBAA0000      mov.l   #byte_AAFB, r4  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF34225  5847              movu.b  [r4], r7
  FFF34227  0545D201          bsr.a   sub_FFF5146C  ; XREF OUT: 0xFFF5146C:sub_FFF5146C
  FFF3422B  EF16              mov.l   r1, r6
  FFF3422D  0535D201          bsr.a   sub_FFF51462  ; XREF OUT: 0xFFF51462:sub_FFF51462
  FFF34231  6121              cmp     #2, r1
  FFF34233  200C              beq.b   loc_FFF3423F  ; XREF OUT: 0xFFF3423F:loc_FFF3423F
  FFF34235  6111              cmp     #1, r1
  FFF34237  2019              beq.b   loc_FFF34250  ; XREF OUT: 0xFFF34250:loc_FFF34250
  FFF34239  6131              cmp     #3, r1
  FFF3423B  202B              beq.b   loc_FFF34266  ; XREF OUT: 0xFFF34266:loc_FFF34266
  FFF3423D  2E6D              bra.b   loc_FFF342AA  ; XREF OUT: 0xFFF342AA:loc_FFF342AA
loc_FFF3423F:
  ; XREF IN: 0xFFF34233(Code_Near_Jump)
  FFF3423F  FB52FC080000      mov.l   #byte_8FC, r5  ; XREF OUT: 0x000008FC:byte_8FC
  FFF34245  FED752            movu.w  [r7, r5], r2
  FFF34248  EF61              mov.l   r6, r1
  FFF3424A  053C8A01          bsr.a   sub_FFF4CC86  ; XREF OUT: 0xFFF4CC86:sub_FFF4CC86
  FFF3424E  2E11              bra.b   loc_FFF3425F  ; XREF OUT: 0xFFF3425F:loc_FFF3425F
loc_FFF34250:
  ; XREF IN: 0xFFF34237(Code_Near_Jump)
  FFF34250  FB52FC080000      mov.l   #byte_8FC, r5  ; XREF OUT: 0x000008FC:byte_8FC
  FFF34256  FED752            movu.w  [r7, r5], r2
  FFF34259  EF61              mov.l   r6, r1
  FFF3425B  05E58D01          bsr.a   sub_FFF4D040  ; XREF OUT: 0xFFF4D040:sub_FFF4D040
loc_FFF3425F:
  ; XREF IN: 0xFFF3424E(Code_Near_Jump)
  FFF3425F  05778000          bsr.a   sub_FFF3C2D6  ; XREF OUT: 0xFFF3C2D6:sub_FFF3C2D6
  FFF34263  3F6706            rtsd    #18h, r6-r7
loc_FFF34266:
  ; XREF IN: 0xFFF3423B(Code_Near_Jump)
  FFF34266  05CEA600          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF3426A  05A8A700          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF3426E  FB52FC080000      mov.l   #byte_8FC, r5  ; XREF OUT: 0x000008FC:byte_8FC
  FFF34274  FED752            movu.w  [r7, r5], r2
  FFF34277  EF01              mov.l   sp, r1
  FFF34279  052FD201          bsr.a   sub_FFF514A8  ; XREF OUT: 0xFFF514A8:sub_FFF514A8
  FFF3427D  3C082F            mov.b   #2Fh, 10h+var_8[sp] ; '/'
  FFF34280  710109            add     #10h+var_7, sp, r1
  FFF34283  EF02              mov.l   sp, r2
  FFF34285  6663              mov.l   #6, r3
  FFF34287  7F8F              smovf
  FFF34289  710208            add     #10h+var_8, sp, r2
  FFF3428C  C500070F          mov.b   10h+var_9[sp], 10h+var_1[sp]
  FFF34290  FB12D0D50000      mov.l   #byte_D5D0, r1  ; XREF OUT: 0x0000D5D0:byte_D5D0
  FFF34296  05743802          bsr.a   sub_FFF57B0A  ; XREF OUT: 0xFFF57B0A:sub_FFF57B0A
  FFF3429A  0565AC00          bsr.a   sub_FFF3EEFF  ; XREF OUT: 0xFFF3EEFF:sub_FFF3EEFF
  FFF3429E  05D17C00          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF342A2  05CD7C00          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF342A6  05C97C00          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
loc_FFF342AA:
  ; XREF IN: 0xFFF3423D(Code_Near_Jump)
  FFF342AA  3F6706            rtsd    #18h, r6-r7
