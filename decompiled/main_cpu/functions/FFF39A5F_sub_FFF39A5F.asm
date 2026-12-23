; ============================================================================
; Function: sub_FFF39A5F
; Address:  0xFFF39A5F - 0xFFF39AF5 (size=150 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF39907 (isr_vec_128) [Code_Near_Call]
;   <- 0xFFF3990F (isr_vec_128) [Code_Near_Call]
; ============================================================================

sub_FFF39A5F:
  ; XREF IN: 0xFFF39907(Code_Near_Call), 0xFFF3990F(Code_Near_Call)
  FFF39A5F  6E67              pushm   r6-r7
  FFF39A61  B82B              movu.w  2[r2], r3
  FFF39A63  5C25              movu.w  [r2], r5
  FFF39A65  EF27              mov.l   r2, r7
  FFF39A67  4B35              add     r3, r5
  FFF39A69  902D              mov.w   r5, 2[r2]
  FFF39A6B  DF35              mov.w   r3, r5
  FFF39A6D  CF14              mov.b   r1, r4
  FFF39A6F  98A6              mov.w   4[r2], r6
  FFF39A71  6105              cmp     #0, r5
  FFF39A73  2905              blt.b   loc_FFF39A78  ; XREF OUT: 0xFFF39A78:loc_FFF39A78
  FFF39A75  4B46              add     r4, r6
  FFF39A77  0B                bra.s   loc_FFF39A7A  ; XREF OUT: 0xFFF39A7A:loc_FFF39A7A
loc_FFF39A78:
  ; XREF IN: 0xFFF39A73(Code_Near_Jump)
  FFF39A78  4346              sub     r4, r6
loc_FFF39A7A:
  ; XREF IN: 0xFFF39A77(Code_Near_Jump)
  FFF39A7A  72350040          add     #4000h, r3, r5
  FFF39A7E  DF55              mov.w   r5, r5
  FFF39A80  9DF1              mov.w   2Ch[r7], r1
  FFF39A82  6105              cmp     #0, r5
  FFF39A84  2905              blt.b   loc_FFF39A89  ; XREF OUT: 0xFFF39A89:loc_FFF39A89
  FFF39A86  4B41              add     r4, r1
  FFF39A88  0B                bra.s   loc_FFF39A8B  ; XREF OUT: 0xFFF39A8B:loc_FFF39A8B
loc_FFF39A89:
  ; XREF IN: 0xFFF39A84(Code_Near_Jump)
  FFF39A89  4341              sub     r4, r1
loc_FFF39A8B:
  ; XREF IN: 0xFFF39A88(Code_Near_Jump)
  FFF39A8B  FB4216D90000      mov.l   #byte_D916, r4  ; XREF OUT: 0x0000D916:byte_D916
  FFF39A91  5845              movu.b  [r4], r5
  FFF39A93  6105              cmp     #0, r5
  FFF39A95  2159              bne.b   loc_FFF39AEE  ; XREF OUT: 0xFFF39AEE:loc_FFF39AEE
  FFF39A97  3D7200            mov.w   #0, 4[r7]
  FFF39A9A  3DF600            mov.w   #0, 2Ch[r7]
  FFF39A9D  FB5217D90000      mov.l   #byte_D917, r5  ; XREF OUT: 0x0000D917:byte_D917
  FFF39AA3  585F              movu.b  [r5], r15
  FFF39AA5  717206            add     #6, r7, r2
  FFF39AA8  9D7B              mov.w   2Ah[r7], r3
  FFF39AAA  FE5F25            mov.w   [r15, r2], r5
  FFF39AAD  4353              sub     r5, r3
  FFF39AAF  4B63              add     r6, r3
  FFF39AB1  957B              mov.w   r3, 2Ah[r7]
  FFF39AB3  FDC1F3            shll    #1, r15, r3
  FFF39AB6  4B73              add     r7, r3
  FFF39AB8  90BE              mov.w   r6, 6[r3]
  FFF39ABA  DD7529            mov.w   52h[r7], r5
  FFF39ABD  06413517          sub     2Eh[r3].w, r5
  FFF39AC1  4B15              add     r1, r5
  FFF39AC3  D77529            mov.w   r5, 52h[r7]
  FFF39AC6  95B9              mov.w   r1, 2Eh[r3]
  FFF39AC8  9D7A              mov.w   2Ah[r7], r2
  FFF39ACA  DD7329            mov.w   52h[r7], r3
  FFF39ACD  7E22              abs     r2
  FFF39ACF  7E23              abs     r3
  FFF39AD1  FF0432            sub     r3, r2, r4
  FFF39AD4  DF22              mov.w   r2, r2
  FFF39AD6  DF33              mov.w   r3, r3
  FFF39AD8  4732              cmp     r3, r2
  FFF39ADA  2806              bge.b   loc_FFF39AE0  ; XREF OUT: 0xFFF39AE0:loc_FFF39AE0
  FFF39ADC  5F44              movu.w  r4, r4
  FFF39ADE  7E14              neg     r4
loc_FFF39AE0:
  ; XREF IN: 0xFFF39ADA(Code_Near_Jump)
  FFF39AE0  5F44              movu.w  r4, r4
  FFF39AE2  6A14              shar    #1, r4
  FFF39AE4  4B24              add     r2, r4
  FFF39AE6  4B34              add     r3, r4
  FFF39AE8  D7742A            mov.w   r4, 54h[r7]
  FFF39AEB  3F6702            rtsd    #8, r6-r7
loc_FFF39AEE:
  ; XREF IN: 0xFFF39A95(Code_Near_Jump)
  FFF39AEE  90F6              mov.w   r6, 4[r7]
  FFF39AF0  95F1              mov.w   r1, 2Ch[r7]
  FFF39AF2  3F6702            rtsd    #8, r6-r7
