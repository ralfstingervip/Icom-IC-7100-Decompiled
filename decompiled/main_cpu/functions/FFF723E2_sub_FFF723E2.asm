; ============================================================================
; Function: sub_FFF723E2
; Address:  0xFFF723E2 - 0xFFF7248E (size=172 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF73415 (sub_FFF730B0) [Code_Near_Call]
;   <- 0xFFF73537 (sub_FFF73486) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF72119 (sub_FFF72119) [Code_Near_Call]
;   -> 0xFFF72370 (sub_FFF72370) [Code_Near_Call]
;   -> 0xFFF72066 (sub_FFF72066) [Code_Near_Call]
; ============================================================================

sub_FFF723E2:
  ; XREF IN: 0xFFF73415(Code_Near_Call), 0xFFF73537(Code_Near_Call)
  FFF723E2  6E69              pushm   r6-r9
  FFF723E4  6040              sub     #4, sp
  FFF723E6  EF29              mov.l   r2, r9
  FFF723E8  EF37              mov.l   r3, r7
  FFF723EA  EF04              mov.l   sp, r4
  FFF723EC  6612              mov.l   #1, r2
  FFF723EE  EF93              mov.l   r9, r3
  FFF723F0  EF18              mov.l   r1, r8
  FFF723F2  AF96              mov.l   78h[r1], r6
  FFF723F4  3925FD            bsr.w   sub_FFF72119  ; XREF OUT: 0xFFF72119:sub_FFF72119
  FFF723F7  6101              cmp     #0, r1
  FFF723F9  3B9200            bne.w   loc_FFF7248B  ; XREF OUT: 0xFFF7248B:loc_FFF7248B
  FFF723FC  AF64              mov.l   70h[r6], r4
  FFF723FE  6117              cmp     #1, r7
  FFF72400  214B              bne.b   loc_FFF7244B  ; XREF OUT: 0xFFF7244B:loc_FFF7244B
  FFF72402  6134              cmp     #3, r4
  FFF72404  211F              bne.b   loc_FFF72423  ; XREF OUT: 0xFFF72423:loc_FFF72423
  FFF72406  EC03              mov.l   4+var_4[sp], r3
  FFF72408  FB42FFFFFF03      mov.l   #3FFFFFFh, r4
  FFF7240E  FF4534            and     r3, r4, r5
  FFF72411  4745              cmp     r4, r5
  FFF72413  2131              bne.b   loc_FFF72444  ; XREF OUT: 0xFFF72444:loc_FFF72444
  FFF72415  7DB3              btst    #1Bh, r3
  FFF72417  2026              beq.b   loc_FFF7243D  ; XREF OUT: 0xFFF7243D:loc_FFF7243D
  FFF72419  7DA3              btst    #1Ah, r3
  FFF7241B  2022              beq.b   loc_FFF7243D  ; XREF OUT: 0xFFF7243D:loc_FFF7243D
  FFF7241D  7BB3              bclr    #1Bh, r3
  FFF7241F  E303              mov.l   r3, 4+var_4[sp]
  FFF72421  2E57              bra.b   loc_FFF72478  ; XREF OUT: 0xFFF72478:loc_FFF72478
loc_FFF72423:
  ; XREF IN: 0xFFF72404(Code_Near_Jump)
  FFF72423  EC04              mov.l   4+var_4[sp], r4
  FFF72425  EF45              mov.l   r4, r5
  FFF72427  7625FF3F          and     #3FFFh, r5
  FFF7242B  7605FF3F          cmp     #3FFFh, r5
  FFF7242F  2115              bne.b   loc_FFF72444  ; XREF OUT: 0xFFF72444:loc_FFF72444
  FFF72431  7CF4              btst    #0Fh, r4
  FFF72433  12                beq.s   loc_FFF7243D  ; XREF OUT: 0xFFF7243D:loc_FFF7243D
  FFF72434  7CE4              btst    #0Eh, r4
  FFF72436  17                beq.s   loc_FFF7243D  ; XREF OUT: 0xFFF7243D:loc_FFF7243D
  FFF72437  7AF4              bclr    #0Fh, r4
  FFF72439  E304              mov.l   r4, 4+var_4[sp]
  FFF7243B  2E3D              bra.b   loc_FFF72478  ; XREF OUT: 0xFFF72478:loc_FFF72478
loc_FFF7243D:
  ; XREF IN: 0xFFF72417(Code_Near_Jump), 0xFFF7241B(Code_Near_Jump), 0xFFF72433(Code_Near_Jump), 0xFFF72436(Code_Near_Jump)
  FFF7243D  FB1AFBB9          mov.l   #-4605h, r1
  FFF72441  3F6905            rtsd    #14h, r6-r9
loc_FFF72444:
  ; XREF IN: 0xFFF72413(Code_Near_Jump), 0xFFF7242F(Code_Near_Jump)
  FFF72444  FB1AFDB9          mov.l   #-4603h, r1
  FFF72448  3F6905            rtsd    #14h, r6-r9
loc_FFF7244B:
  ; XREF IN: 0xFFF72400(Code_Near_Jump)
  FFF7244B  ACED              mov.l   4Ch[r6], r5
  FFF7244D  6445              and     #4, r5
  FFF7244F  6134              cmp     #3, r4
  FFF72451  2116              bne.b   loc_FFF72467  ; XREF OUT: 0xFFF72467:loc_FFF72467
  FFF72453  6105              cmp     #0, r5
  FFF72455  14                beq.s   loc_FFF72459  ; XREF OUT: 0xFFF72459:loc_FFF72459
  FFF72456  6605              mov.l   #0, r5
  FFF72458  0F                bra.s   loc_FFF7245F  ; XREF OUT: 0xFFF7245F:loc_FFF7245F
loc_FFF72459:
  ; XREF IN: 0xFFF72455(Code_Near_Jump)
  FFF72459  FB5200000004      mov.l   #4000000h, r5
loc_FFF7245F:
  ; XREF IN: 0xFFF72458(Code_Near_Jump)
  FFF7245F  7435FFFFFF0F      or      #0FFFFFFFh, r5
  FFF72465  2E11              bra.b   loc_FFF72476  ; XREF OUT: 0xFFF72476:loc_FFF72476
loc_FFF72467:
  ; XREF IN: 0xFFF72451(Code_Near_Jump)
  FFF72467  6105              cmp     #0, r5
  FFF72469  14                beq.s   loc_FFF7246D  ; XREF OUT: 0xFFF7246D:loc_FFF7246D
  FFF7246A  6605              mov.l   #0, r5
  FFF7246C  0D                bra.s   loc_FFF72471  ; XREF OUT: 0xFFF72471:loc_FFF72471
loc_FFF7246D:
  ; XREF IN: 0xFFF72469(Code_Near_Jump)
  FFF7246D  FB5A0040          mov.l   #4000h, r5
loc_FFF72471:
  ; XREF IN: 0xFFF7246C(Code_Near_Jump)
  FFF72471  7735FFFF00        or      #0FFFFh, r5
loc_FFF72476:
  ; XREF IN: 0xFFF72465(Code_Near_Jump)
  FFF72476  E305              mov.l   r5, 4+var_4[sp]
loc_FFF72478:
  ; XREF IN: 0xFFF72421(Code_Near_Jump), 0xFFF7243B(Code_Near_Jump)
  FFF72478  EF04              mov.l   sp, r4
  FFF7247A  6612              mov.l   #1, r2
  FFF7247C  EF81              mov.l   r8, r1
  FFF7247E  EF93              mov.l   r9, r3
  FFF72480  39F0FE            bsr.w   sub_FFF72370  ; XREF OUT: 0xFFF72370:sub_FFF72370
  FFF72483  6101              cmp     #0, r1
  FFF72485  1E                bne.s   loc_FFF7248B  ; XREF OUT: 0xFFF7248B:loc_FFF7248B
  FFF72486  EF91              mov.l   r9, r1
  FFF72488  39DEFB            bsr.w   sub_FFF72066  ; XREF OUT: 0xFFF72066:sub_FFF72066
loc_FFF7248B:
  ; XREF IN: 0xFFF723F9(Code_Near_Jump), 0xFFF72485(Code_Near_Jump)
  FFF7248B  3F6905            rtsd    #14h, r6-r9
