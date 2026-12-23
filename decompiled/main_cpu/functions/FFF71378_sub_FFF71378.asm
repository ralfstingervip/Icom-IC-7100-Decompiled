; ============================================================================
; Function: sub_FFF71378
; Address:  0xFFF71378 - 0xFFF71441 (size=201 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF71953 (sub_FFF718BC) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF70973 (sub_FFF70973) [Code_Near_Call]
;   -> 0xFFF703EC (sub_FFF703EC) [Code_Near_Call]
;   -> 0xFFF71164 (sub_FFF71164) [Code_Near_Call]
;   -> 0xFFF7057E (sub_FFF7057E) [Code_Near_Call]
;   -> 0xFFF715D5 (sub_FFF715D5) [Code_Near_Call]
;   -> 0xFFF70245 (sub_FFF70245) [Code_Near_Call]
; ============================================================================

sub_FFF71378:
  ; XREF IN: 0xFFF71953(Code_Near_Call)
  FFF71378  6E68              pushm   r6-r8
  FFF7137A  6040              sub     #4, sp
  FFF7137C  FB4E000008        mov.l   #SYSTEM_BASE, r4  ; XREF OUT: 0x00080000:SYSTEM_BASE
  FFF71381  A94D              mov.l   14h[r4], r5
  FFF71383  7BF5              bclr    #1Fh, r5
  FFF71385  A14D              mov.l   r5, 14h[r4]
  FFF71387  FB5E408208        mov.l   #SCI0_BASE, r5  ; XREF OUT: 0x00088240:SCI0_BASE
  FFF7138C  3C5200            mov.b   #0, 2[r5]
  FFF7138F  F85480            mov.b   #-80h, [r5]
  FFF71392  3C5672            mov.b   #72h, 6[r5] ; 'r'
  FFF71395  F55504            btst    #5, 4[r5].b
  FFF71398  11                beq.s   loc_FFF713A1  ; XREF OUT: 0xFFF713A1:loc_FFF713A1
  FFF71399  F15D04            bclr    #5, 4[r5].b
loc_FFF7139C:
  ; XREF IN: 0xFFF7139F(Code_Near_Jump)
  FFF7139C  F55504            btst    #5, 4[r5].b
  FFF7139F  21FD              bne.b   loc_FFF7139C  ; XREF OUT: 0xFFF7139C:loc_FFF7139C
loc_FFF713A1:
  ; XREF IN: 0xFFF71398(Code_Near_Jump)
  FFF713A1  F55404            btst    #4, 4[r5].b
  FFF713A4  11                beq.s   loc_FFF713AD  ; XREF OUT: 0xFFF713AD:loc_FFF713AD
  FFF713A5  F15C04            bclr    #4, 4[r5].b
loc_FFF713A8:
  ; XREF IN: 0xFFF713AB(Code_Near_Jump)
  FFF713A8  F55404            btst    #4, 4[r5].b
  FFF713AB  21FD              bne.b   loc_FFF713A8  ; XREF OUT: 0xFFF713A8:loc_FFF713A8
loc_FFF713AD:
  ; XREF IN: 0xFFF713A4(Code_Near_Jump)
  FFF713AD  F55304            btst    #3, 4[r5].b
  FFF713B0  11                beq.s   loc_FFF713B9  ; XREF OUT: 0xFFF713B9:loc_FFF713B9
  FFF713B1  F15B04            bclr    #3, 4[r5].b
loc_FFF713B4:
  ; XREF IN: 0xFFF713B7(Code_Near_Jump)
  FFF713B4  F55304            btst    #3, 4[r5].b
  FFF713B7  21FD              bne.b   loc_FFF713B4  ; XREF OUT: 0xFFF713B4:loc_FFF713B4
loc_FFF713B9:
  ; XREF IN: 0xFFF713B0(Code_Near_Jump)
  FFF713B9  3C5700            mov.b   #0, 7[r5]
  FFF713BC  3C5100            mov.b   #0, 1[r5]
  FFF713BF  FB5E02C008        mov.l   #byte_8C002, r5  ; XREF OUT: 0x0008C002:byte_8C002
  FFF713C4  F15B20            bclr    #3, 20h[r5].b
  FFF713C7  FB42EA880000      mov.l   #byte_88EA, r4  ; XREF OUT: 0x000088EA:byte_88EA
  FFF713CD  5B11              movu.b  r1, r1
  FFF713CF  FED145            movu.w  [r1, r4], r5
  FFF713D2  754780            mov.l   #-80h, r7
  FFF713D5  4F52              mul     r5, r2
  FFF713D7  EF28              mov.l   r2, r8
loc_FFF713D9:
  ; XREF IN: 0xFFF71429(Code_Near_Jump)
  FFF713D9  EF81              mov.l   r8, r1
  FFF713DB  0598F5FF          bsr.a   sub_FFF70973  ; XREF OUT: 0xFFF70973:sub_FFF70973
  FFF713DF  6614              mov.l   #1, r4
  FFF713E1  EF12              mov.l   r1, r2
  FFF713E3  EF43              mov.l   r4, r3
  FFF713E5  754159            mov.l   #59h, r1 ; 'Y'
  FFF713E8  0504F0FF          bsr.a   sub_FFF703EC  ; XREF OUT: 0xFFF703EC:sub_FFF703EC
  FFF713EC  FBF2AB2B0100      mov.l   #byte_12BAB, r15  ; XREF OUT: 0x00012BAB:byte_12BAB
  FFF713F2  58F5              movu.b  [r15], r5
  FFF713F4  6145              cmp     #4, r5
  FFF713F6  2045              beq.b   loc_FFF7143B  ; XREF OUT: 0xFFF7143B:loc_FFF7143B
  FFF713F8  6101              cmp     #0, r1
  FFF713FA  2907              blt.b   loc_FFF71401  ; XREF OUT: 0xFFF71401:loc_FFF71401
  FFF713FC  6601              mov.l   #0, r1
  FFF713FE  3F6804            rtsd    #10h, r6-r8
loc_FFF71401:
  ; XREF IN: 0xFFF713FA(Code_Near_Jump)
  FFF71401  3963FD            bsr.w   sub_FFF71164  ; XREF OUT: 0xFFF71164:sub_FFF71164
  FFF71404  F804FD            mov.b   #-3, 4+var_4[sp]
  FFF71407  EF02              mov.l   sp, r2
  FFF71409  6611              mov.l   #1, r1
  FFF7140B  0573F1FF          bsr.a   sub_FFF7057E  ; XREF OUT: 0xFFF7057E:sub_FFF7057E
  FFF7140F  39C601            bsr.w   sub_FFF715D5  ; XREF OUT: 0xFFF715D5:sub_FFF715D5
  FFF71412  EF16              mov.l   r1, r6
  FFF71414  6101              cmp     #0, r1
  FFF71416  2811              bge.b   loc_FFF71427  ; XREF OUT: 0xFFF71427:loc_FFF71427
  FFF71418  FB12007D43C0      mov.l   #-3FBC8300h, r1
  FFF7141E  0527EEFF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF71422  EF61              mov.l   r6, r1
  FFF71424  3F6804            rtsd    #10h, r6-r8
loc_FFF71427:
  ; XREF IN: 0xFFF71416(Code_Near_Jump)
  FFF71427  6017              sub     #1, r7
  FFF71429  21B0              bne.b   loc_FFF713D9  ; XREF OUT: 0xFFF713D9:loc_FFF713D9
  FFF7142B  FB12008243C0      mov.l   #-3FBC7E00h, r1
  FFF71431  0514EEFF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF71435  FB16FE            mov.l   #-2, r1
  FFF71438  3F6804            rtsd    #10h, r6-r8
loc_FFF7143B:
  ; XREF IN: 0xFFF713F6(Code_Near_Jump)
  FFF7143B  FB16FB            mov.l   #-5, r1
  FFF7143E  3F6804            rtsd    #10h, r6-r8
