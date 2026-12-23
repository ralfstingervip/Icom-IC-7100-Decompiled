; ============================================================================
; Function: sub_FFF7AA96
; Address:  0xFFF7AA96 - 0xFFF7AB17 (size=129 bytes, chunks=1)
; Callers (17):
;   <- 0xFFF5D90F (sub_FFF5D853) [Code_Near_Call]
;   <- 0xFFF5DA2D (sub_FFF5D853) [Code_Near_Call]
;   <- 0xFFF5DB1E (sub_FFF5D853) [Code_Near_Call]
;   <- 0xFFF60077 (sub_FFF5FFF0) [Code_Near_Call]
;   <- 0xFFF60578 (sub_FFF604CE) [Code_Near_Call]
;   <- 0xFFF6D275 (sub_FFF6D22D) [Code_Near_Call]
;   <- 0xFFF6D453 (sub_FFF6D3AB) [Code_Near_Call]
;   <- 0xFFF6D52F (sub_FFF6D3AB) [Code_Near_Call]
;   <- 0xFFF6DF3D (sub_FFF6E395) [Code_Near_Call]
;   <- 0xFFF6E0BD (sub_FFF6E395) [Code_Near_Call]
;   <- 0xFFF6E305 (sub_FFF6E395) [Code_Near_Call]
;   <- 0xFFF6E5E4 (sub_FFF6E59C) [Code_Near_Call]
;   <- 0xFFF6E7C2 (sub_FFF6E71A) [Code_Near_Call]
;   <- 0xFFF6E89E (sub_FFF6E71A) [Code_Near_Call]
;   <- 0xFFF6F73A (sub_FFF6F6F8) [Code_Near_Call]
;   <- 0xFFF6F8BB (sub_FFF6F81B) [Code_Near_Call]
;   <- 0xFFF6F993 (sub_FFF6F81B) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF7A9AC (sub_FFF7A9AC) [Code_Near_Call]
;   -> 0xFFF7A90C (sub_FFF7A90C) [Code_Near_Call]
; ============================================================================

sub_FFF7AA96:
  ; XREF IN: 0xFFF5D90F(Code_Near_Call), 0xFFF5DA2D(Code_Near_Call), 0xFFF5DB1E(Code_Near_Call), 0xFFF60077(Code_Near_Call), 0xFFF60578(Code_Near_Call), 0xFFF6D275(Code_Near_Call), 0xFFF6D453(Code_Near_Call), 0xFFF6D52F(Code_Near_Call), ... (+9)
  FFF7AA96  7EA6              push.l  r6
  FFF7AA98  FBF2042C0000      mov.l   #byte_2C04, r15  ; XREF OUT: 0x00002C04:byte_2C04
  FFF7AA9E  ECF5              mov.l   [r15], r5
  FFF7AAA0  EF16              mov.l   r1, r6
  FFF7AAA2  6105              cmp     #0, r5
  FFF7AAA4  2805              bge.b   loc_FFF7AAA9  ; XREF OUT: 0xFFF7AAA9:loc_FFF7AAA9
  FFF7AAA6  3906FF            bsr.w   sub_FFF7A9AC  ; XREF OUT: 0xFFF7A9AC:sub_FFF7A9AC
loc_FFF7AAA9:
  ; XREF IN: 0xFFF7AAA4(Code_Near_Jump)
  FFF7AAA9  FB52002C0000      mov.l   #byte_2C00, r5  ; XREF OUT: 0x00002C00:byte_2C00
  FFF7AAAF  EC54              mov.l   [r5], r4
  FFF7AAB1  98E9              mov.w   6[r6], r1
  FFF7AAB3  7145BA            add     #-46h, r4, r5
  FFF7AAB6  4751              cmp     r5, r1
  FFF7AAB8  2959              blt.b   loc_FFF7AB11  ; XREF OUT: 0xFFF7AB11:loc_FFF7AB11
  FFF7AABA  714546            add     #46h, r4, r5 ; 'F'
  FFF7AABD  4751              cmp     r5, r1
  FFF7AABF  2A52              bgt.b   loc_FFF7AB11  ; XREF OUT: 0xFFF7AB11:loc_FFF7AB11
  FFF7AAC1  5865              movu.b  [r6], r5
  FFF7AAC3  75553C            cmp     #3Ch, r5 ; '<'
  FFF7AAC6  284B              bge.b   loc_FFF7AB11  ; XREF OUT: 0xFFF7AB11:loc_FFF7AB11
  FFF7AAC8  B06D              movu.b  1[r6], r5
  FFF7AACA  75553C            cmp     #3Ch, r5 ; '<'
  FFF7AACD  2844              bge.b   loc_FFF7AB11  ; XREF OUT: 0xFFF7AB11:loc_FFF7AB11
  FFF7AACF  B0E5              movu.b  2[r6], r5
  FFF7AAD1  755518            cmp     #18h, r5
  FFF7AAD4  283D              bge.b   loc_FFF7AB11  ; XREF OUT: 0xFFF7AB11:loc_FFF7AB11
  FFF7AAD6  B0EB              movu.b  3[r6], r3
  FFF7AAD8  B162              movu.b  4[r6], r2
  FFF7AADA  3932FE            bsr.w   sub_FFF7A90C  ; XREF OUT: 0xFFF7A90C:sub_FFF7A90C
  FFF7AADD  7501FF            cmp     #-1, r1
  FFF7AAE0  2031              beq.b   loc_FFF7AB11  ; XREF OUT: 0xFFF7AB11:loc_FFF7AB11
  FFF7AAE2  FBF2042C0000      mov.l   #byte_2C04, r15  ; XREF OUT: 0x00002C04:byte_2C04
  FFF7AAE8  ECF5              mov.l   [r15], r5
  FFF7AAEA  FB32082C0000      mov.l   #byte_2C08, r3  ; XREF OUT: 0x00002C08:byte_2C08
  FFF7AAF0  FF0451            sub     r5, r1, r4
  FFF7AAF3  B0E5              movu.b  2[r6], r5
  FFF7AAF5  7714805101        mul     #15180h, r4
  FFF7AAFA  7615100E          mul     #0E10h, r5
  FFF7AAFE  4B54              add     r5, r4
  FFF7AB00  B06D              movu.b  1[r6], r5
  FFF7AB02  75153C            mul     #3Ch, r5 ; '<'
  FFF7AB05  4B54              add     r5, r4
  FFF7AB07  4864              add     [r6], r4
  FFF7AB09  EC35              mov.l   [r3], r5
  FFF7AB0B  FF0154            sub     r5, r4, r1
  FFF7AB0E  3F6601            rtsd    #4, r6-r6
loc_FFF7AB11:
  ; XREF IN: 0xFFF7AAB8(Code_Near_Jump), 0xFFF7AABF(Code_Near_Jump), 0xFFF7AAC6(Code_Near_Jump), 0xFFF7AACD(Code_Near_Jump), 0xFFF7AAD4(Code_Near_Jump), 0xFFF7AAE0(Code_Near_Jump)
  FFF7AB11  FB16FF            mov.l   #-1, r1
  FFF7AB14  3F6601            rtsd    #4, r6-r6
