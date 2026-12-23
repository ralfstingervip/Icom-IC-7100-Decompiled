; ============================================================================
; Function: sub_FFF034B5
; Address:  0xFFF034B5 - 0xFFF0352E (size=121 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF28EF2 (sub_FFF28ED0) [Code_Near_Call]
; ============================================================================

sub_FFF034B5:
  ; XREF IN: 0xFFF28EF2(Code_Near_Call)
  FFF034B5  FB22B6B50000      mov.l   #byte_B5B6, r2  ; XREF OUT: 0x0000B5B6:byte_B5B6
  FFF034BB  FBF2F1880000      mov.l   #byte_88F1, r15  ; XREF OUT: 0x000088F1:byte_88F1
  FFF034C1  712302            add     #2, r2, r3
  FFF034C4  58F1              movu.b  [r15], r1
  FFF034C6  F436              btst    #6, [r3].b
  FFF034C8  FCDB52            scgeu.l r5
  FFF034CB  FC3715            xor     r1, r5
  FFF034CE  2010              beq.b   loc_FFF034DE  ; XREF OUT: 0xFFF034DE:loc_FFF034DE
  FFF034D0  FD74D101          xor     #1, r1
  FFF034D4  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF034DA  C3F1              mov.b   r1, [r15]
  FFF034DC  F054              bset    #4, [r5].b
loc_FFF034DE:
  ; XREF IN: 0xFFF034CE(Code_Near_Jump)
  FFF034DE  FBF2F2880000      mov.l   #byte_88F2, r15  ; XREF OUT: 0x000088F2:byte_88F2
  FFF034E4  58F1              movu.b  [r15], r1
  FFF034E6  F437              btst    #7, [r3].b
  FFF034E8  FCDB52            scgeu.l r5
  FFF034EB  FC3715            xor     r1, r5
  FFF034EE  2010              beq.b   loc_FFF034FE  ; XREF OUT: 0xFFF034FE:loc_FFF034FE
  FFF034F0  FD74D101          xor     #1, r1
  FFF034F4  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF034FA  C3F1              mov.b   r1, [r15]
  FFF034FC  F054              bset    #4, [r5].b
loc_FFF034FE:
  ; XREF IN: 0xFFF034EE(Code_Near_Jump)
  FFF034FE  6601              mov.l   #0, r1
  FFF03500  F431              btst    #1, [r3].b
  FFF03502  15                beq.s   loc_FFF03507  ; XREF OUT: 0xFFF03507:loc_FFF03507
  FFF03503  6611              mov.l   #1, r1
  FFF03505  2E14              bra.b   loc_FFF03519  ; XREF OUT: 0xFFF03519:loc_FFF03519
loc_FFF03507:
  ; XREF IN: 0xFFF03502(Code_Near_Jump)
  FFF03507  F425              btst    #5, [r2].b
  FFF03509  15                beq.s   loc_FFF0350E  ; XREF OUT: 0xFFF0350E:loc_FFF0350E
  FFF0350A  6621              mov.l   #2, r1
  FFF0350C  2E0D              bra.b   loc_FFF03519  ; XREF OUT: 0xFFF03519:loc_FFF03519
loc_FFF0350E:
  ; XREF IN: 0xFFF03509(Code_Near_Jump)
  FFF0350E  F426              btst    #6, [r2].b
  FFF03510  14                beq.s   loc_FFF03514  ; XREF OUT: 0xFFF03514:loc_FFF03514
  FFF03511  6631              mov.l   #3, r1
  FFF03513  0E                bra.s   loc_FFF03519  ; XREF OUT: 0xFFF03519:loc_FFF03519
loc_FFF03514:
  ; XREF IN: 0xFFF03510(Code_Near_Jump)
  FFF03514  F427              btst    #7, [r2].b
  FFF03516  13                beq.s   loc_FFF03519  ; XREF OUT: 0xFFF03519:loc_FFF03519
  FFF03517  6641              mov.l   #4, r1
loc_FFF03519:
  ; XREF IN: 0xFFF03505(Code_Near_Jump), 0xFFF0350C(Code_Near_Jump), 0xFFF03513(Code_Near_Jump), 0xFFF03516(Code_Near_Jump)
  FFF03519  FB32F3880000      mov.l   #byte_88F3, r3  ; XREF OUT: 0x000088F3:byte_88F3
  FFF0351F  4431              cmp     [r3], r1
  FFF03521  200C              beq.b   loc_FFF0352D  ; XREF OUT: 0xFFF0352D:loc_FFF0352D
  FFF03523  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF03529  F054              bset    #4, [r5].b
  FFF0352B  C331              mov.b   r1, [r3]
loc_FFF0352D:
  ; XREF IN: 0xFFF03521(Code_Near_Jump)
  FFF0352D  02                rts
