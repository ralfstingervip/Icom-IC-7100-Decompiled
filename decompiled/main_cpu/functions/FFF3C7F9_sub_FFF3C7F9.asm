; ============================================================================
; Function: sub_FFF3C7F9
; Address:  0xFFF3C7F9 - 0xFFF3C852 (size=89 bytes, chunks=1)
; Callees (5):
;   -> 0xFFF57C7C (sub_FFF57C7C) [Code_Near_Call]
;   -> 0xFFF4D474 (sub_FFF4D474) [Code_Near_Call]
;   -> 0xFFF4D4AC (sub_FFF4D4AC) [Code_Near_Call]
;   -> 0xFFF4D48E (sub_FFF4D48E) [Code_Near_Call]
;   -> 0xFFF53046 (sub_FFF53046) [Code_Near_Call]
; ============================================================================

sub_FFF3C7F9:
  ; XREF IN: 0xFFF86BCC(Data_Offset)
  FFF3C7F9  6E6A              pushm   r6-r10
  FFF3C7FB  EF17              mov.l   r1, r7
  FFF3C7FD  6621              mov.l   #2, r1
  FFF3C7FF  057DB401          bsr.a   sub_FFF57C7C  ; XREF OUT: 0xFFF57C7C:sub_FFF57C7C
  FFF3C803  6619              mov.l   #1, r9
  FFF3C805  6101              cmp     #0, r1
  FFF3C807  2143              bne.b   loc_FFF3C84A  ; XREF OUT: 0xFFF3C84A:loc_FFF3C84A
  FFF3C809  056B0C01          bsr.a   sub_FFF4D474  ; XREF OUT: 0xFFF4D474:sub_FFF4D474
  FFF3C80D  6101              cmp     #0, r1
  FFF3C80F  213B              bne.b   loc_FFF3C84A  ; XREF OUT: 0xFFF3C84A:loc_FFF3C84A
  FFF3C811  059B0C01          bsr.a   sub_FFF4D4AC  ; XREF OUT: 0xFFF4D4AC:sub_FFF4D4AC
  FFF3C815  EF1A              mov.l   r1, r10
  FFF3C817  EF18              mov.l   r1, r8
  FFF3C819  6101              cmp     #0, r1
  FFF3C81B  202B              beq.b   loc_FFF3C846  ; XREF OUT: 0xFFF3C846:loc_FFF3C846
  FFF3C81D  6606              mov.l   #0, r6
  FFF3C81F  2E0D              bra.b   loc_FFF3C82C  ; XREF OUT: 0xFFF3C82C:loc_FFF3C82C
loc_FFF3C821:
  ; XREF IN: 0xFFF3C830(Code_Near_Jump)
  FFF3C821  EF61              mov.l   r6, r1
  FFF3C823  056B0C01          bsr.a   sub_FFF4D48E  ; XREF OUT: 0xFFF4D48E:sub_FFF4D48E
  FFF3C827  6101              cmp     #0, r1
  FFF3C829  19                bne.s   loc_FFF3C832  ; XREF OUT: 0xFFF3C832:loc_FFF3C832
  FFF3C82A  6216              add     #1, r6
loc_FFF3C82C:
  ; XREF IN: 0xFFF3C81F(Code_Near_Jump)
  FFF3C82C  5B66              movu.b  r6, r6
  FFF3C82E  4786              cmp     r8, r6
  FFF3C830  29F1              blt.b   loc_FFF3C821  ; XREF OUT: 0xFFF3C821:loc_FFF3C821
loc_FFF3C832:
  ; XREF IN: 0xFFF3C829(Code_Near_Jump)
  FFF3C832  4786              cmp     r8, r6
  FFF3C834  2812              bge.b   loc_FFF3C846  ; XREF OUT: 0xFFF3C846:loc_FFF3C846
  FFF3C836  6623              mov.l   #2, r3
  FFF3C838  EFA2              mov.l   r10, r2
  FFF3C83A  EF61              mov.l   r6, r1
  FFF3C83C  050A6801          bsr.a   sub_FFF53046  ; XREF OUT: 0xFFF53046:sub_FFF53046
  FFF3C840  F87401            mov.b   #1, [r7]
  FFF3C843  6609              mov.l   #0, r9
  FFF3C845  08                bra.s   loc_FFF3C84D  ; XREF OUT: 0xFFF3C84D:loc_FFF3C84D
loc_FFF3C846:
  ; XREF IN: 0xFFF3C81B(Code_Near_Jump), 0xFFF3C834(Code_Near_Jump)
  FFF3C846  F87402            mov.b   #2, [r7]
  FFF3C849  0C                bra.s   loc_FFF3C84D  ; XREF OUT: 0xFFF3C84D:loc_FFF3C84D
loc_FFF3C84A:
  ; XREF IN: 0xFFF3C807(Code_Near_Jump), 0xFFF3C80F(Code_Near_Jump)
  FFF3C84A  F87400            mov.b   #0, [r7]
loc_FFF3C84D:
  ; XREF IN: 0xFFF3C845(Code_Near_Jump), 0xFFF3C849(Code_Near_Jump)
  FFF3C84D  EF91              mov.l   r9, r1
  FFF3C84F  3F6A05            rtsd    #14h, r6-r10
