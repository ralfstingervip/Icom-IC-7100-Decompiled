; ============================================================================
; Function: sub_FFF5A847
; Address:  0xFFF5A847 - 0xFFF5A84E (size=122 bytes, chunks=2)
; Callers (2):
;   <- 0xFFF4D468 (sub_FFF4D466) [Code_Near_Call]
;   <- 0xFFF5A87B (sub_FFF5A877) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF1AAA0 (sub_FFF1AAA0) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF5A847..0xFFF5A84E ---
sub_FFF5A847:
  ; XREF IN: 0xFFF4D468(Code_Near_Call)
  FFF5A847  6602              mov.l   #0, r2
  FFF5A849  5B11              movu.b  r1, r1
  FFF5A84B  383D02            bra.w   loc_FFF5AA88  ; XREF OUT: 0xFFF5AA88:loc_FFF5AA88
; --- Chunk 0xFFF5AA88..0xFFF5AAFB ---
loc_FFF5AA88:
  ; XREF IN: 0xFFF5A84B(Code_Near_Jump), 0xFFF5A87B(Code_Near_Jump)
  FFF5AA88  6E6A              pushm   r6-r10
  FFF5AA8A  5B22              movu.b  r2, r2
  FFF5AA8C  5B19              movu.b  r1, r9
  FFF5AA8E  754A14            mov.l   #14h, r10
  FFF5AA91  FB82F6FB0000      mov.l   #byte_FBF6, r8  ; XREF OUT: 0x0000FBF6:byte_FBF6
  FFF5AA97  FB7248D00000      mov.l   #byte_D048, r7  ; XREF OUT: 0x0000D048:byte_D048
  FFF5AA9D  FB1297FC0000      mov.l   #byte_FC97, r1  ; XREF OUT: 0x0000FC97:byte_FC97
  FFF5AAA3  6102              cmp     #0, r2
  FFF5AAA5  2116              bne.b   loc_FFF5AABB  ; XREF OUT: 0xFFF5AABB:loc_FFF5AABB
  FFF5AAA7  66AA              mov.l   #0Ah, r10
  FFF5AAA9  FB82A3FB0000      mov.l   #byte_FBA3, r8  ; XREF OUT: 0x0000FBA3:byte_FBA3
  FFF5AAAF  FB723ED00000      mov.l   #byte_D03E, r7  ; XREF OUT: 0x0000D03E:byte_D03E
  FFF5AAB5  FB12F4FB0000      mov.l   #byte_FBF4, r1  ; XREF OUT: 0x0000FBF4:byte_FBF4
loc_FFF5AABB:
  ; XREF IN: 0xFFF5AAA5(Code_Near_Jump)
  FFF5AABB  4489              cmp     [r8], r9
  FFF5AABD  283B              bge.b   loc_FFF5AAF8  ; XREF OUT: 0xFFF5AAF8:loc_FFF5AAF8
  FFF5AABF  FF2697            add     r9, r7, r6
  FFF5AAC2  5862              movu.b  [r6], r2
  FFF5AAC4  6613              mov.l   #1, r3
  FFF5AAC6  05DAFFFB          bsr.a   sub_FFF1AAA0  ; XREF OUT: 0xFFF1AAA0:sub_FFF1AAA0
  FFF5AACA  716401            add     #1, r6, r4
  FFF5AACD  6219              add     #1, r9
  FFF5AACF  FF039A            sub     r9, r10, r3
  FFF5AAD2  4746              cmp     r4, r6
  FFF5AAD4  2A0A              bgt.b   loc_FFF5AADE  ; XREF OUT: 0xFFF5AADE:loc_FFF5AADE
  FFF5AAD6  EF61              mov.l   r6, r1
  FFF5AAD8  EF42              mov.l   r4, r2
  FFF5AADA  7F8F              smovf
  FFF5AADC  2E0E              bra.b   loc_FFF5AAEA  ; XREF OUT: 0xFFF5AAEA:loc_FFF5AAEA
loc_FFF5AADE:
  ; XREF IN: 0xFFF5AAD4(Code_Near_Jump)
  FFF5AADE  FF2163            add     r6, r3, r1
  FFF5AAE1  FF2243            add     r4, r3, r2
  FFF5AAE4  6011              sub     #1, r1
  FFF5AAE6  6012              sub     #1, r2
  FFF5AAE8  7F8B              smovb
loc_FFF5AAEA:
  ; XREF IN: 0xFFF5AADC(Code_Near_Jump)
  FFF5AAEA  5885              movu.b  [r8], r5
  FFF5AAEC  6017              sub     #1, r7
  FFF5AAEE  7544FF            mov.l   #-1, r4
  FFF5AAF1  6015              sub     #1, r5
  FFF5AAF3  FE0A74            mov.b   r4, [r10, r7]
  FFF5AAF6  C385              mov.b   r5, [r8]
loc_FFF5AAF8:
  ; XREF IN: 0xFFF5AABD(Code_Near_Jump)
  FFF5AAF8  3F6A05            rtsd    #14h, r6-r10
