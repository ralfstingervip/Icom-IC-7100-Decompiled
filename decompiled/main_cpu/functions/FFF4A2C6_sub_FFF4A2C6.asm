; ============================================================================
; Function: sub_FFF4A2C6
; Address:  0xFFF4A2C6 - 0xFFF4A413 (size=333 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF47145 (sub_FFF47120) [Code_Near_Call]
; Callees (14):
;   -> 0xFFF54E36 (sub_FFF54E36) [Code_Near_Call]
;   -> 0xFFF4A0E5 (sub_FFF4A0E5) [Code_Near_Call]
;   -> 0xFFF4F4A0 (sub_FFF4F4A0) [Code_Near_Call]
;   -> 0xFFF4F4C9 (sub_FFF4F4C9) [Code_Near_Call]
;   -> 0xFFF4F4E5 (sub_FFF4F4E5) [Code_Near_Call]
;   -> 0xFFF4F527 (sub_FFF4F527) [Code_Near_Call]
;   -> 0xFFF4B276 (sub_FFF4B276) [Code_Near_Call]
;   -> 0xFFF4F55D (sub_FFF4F55D) [Code_Near_Call]
;   -> 0xFFF4B28F (sub_FFF4B28F) [Code_Near_Call]
;   -> 0xFFF4F59B (sub_FFF4F59B) [Code_Near_Call]
;   -> 0xFFF4B2A8 (sub_FFF4B2A8) [Code_Near_Call]
;   -> 0xFFF4F5D7 (sub_FFF4F5D7) [Code_Near_Call]
;   -> 0xFFF44A15 (sub_FFF44A15) [Code_Near_Call]
;   -> 0xFFF1ACD2 (sub_FFF1ACD2) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9EE9E: '$$CRC'
; ============================================================================

sub_FFF4A2C6:
  ; XREF IN: 0xFFF47145(Code_Near_Call)
  FFF4A2C6  6E69              pushm   r6-r9
  FFF4A2C8  60C0              sub     #0Ch, sp
  FFF4A2CA  FBF239E40000      mov.l   #byte_E439, r15  ; XREF OUT: 0x0000E439:byte_E439
  FFF4A2D0  F4F7              btst    #7, [r15].b
  FFF4A2D2  3A3E01            beq.w   loc_FFF4A410  ; XREF OUT: 0xFFF4A410:loc_FFF4A410
  FFF4A2D5  FB5238E40000      mov.l   #byte_E438, r5  ; XREF OUT: 0x0000E438:byte_E438
  FFF4A2DB  F457              btst    #7, [r5].b
  FFF4A2DD  3B3301            bne.w   loc_FFF4A410  ; XREF OUT: 0xFFF4A410:loc_FFF4A410
  FFF4A2E0  FB229EEEF9FF      mov.l   #aCrc, r2; "$$CRC"  ; XREF OUT: 0xFFF9EE9E:aCrc
  FFF4A2E6  EF01              mov.l   sp, r1
  FFF4A2E8  6653              mov.l   #5, r3
  FFF4A2EA  7F8F              smovf
  FFF4A2EC  054AAB00          bsr.a   sub_FFF54E36  ; XREF OUT: 0xFFF54E36:sub_FFF54E36
  FFF4A2F0  FB42FC0B0000      mov.l   #byte_BFC, r4  ; XREF OUT: 0x00000BFC:byte_BFC
  FFF4A2F6  594528            movu.b  28h[r4], r5
  FFF4A2F9  EF18              mov.l   r1, r8
  FFF4A2FB  755531            cmp     #31h, r5 ; '1'
  FFF4A2FE  16                beq.s   loc_FFF4A304  ; XREF OUT: 0xFFF4A304:loc_FFF4A304
  FFF4A2FF  6108              cmp     #0, r8
  FFF4A301  3A0701            beq.w   loc_FFF4A408  ; XREF OUT: 0xFFF4A408:loc_FFF4A408
loc_FFF4A304:
  ; XREF IN: 0xFFF4A2FE(Code_Near_Jump)
  FFF4A304  FB7287E50000      mov.l   #byte_E587, r7  ; XREF OUT: 0x0000E587:byte_E587
  FFF4A30A  EF71              mov.l   r7, r1
  FFF4A30C  EF02              mov.l   sp, r2
  FFF4A30E  6653              mov.l   #5, r3
  FFF4A310  7F8F              smovf
  FFF4A312  71790A            add     #0Ah, r7, r9
  FFF4A315  3C792C            mov.b   #2Ch, 9[r7] ; ','
  FFF4A318  EF91              mov.l   r9, r1
  FFF4A31A  39CBFD            bsr.w   sub_FFF4A0E5  ; XREF OUT: 0xFFF4A0E5:sub_FFF4A0E5
  FFF4A31D  62A1              add     #0Ah, r1
  FFF4A31F  75453E            mov.l   #3Eh, r5 ; '>'
  FFF4A322  5F16              movu.w  r1, r6
  FFF4A324  FE0675            mov.b   r5, [r6, r7]
  FFF4A327  6216              add     #1, r6
  FFF4A329  5F66              movu.w  r6, r6
  FFF4A32B  FF2176            add     r7, r6, r1
  FFF4A32E  05725100          bsr.a   sub_FFF4F4A0  ; XREF OUT: 0xFFF4F4A0:sub_FFF4F4A0
  FFF4A332  4B16              add     r1, r6
  FFF4A334  75453A            mov.l   #3Ah, r5 ; ':'
  FFF4A337  5F66              movu.w  r6, r6
  FFF4A339  FE0675            mov.b   r5, [r6, r7]
  FFF4A33C  6216              add     #1, r6
  FFF4A33E  5F66              movu.w  r6, r6
  FFF4A340  FF2176            add     r7, r6, r1
  FFF4A343  EF82              mov.l   r8, r2
  FFF4A345  05845100          bsr.a   sub_FFF4F4C9  ; XREF OUT: 0xFFF4F4C9:sub_FFF4F4C9
  FFF4A349  4B16              add     r1, r6
  FFF4A34B  5F66              movu.w  r6, r6
  FFF4A34D  FF2176            add     r7, r6, r1
  FFF4A350  EF82              mov.l   r8, r2
  FFF4A352  05935100          bsr.a   sub_FFF4F4E5  ; XREF OUT: 0xFFF4F4E5:sub_FFF4F4E5
  FFF4A356  4B16              add     r1, r6
  FFF4A358  5F66              movu.w  r6, r6
  FFF4A35A  FF2176            add     r7, r6, r1
  FFF4A35D  EF82              mov.l   r8, r2
  FFF4A35F  05C85100          bsr.a   sub_FFF4F527  ; XREF OUT: 0xFFF4F527:sub_FFF4F527
  FFF4A363  4B16              add     r1, r6
  FFF4A365  5F66              movu.w  r6, r6
  FFF4A367  FF2176            add     r7, r6, r1
  FFF4A36A  390C0F            bsr.w   sub_FFF4B276  ; XREF OUT: 0xFFF4B276:sub_FFF4B276
  FFF4A36D  4B16              add     r1, r6
  FFF4A36F  5F66              movu.w  r6, r6
  FFF4A371  FF2176            add     r7, r6, r1
  FFF4A374  EF82              mov.l   r8, r2
  FFF4A376  05E75100          bsr.a   sub_FFF4F55D  ; XREF OUT: 0xFFF4F55D:sub_FFF4F55D
  FFF4A37A  4B16              add     r1, r6
  FFF4A37C  5F66              movu.w  r6, r6
  FFF4A37E  FF2176            add     r7, r6, r1
  FFF4A381  390E0F            bsr.w   sub_FFF4B28F  ; XREF OUT: 0xFFF4B28F:sub_FFF4B28F
  FFF4A384  4B16              add     r1, r6
  FFF4A386  5F66              movu.w  r6, r6
  FFF4A388  FF2176            add     r7, r6, r1
  FFF4A38B  EF82              mov.l   r8, r2
  FFF4A38D  050E5200          bsr.a   sub_FFF4F59B  ; XREF OUT: 0xFFF4F59B:sub_FFF4F59B
  FFF4A391  4B16              add     r1, r6
  FFF4A393  75452F            mov.l   #2Fh, r5 ; '/'
  FFF4A396  5F66              movu.w  r6, r6
  FFF4A398  FE0675            mov.b   r5, [r6, r7]
  FFF4A39B  6216              add     #1, r6
  FFF4A39D  5F66              movu.w  r6, r6
  FFF4A39F  FF2176            add     r7, r6, r1
  FFF4A3A2  EF82              mov.l   r8, r2
  FFF4A3A4  39040F            bsr.w   sub_FFF4B2A8  ; XREF OUT: 0xFFF4B2A8:sub_FFF4B2A8
  FFF4A3A7  4B16              add     r1, r6
  FFF4A3A9  5F66              movu.w  r6, r6
  FFF4A3AB  FF2176            add     r7, r6, r1
  FFF4A3AE  05295200          bsr.a   sub_FFF4F5D7  ; XREF OUT: 0xFFF4F5D7:sub_FFF4F5D7
  FFF4A3B2  4B16              add     r1, r6
  FFF4A3B4  66D5              mov.l   #0Dh, r5
  FFF4A3B6  5F66              movu.w  r6, r6
  FFF4A3B8  FE0675            mov.b   r5, [r6, r7]
  FFF4A3BB  6216              add     #1, r6
  FFF4A3BD  5F66              movu.w  r6, r6
  FFF4A3BF  7172FF            add     #-1, r7, r2
  FFF4A3C2  4B62              add     r6, r2
  FFF4A3C4  EF91              mov.l   r9, r1
  FFF4A3C6  054FA6FF          bsr.a   sub_FFF44A15  ; XREF OUT: 0xFFF44A15:sub_FFF44A15
  FFF4A3CA  FD7CD1FFFF00      xor     #0FFFFh, r1
  FFF4A3D0  FDA815            shar    #8, r1, r5
  FFF4A3D3  8205              mov.b   r5, 0Ch+var_4[sp]
  FFF4A3D5  8209              mov.b   r1, 0Ch+var_3[sp]
  FFF4A3D7  710208            add     #0Ch+var_4, sp, r2
  FFF4A3DA  717105            add     #5, r7, r1
  FFF4A3DD  6623              mov.l   #2, r3
  FFF4A3DF  05F308FD          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF4A3E3  FB42C6390000      mov.l   #byte_39C6, r4  ; XREF OUT: 0x000039C6:byte_39C6
  FFF4A3E9  D346              mov.w   r6, [r4]
  FFF4A3EB  FB42C2390000      mov.l   #byte_39C2, r4  ; XREF OUT: 0x000039C2:byte_39C2
  FFF4A3F1  D346              mov.w   r6, [r4]
  FFF4A3F3  FB42C4390000      mov.l   #byte_39C4, r4  ; XREF OUT: 0x000039C4:byte_39C4
  FFF4A3F9  F84500            mov.w   #0, [r4]
  FFF4A3FC  FB123AE40000      mov.l   #byte_E43A, r1  ; XREF OUT: 0x0000E43A:byte_E43A
  FFF4A402  EF72              mov.l   r7, r2
  FFF4A404  EF63              mov.l   r6, r3
  FFF4A406  7F8F              smovf
loc_FFF4A408:
  ; XREF IN: 0xFFF4A301(Code_Near_Jump)
  FFF4A408  FBF239E40000      mov.l   #byte_E439, r15  ; XREF OUT: 0x0000E439:byte_E439
  FFF4A40E  F0FF              bclr    #7, [r15].b
loc_FFF4A410:
  ; XREF IN: 0xFFF4A2D2(Code_Near_Jump), 0xFFF4A2DD(Code_Near_Jump)
  FFF4A410  3F6907            rtsd    #1Ch, r6-r9
