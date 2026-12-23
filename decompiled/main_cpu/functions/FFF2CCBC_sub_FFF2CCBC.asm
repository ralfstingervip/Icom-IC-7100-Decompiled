; ============================================================================
; Function: sub_FFF2CCBC
; Address:  0xFFF2CCBC - 0xFFF2CD5F (size=163 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF2CBC3 (sub_FFF2CBB1) [Code_Near_Jump]
;   <- 0xFFF5552D (sub_FFF554C7) [Code_Near_Call]
;   <- 0xFFF5556B (sub_FFF554C7) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF2CC2E (sub_FFF2CC2E) [Code_Near_Call]
;   -> 0xFFF2CC3B (sub_FFF2CC3B) [Code_Near_Call]
;   -> 0xFFF2CC47 (sub_FFF2CC47) [Code_Near_Call]
;   -> 0xFFF1B4E3 (sub_FFF1B4E3) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; ============================================================================

sub_FFF2CCBC:
  ; XREF IN: 0xFFF2CBC3(Code_Near_Jump), 0xFFF5552D(Code_Near_Call), 0xFFF5556B(Code_Near_Call)
  FFF2CCBC  6E6B              pushm   r6-r11
  FFF2CCBE  6040              sub     #4, sp
  FFF2CCC0  EF17              mov.l   r1, r7
  FFF2CCC2  EF28              mov.l   r2, r8
  FFF2CCC4  5B39              movu.b  r3, r9
  FFF2CCC6  EF01              mov.l   sp, r1
  FFF2CCC8  6633              mov.l   #3, r3
  FFF2CCCA  EF72              mov.l   r7, r2
  FFF2CCCC  EF46              mov.l   r4, r6
  FFF2CCCE  660A              mov.l   #0, r10
  FFF2CCD0  7F8F              smovf
  FFF2CCD2  5B66              movu.b  r6, r6
  FFF2CCD4  717B01            add     #1, r7, r11
loc_FFF2CCD7:
  ; XREF IN: 0xFFF2CD09(Code_Near_Jump)
  FFF2CCD7  6106              cmp     #0, r6
  FFF2CCD9  17                beq.s   loc_FFF2CCE0  ; XREF OUT: 0xFFF2CCE0:loc_FFF2CCE0
  FFF2CCDA  6116              cmp     #1, r6
  FFF2CCDC  200F              beq.b   loc_FFF2CCEB  ; XREF OUT: 0xFFF2CCEB:loc_FFF2CCEB
  FFF2CCDE  2E18              bra.b   loc_FFF2CCF6  ; XREF OUT: 0xFFF2CCF6:loc_FFF2CCF6
loc_FFF2CCE0:
  ; XREF IN: 0xFFF2CCD9(Code_Near_Jump)
  FFF2CCE0  5871              movu.b  [r7], r1
  FFF2CCE2  EF92              mov.l   r9, r2
  FFF2CCE4  394AFF            bsr.w   sub_FFF2CC2E  ; XREF OUT: 0xFFF2CC2E:sub_FFF2CC2E
  FFF2CCE7  C371              mov.b   r1, [r7]
  FFF2CCE9  2E1A              bra.b   loc_FFF2CD03  ; XREF OUT: 0xFFF2CD03:loc_FFF2CD03
loc_FFF2CCEB:
  ; XREF IN: 0xFFF2CCDC(Code_Near_Jump)
  FFF2CCEB  58B1              movu.b  [r11], r1
  FFF2CCED  EF92              mov.l   r9, r2
  FFF2CCEF  394CFF            bsr.w   sub_FFF2CC3B  ; XREF OUT: 0xFFF2CC3B:sub_FFF2CC3B
  FFF2CCF2  C3B1              mov.b   r1, [r11]
  FFF2CCF4  2E0F              bra.b   loc_FFF2CD03  ; XREF OUT: 0xFFF2CD03:loc_FFF2CD03
loc_FFF2CCF6:
  ; XREF IN: 0xFFF2CCDE(Code_Near_Jump)
  FFF2CCF6  B0F3              movu.b  2[r7], r3
  FFF2CCF8  58B2              movu.b  [r11], r2
  FFF2CCFA  5871              movu.b  [r7], r1
  FFF2CCFC  EF94              mov.l   r9, r4
  FFF2CCFE  3949FF            bsr.w   sub_FFF2CC47  ; XREF OUT: 0xFFF2CC47:sub_FFF2CC47
  FFF2CD01  80F1              mov.b   r1, 2[r7]
loc_FFF2CD03:
  ; XREF IN: 0xFFF2CCE9(Code_Near_Jump), 0xFFF2CCF4(Code_Near_Jump)
  FFF2CD03  6018              sub     #1, r8
  FFF2CD05  5B88              movu.b  r8, r8
  FFF2CD07  6108              cmp     #0, r8
  FFF2CD09  21CE              bne.b   loc_FFF2CCD7  ; XREF OUT: 0xFFF2CCD7:loc_FFF2CCD7
  FFF2CD0B  5871              movu.b  [r7], r1
  FFF2CD0D  B0F3              movu.b  2[r7], r3
  FFF2CD0F  B07A              movu.b  1[r7], r2
  FFF2CD11  7211D007          add     #7D0h, r1, r1
  FFF2CD15  05CEE7FE          bsr.a   sub_FFF1B4E3  ; XREF OUT: 0xFFF1B4E3:sub_FFF1B4E3
  FFF2CD19  80F9              mov.b   r1, 3[r7]
  FFF2CD1B  5B11              movu.b  r1, r1
  FFF2CD1D  6101              cmp     #0, r1
  FFF2CD1F  212C              bne.b   loc_FFF2CD4B  ; XREF OUT: 0xFFF2CD4B:loc_FFF2CD4B
  FFF2CD21  B0F3              movu.b  2[r7], r3
  FFF2CD23  B07A              movu.b  1[r7], r2
  FFF2CD25  5871              movu.b  [r7], r1
  FFF2CD27  6604              mov.l   #0, r4
  FFF2CD29  391EFF            bsr.w   sub_FFF2CC47  ; XREF OUT: 0xFFF2CC47:sub_FFF2CC47
  FFF2CD2C  80F1              mov.b   r1, 2[r7]
  FFF2CD2E  EF13              mov.l   r1, r3
  FFF2CD30  B07A              movu.b  1[r7], r2
  FFF2CD32  5871              movu.b  [r7], r1
  FFF2CD34  6614              mov.l   #1, r4
  FFF2CD36  3911FF            bsr.w   sub_FFF2CC47  ; XREF OUT: 0xFFF2CC47:sub_FFF2CC47
  FFF2CD39  80F1              mov.b   r1, 2[r7]
  FFF2CD3B  EF13              mov.l   r1, r3
  FFF2CD3D  5871              movu.b  [r7], r1
  FFF2CD3F  B07A              movu.b  1[r7], r2
  FFF2CD41  7211D007          add     #7D0h, r1, r1
  FFF2CD45  059EE7FE          bsr.a   sub_FFF1B4E3  ; XREF OUT: 0xFFF1B4E3:sub_FFF1B4E3
  FFF2CD49  80F9              mov.b   r1, 3[r7]
loc_FFF2CD4B:
  ; XREF IN: 0xFFF2CD1F(Code_Near_Jump)
  FFF2CD4B  EF01              mov.l   sp, r1
  FFF2CD4D  6633              mov.l   #3, r3
  FFF2CD4F  EF72              mov.l   r7, r2
  FFF2CD51  05AAE804          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF2CD55  6101              cmp     #0, r1
  FFF2CD57  13                beq.s   loc_FFF2CD5A  ; XREF OUT: 0xFFF2CD5A:loc_FFF2CD5A
  FFF2CD58  661A              mov.l   #1, r10
loc_FFF2CD5A:
  ; XREF IN: 0xFFF2CD57(Code_Near_Jump)
  FFF2CD5A  EFA1              mov.l   r10, r1
  FFF2CD5C  3F6B07            rtsd    #1Ch, r6-r11
