; ============================================================================
; Function: sub_FFF004E6
; Address:  0xFFF004E6 - 0xFFF00537 (size=166 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF00C78 (app_reset) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF007C9 (sub_FFF007C9) [Code_Near_Call]
;   -> 0xFFF00D4A (sub_FFF00D4A) [Code_Near_Call]
;   -> 0xFFF006F9 (sub_FFF006F9) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF004E6..0xFFF00537 ---
sub_FFF004E6:
  ; XREF IN: 0xFFF00C78(Code_Near_Call)
  FFF004E6  05E30200          bsr.a   sub_FFF007C9  ; XREF OUT: 0xFFF007C9:sub_FFF007C9
  FFF004EA  FB52D3350100      mov.l   #byte_135D3, r5  ; XREF OUT: 0x000135D3:byte_135D3
  FFF004F0  F85404            mov.b   #4, [r5]
  FFF004F3  05570800          bsr.a   sub_FFF00D4A  ; XREF OUT: 0xFFF00D4A:sub_FFF00D4A
  FFF004F7  FB42DF350100      mov.l   #byte_135DF, r4  ; XREF OUT: 0x000135DF:byte_135DF
  FFF004FD  6603              mov.l   #0, r3
  FFF004FF  FB52EC350100      mov.l   #byte_135EC, r5  ; XREF OUT: 0x000135EC:byte_135EC
  FFF00505  F84A0101          mov.l   #101h, [r4]
  FFF00509  E353              mov.l   r3, [r5]
  FFF0050B  F9420100010001    mov.l   #1000100h, 4[r4]
  FFF00512  A05B              mov.l   r3, 4[r5]
  FFF00514  F9420201010101    mov.l   #1010101h, 8[r4]
  FFF0051B  A0D3              mov.l   r3, 8[r5]
  FFF0051D  3C4C01            mov.b   #1, 0Ch[r4]
  FFF00520  8353              mov.b   r3, 0Ch[r5]
  FFF00522  05D70100          bsr.a   sub_FFF006F9  ; XREF OUT: 0xFFF006F9:sub_FFF006F9
  FFF00526  FB42D4340100      mov.l   #byte_134D4, r4  ; XREF OUT: 0x000134D4:byte_134D4
  FFF0052C  754332            mov.l   #32h, r3 ; '2'
  FFF0052F  6602              mov.l   #0, r2
  FFF00531  6611              mov.l   #1, r1
  FFF00533  04410200          bra.a   loc_FFF00774  ; XREF OUT: 0xFFF00774:loc_FFF00774
; --- Chunk 0xFFF00774..0xFFF007C9 ---
loc_FFF00774:
  ; XREF IN: 0xFFF00533(Code_Near_Jump)
  FFF00774  7EA6              push.l  r6
  FFF00776  6011              sub     #1, r1
  FFF00778  5B11              movu.b  r1, r1
  FFF0077A  FB5204360100      mov.l   #byte_13604, r5  ; XREF OUT: 0x00013604:byte_13604
  FFF00780  FE0152            mov.b   r2, [r1, r5]
  FFF00783  FB5205360100      mov.l   #byte_13605, r5  ; XREF OUT: 0x00013605:byte_13605
  FFF00789  EF4F              mov.l   r4, r15
  FFF0078B  FE0153            mov.b   r3, [r1, r5]
  FFF0078E  FB5207360100      mov.l   #byte_13607, r5  ; XREF OUT: 0x00013607:byte_13607
  FFF00794  6604              mov.l   #0, r4
  FFF00796  FE0154            mov.b   r4, [r1, r5]
  FFF00799  FB5208360100      mov.l   #byte_13608, r5  ; XREF OUT: 0x00013608:byte_13608
  FFF0079F  FE0154            mov.b   r4, [r1, r5]
  FFF007A2  6C21              shll    #2, r1
  FFF007A4  FB22C0340100      mov.l   #byte_134C0, r2  ; XREF OUT: 0x000134C0:byte_134C0
  FFF007AA  4B12              add     r1, r2
  FFF007AC  EF36              mov.l   r3, r6
  FFF007AE  E32F              mov.l   r15, [r2]
  FFF007B0  6603              mov.l   #0, r3
  FFF007B2  2E0E              bra.b   loc_FFF007C0  ; XREF OUT: 0xFFF007C0:loc_FFF007C0
loc_FFF007B4:
  ; XREF IN: 0xFFF007C4(Code_Near_Jump)
  FFF007B4  EC24              mov.l   [r2], r4
  FFF007B6  FDC235            shll    #2, r3, r5
  FFF007B9  4B54              add     r5, r4
  FFF007BB  F84600            mov.l   #0, [r4]
  FFF007BE  6213              add     #1, r3
loc_FFF007C0:
  ; XREF IN: 0xFFF007B2(Code_Near_Jump)
  FFF007C0  CF66              mov.b   r6, r6
  FFF007C2  4763              cmp     r6, r3
  FFF007C4  29F0              blt.b   loc_FFF007B4  ; XREF OUT: 0xFFF007B4:loc_FFF007B4
  FFF007C6  3F6601            rtsd    #4, r6-r6
