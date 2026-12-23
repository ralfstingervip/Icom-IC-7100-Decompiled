; ============================================================================
; Function: sub_FFF5310F
; Address:  0xFFF5310F - 0xFFF53180 (size=113 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF38B83 (sub_FFF38B74) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF531A1 (sub_FFF531A1) [Code_Near_Call]
;   -> 0xFFF534D8 (sub_FFF534D8) [Code_Near_Call]
;   -> 0xFFF4D466 (sub_FFF4D466) [Code_Near_Call]
;   -> 0xFFF4D3BE (sub_FFF4D3BE) [Code_Near_Call]
;   -> 0xFFF4D5AA (sub_FFF4D5AA) [Code_Near_Call]
;   -> 0xFFF4D4AC (sub_FFF4D4AC) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
; ============================================================================

sub_FFF5310F:
  ; XREF IN: 0xFFF38B83(Code_Near_Call)
  FFF5310F  6E67              pushm   r6-r7
  FFF53111  399000            bsr.w   sub_FFF531A1  ; XREF OUT: 0xFFF531A1:sub_FFF531A1
  FFF53114  6121              cmp     #2, r1
  FFF53116  2807              bge.b   loc_FFF5311D  ; XREF OUT: 0xFFF5311D:loc_FFF5311D
  FFF53118  7546FF            mov.l   #-1, r6
  FFF5311B  2E24              bra.b   loc_FFF5313F  ; XREF OUT: 0xFFF5313F:loc_FFF5313F
loc_FFF5311D:
  ; XREF IN: 0xFFF53116(Code_Near_Jump)
  FFF5311D  FB5220340000      mov.l   #byte_3420, r5  ; XREF OUT: 0x00003420:byte_3420
  FFF53123  5C53              movu.w  [r5], r3
  FFF53125  6011              sub     #1, r1
  FFF53127  4713              cmp     r1, r3
  FFF53129  280D              bge.b   loc_FFF53136  ; XREF OUT: 0xFFF53136:loc_FFF53136
  FFF5312B  6213              add     #1, r3
  FFF5312D  5F31              movu.w  r3, r1
  FFF5312F  39A903            bsr.w   sub_FFF534D8  ; XREF OUT: 0xFFF534D8:sub_FFF534D8
  FFF53132  7116FF            add     #-1, r1, r6
  FFF53135  0A                bra.s   loc_FFF5313F  ; XREF OUT: 0xFFF5313F:loc_FFF5313F
loc_FFF53136:
  ; XREF IN: 0xFFF53129(Code_Near_Jump)
  FFF53136  6013              sub     #1, r3
  FFF53138  5F31              movu.w  r3, r1
  FFF5313A  399E03            bsr.w   sub_FFF534D8  ; XREF OUT: 0xFFF534D8:sub_FFF534D8
  FFF5313D  EF16              mov.l   r1, r6
loc_FFF5313F:
  ; XREF IN: 0xFFF5311B(Code_Near_Jump), 0xFFF53135(Code_Near_Jump)
  FFF5313F  FB7262EB0000      mov.l   #byte_EB62, r7  ; XREF OUT: 0x0000EB62:byte_EB62
  FFF53145  5875              movu.b  [r7], r5
  FFF53147  6105              cmp     #0, r5
  FFF53149  210F              bne.b   loc_FFF53158  ; XREF OUT: 0xFFF53158:loc_FFF53158
  FFF5314B  597185            movu.b  85h[r7], r1
  FFF5314E  0518A3FF          bsr.a   sub_FFF4D466  ; XREF OUT: 0xFFF4D466:sub_FFF4D466
  FFF53152  056CA2FF          bsr.a   sub_FFF4D3BE  ; XREF OUT: 0xFFF4D3BE:sub_FFF4D3BE
  FFF53156  2E0D              bra.b   loc_FFF53163  ; XREF OUT: 0xFFF53163:loc_FFF53163
loc_FFF53158:
  ; XREF IN: 0xFFF53149(Code_Near_Jump)
  FFF53158  597185            movu.b  85h[r7], r1
  FFF5315B  054FA4FF          bsr.a   sub_FFF4D5AA  ; XREF OUT: 0xFFF4D5AA:sub_FFF4D5AA
  FFF5315F  054DA3FF          bsr.a   sub_FFF4D4AC  ; XREF OUT: 0xFFF4D4AC:sub_FFF4D4AC
loc_FFF53163:
  ; XREF IN: 0xFFF53156(Code_Near_Jump)
  FFF53163  5B66              movu.b  r6, r6
  FFF53165  C77186            mov.b   r1, 86h[r7]
  FFF53168  7556FF            cmp     #-1, r6
  FFF5316B  1E                bne.s   loc_FFF53171  ; XREF OUT: 0xFFF53171:loc_FFF53171
  FFF5316C  05038EFE          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF53170  0C                bra.s   loc_FFF53174  ; XREF OUT: 0xFFF53174:loc_FFF53174
loc_FFF53171:
  ; XREF IN: 0xFFF5316B(Code_Near_Jump)
  FFF53171  C77685            mov.b   r6, 85h[r7]
loc_FFF53174:
  ; XREF IN: 0xFFF53170(Code_Near_Jump)
  FFF53174  FB5262EB0000      mov.l   #byte_EB62, r5  ; XREF OUT: 0x0000EB62:byte_EB62
  FFF5317A  F15788            bset    #7, 88h[r5].b
  FFF5317D  3F6702            rtsd    #8, r6-r7
