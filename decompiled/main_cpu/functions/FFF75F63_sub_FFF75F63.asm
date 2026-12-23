; ============================================================================
; Function: sub_FFF75F63
; Address:  0xFFF75F63 - 0xFFF75FF7 (size=148 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF763C2 (sub_FFF762B6) [Code_Near_Call]
; ============================================================================

sub_FFF75F63:
  ; XREF IN: 0xFFF763C2(Code_Near_Call)
  FFF75F63  6E69              pushm   r6-r9
  FFF75F65  ED1903            mov.l   0Ch[r1], r9
  FFF75F68  EF17              mov.l   r1, r7
  FFF75F6A  4392              sub     r9, r2
  FFF75F6C  6601              mov.l   #0, r1
  FFF75F6E  6102              cmp     #0, r2
  FFF75F70  2A05              bgt.b   loc_FFF75F75  ; XREF OUT: 0xFFF75F75:loc_FFF75F75
  FFF75F72  388200            bra.w   loc_FFF75FF4  ; XREF OUT: 0xFFF75FF4:loc_FFF75FF4
loc_FFF75F75:
  ; XREF IN: 0xFFF75F70(Code_Near_Jump)
  FFF75F75  A8F6              mov.l   8[r7], r6
  FFF75F77  EC78              mov.l   [r7], r8
  FFF75F79  A9F9              mov.l   1Ch[r7], r1
  FFF75F7B  FF2486            add     r8, r6, r4
  FFF75F7E  A89B              mov.l   0Ch[r1], r3
  FFF75F80  06851401          cmp     4[r1].l, r4
  FFF75F84  250F              bleu.b  loc_FFF75F93  ; XREF OUT: 0xFFF75F93:loc_FFF75F93
  FFF75F86  6614              mov.l   #1, r4
  FFF75F88  FD6234            shll    r3, r4
  FFF75F8B  FF2624            add     r2, r4, r6
  FFF75F8E  6016              sub     #1, r6
  FFF75F90  FD6136            shar    r3, r6
loc_FFF75F93:
  ; XREF IN: 0xFFF75F84(Code_Near_Jump)
  FFF75F93  FB42E02B0000      mov.l   #byte_2BE0, r4  ; XREF OUT: 0x00002BE0:byte_2BE0
  FFF75F99  EC45              mov.l   [r4], r5
  FFF75F9B  6105              cmp     #0, r5
  FFF75F9D  213D              bne.b   loc_FFF75FDA  ; XREF OUT: 0xFFF75FDA:loc_FFF75FDA
  FFF75F9F  A9F5              mov.l   18h[r7], r5
  FFF75FA1  ED5F03            mov.l   0Ch[r5], r15
  FFF75FA4  7EA6              push.l  r6
  FFF75FA6  EC13              mov.l   [r1], r3
  FFF75FA8  A97A              mov.l   14h[r7], r2
  FFF75FAA  A971              mov.l   10h[r7], r1
  FFF75FAC  4B83              add     r8, r3
  FFF75FAE  EF94              mov.l   r9, r4
  FFF75FB0  7F1F              jsr     r15
  FFF75FB2  6240              add     #4, sp
  FFF75FB4  FB52E82B0000      mov.l   #byte_2BE8, r5  ; XREF OUT: 0x00002BE8:byte_2BE8
  FFF75FBA  EC54              mov.l   [r5], r4
  FFF75FBC  FB32E42B0000      mov.l   #byte_2BE4, r3  ; XREF OUT: 0x00002BE4:byte_2BE4
  FFF75FC2  4B64              add     r6, r4
  FFF75FC4  E354              mov.l   r4, [r5]
  FFF75FC6  EF45              mov.l   r4, r5
  FFF75FC8  7615FF00          mul     #0FFh, r5
  FFF75FCC  06A00935          divu    [r3].l, r5
  FFF75FD0  FB42DC2B0000      mov.l   #byte_2BDC, r4  ; XREF OUT: 0x00002BDC:byte_2BDC
  FFF75FD6  E345              mov.l   r5, [r4]
  FFF75FD8  2E10              bra.b   loc_FFF75FE8  ; XREF OUT: 0xFFF75FE8:loc_FFF75FE8
loc_FFF75FDA:
  ; XREF IN: 0xFFF75F9D(Code_Near_Jump)
  FFF75FDA  FB32E42B0000      mov.l   #byte_2BE4, r3  ; XREF OUT: 0x00002BE4:byte_2BE4
  FFF75FE0  EC35              mov.l   [r3], r5
  FFF75FE2  EF61              mov.l   r6, r1
  FFF75FE4  4B65              add     r6, r5
  FFF75FE6  E335              mov.l   r5, [r3]
loc_FFF75FE8:
  ; XREF IN: 0xFFF75FD8(Code_Near_Jump)
  FFF75FE8  4761              cmp     r6, r1
  FFF75FEA  1E                bne.s   loc_FFF75FF0  ; XREF OUT: 0xFFF75FF0:loc_FFF75FF0
  FFF75FEB  6601              mov.l   #0, r1
  FFF75FED  3F6904            rtsd    #10h, r6-r9
loc_FFF75FF0:
  ; XREF IN: 0xFFF75FEA(Code_Near_Jump)
  FFF75FF0  FB1AFFB9          mov.l   #-4601h, r1
loc_FFF75FF4:
  ; XREF IN: 0xFFF75F72(Code_Near_Jump)
  FFF75FF4  3F6904            rtsd    #10h, r6-r9
