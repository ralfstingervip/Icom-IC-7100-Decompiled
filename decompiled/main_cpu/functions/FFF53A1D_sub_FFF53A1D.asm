; ============================================================================
; Function: sub_FFF53A1D
; Address:  0xFFF53A1D - 0xFFF53AA8 (size=139 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF53AB5 (sub_FFF53AA8) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF5394C (sub_FFF5394C) [Code_Near_Call]
;   -> 0xFFF4D2AB (sub_FFF4D2AB) [Code_Near_Call]
; ============================================================================

sub_FFF53A1D:
  ; XREF IN: 0xFFF53AB5(Code_Near_Call)
  FFF53A1D  6E6A              pushm   r6-r10
  FFF53A1F  5B28              movu.b  r2, r8
  FFF53A21  FB42ECEB0000      mov.l   #byte_EBEC, r4  ; XREF OUT: 0x0000EBEC:byte_EBEC
  FFF53A27  FC1448            min     [r4], r8
  FFF53A2A  5B19              movu.b  r1, r9
  FFF53A2C  FB5297C70000      mov.l   #byte_C797, r5  ; XREF OUT: 0x0000C797:byte_C797
  FFF53A32  4B95              add     r9, r5
  FFF53A34  5B88              movu.b  r8, r8
  FFF53A36  5A5AAD07          movu.b  7ADh[r5], r10
  FFF53A3A  4789              cmp     r8, r9
  FFF53A3C  1D                bne.s   loc_FFF53A41  ; XREF OUT: 0xFFF53A41:loc_FFF53A41
  FFF53A3D  EF96              mov.l   r9, r6
  FFF53A3F  2E64              bra.b   loc_FFF53AA3  ; XREF OUT: 0xFFF53AA3:loc_FFF53AA3
loc_FFF53A41:
  ; XREF IN: 0xFFF53A3C(Code_Near_Jump)
  FFF53A41  FB7244CF0000      mov.l   #byte_CF44, r7  ; XREF OUT: 0x0000CF44:byte_CF44
  FFF53A47  4798              cmp     r9, r8
  FFF53A49  2828              bge.b   loc_FFF53A71  ; XREF OUT: 0xFFF53A71:loc_FFF53A71
  FFF53A4B  4B87              add     r8, r7
  FFF53A4D  717501            add     #1, r7, r5
  FFF53A50  FF0389            sub     r8, r9, r3
  FFF53A53  4775              cmp     r7, r5
  FFF53A55  2A0A              bgt.b   loc_FFF53A5F  ; XREF OUT: 0xFFF53A5F:loc_FFF53A5F
  FFF53A57  EF51              mov.l   r5, r1
  FFF53A59  EF72              mov.l   r7, r2
  FFF53A5B  7F8F              smovf
  FFF53A5D  2E0E              bra.b   loc_FFF53A6B  ; XREF OUT: 0xFFF53A6B:loc_FFF53A6B
loc_FFF53A5F:
  ; XREF IN: 0xFFF53A55(Code_Near_Jump)
  FFF53A5F  FF2153            add     r5, r3, r1
  FFF53A62  FF2273            add     r7, r3, r2
  FFF53A65  6011              sub     #1, r1
  FFF53A67  6012              sub     #1, r2
  FFF53A69  7F8B              smovb
loc_FFF53A6B:
  ; XREF IN: 0xFFF53A5D(Code_Near_Jump)
  FFF53A6B  EF86              mov.l   r8, r6
  FFF53A6D  C37A              mov.b   r10, [r7]
  FFF53A6F  2E29              bra.b   loc_FFF53A98  ; XREF OUT: 0xFFF53A98:loc_FFF53A98
loc_FFF53A71:
  ; XREF IN: 0xFFF53A49(Code_Near_Jump)
  FFF53A71  FF2179            add     r7, r9, r1
  FFF53A74  711401            add     #1, r1, r4
  FFF53A77  FF0398            sub     r9, r8, r3
  FFF53A7A  6013              sub     #1, r3
  FFF53A7C  4741              cmp     r4, r1
  FFF53A7E  2A08              bgt.b   loc_FFF53A86  ; XREF OUT: 0xFFF53A86:loc_FFF53A86
  FFF53A80  EF42              mov.l   r4, r2
  FFF53A82  7F8F              smovf
  FFF53A84  2E0D              bra.b   loc_FFF53A91  ; XREF OUT: 0xFFF53A91:loc_FFF53A91
loc_FFF53A86:
  ; XREF IN: 0xFFF53A7E(Code_Near_Jump)
  FFF53A86  4B31              add     r3, r1
  FFF53A88  FF2243            add     r4, r3, r2
  FFF53A8B  6011              sub     #1, r1
  FFF53A8D  6012              sub     #1, r2
  FFF53A8F  7F8B              smovb
loc_FFF53A91:
  ; XREF IN: 0xFFF53A84(Code_Near_Jump)
  FFF53A91  6018              sub     #1, r8
  FFF53A93  5B86              movu.b  r8, r6
  FFF53A95  FE067A            mov.b   r10, [r6, r7]
loc_FFF53A98:
  ; XREF IN: 0xFFF53A6F(Code_Near_Jump)
  FFF53A98  39B4FE            bsr.w   sub_FFF5394C  ; XREF OUT: 0xFFF5394C:sub_FFF5394C
  FFF53A9B  EF91              mov.l   r9, r1
  FFF53A9D  5B62              movu.b  r6, r2
  FFF53A9F  050C98FF          bsr.a   sub_FFF4D2AB  ; XREF OUT: 0xFFF4D2AB:sub_FFF4D2AB
loc_FFF53AA3:
  ; XREF IN: 0xFFF53A3F(Code_Near_Jump)
  FFF53AA3  5B61              movu.b  r6, r1
  FFF53AA5  3F6A05            rtsd    #14h, r6-r10
