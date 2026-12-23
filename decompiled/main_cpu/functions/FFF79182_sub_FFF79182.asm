; ============================================================================
; Function: sub_FFF79182
; Address:  0xFFF79182 - 0xFFF7928F (size=269 bytes, chunks=1)
; Callers (8):
;   <- 0xFFF5FDF2 (sub_FFF5FD3D) [Code_Near_Call]
;   <- 0xFFF5FE09 (sub_FFF5FD3D) [Code_Near_Call]
;   <- 0xFFF5FEC6 (sub_FFF5FD3D) [Code_Near_Call]
;   <- 0xFFF5FEDD (sub_FFF5FD3D) [Code_Near_Call]
;   <- 0xFFF5FF28 (sub_FFF5FEEE) [Code_Near_Call]
;   <- 0xFFF60DC7 (sub_FFF60D8D) [Code_Near_Call]
;   <- 0xFFF79A75 (sub_FFF79A5C) [Code_Near_Call]
;   <- 0xFFF79A9A (sub_FFF79A7C) [Code_Near_Call]
; Callees (10):
;   -> 0xFFF7A588 (sub_FFF7A588) [Code_Near_Call]
;   -> 0xFFF7A572 (sub_FFF7A572) [Code_Near_Call]
;   -> 0xFFF7A535 (sub_FFF7A535) [Code_Near_Call]
;   -> 0xFFF78068 (sub_FFF78068) [Code_Near_Call]
;   -> 0xFFF78782 (sub_FFF78782) [Code_Near_Call]
;   -> 0xFFF78326 (sub_FFF78326) [Code_Near_Call]
;   -> 0xFFF778DB (sub_FFF778DB) [Code_Near_Call]
;   -> 0xFFF77628 (sub_FFF77628) [Code_Near_Call]
;   -> 0xFFF76E97 (sub_FFF76E97) [Code_Near_Call]
;   -> 0xFFF7A54B (sub_FFF7A54B) [Code_Near_Call]
; ============================================================================

sub_FFF79182:
  ; XREF IN: 0xFFF5FDF2(Code_Near_Call), 0xFFF5FE09(Code_Near_Call), 0xFFF5FEC6(Code_Near_Call), 0xFFF5FEDD(Code_Near_Call), 0xFFF5FF28(Code_Near_Call), 0xFFF60DC7(Code_Near_Call), 0xFFF79A75(Code_Near_Call), 0xFFF79A9A(Code_Near_Call)
  FFF79182  6E68              pushm   r6-r8
  FFF79184  720034FF          add     #-0CCh, sp, sp
  FFF79188  E301              mov.l   r1, 0CCh+var_CC[sp]
  FFF7918A  EF27              mov.l   r2, r7
  FFF7918C  EC02              mov.l   0CCh+var_CC[sp], r2
  FFF7918E  FB52EC2B0000      mov.l   #byte_2BEC, r5  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF79194  3E8E00            mov.l   #0, 0CCh+var_54[sp]
  FFF79197  710104            add     #0CCh+var_C8, sp, r1
  FFF7919A  754337            mov.l   #37h, r3 ; '7'
  FFF7919D  EC58              mov.l   [r5], r8
  FFF7919F  05E91300          bsr.a   sub_FFF7A588  ; XREF OUT: 0xFFF7A588:sub_FFF7A588
  FFF791A3  711600            add     #0, r1, r6
  FFF791A6  3BDD00            bne.w   loc_FFF79283  ; XREF OUT: 0xFFF79283:loc_FFF79283
  FFF791A9  710504            add     #0CCh+var_C8, sp, r5
  FFF791AC  E305              mov.l   r5, 0CCh+var_CC[sp]
  FFF791AE  71013C            add     #0CCh+var_90, sp, r1
  FFF791B1  754334            mov.l   #34h, r3 ; '4'
  FFF791B4  EF72              mov.l   r7, r2
  FFF791B6  05BC1300          bsr.a   sub_FFF7A572  ; XREF OUT: 0xFFF7A572:sub_FFF7A572
  FFF791BA  755134            cmp     #34h, r1 ; '4'
  FFF791BD  3BCB00            bne.w   loc_FFF79288  ; XREF OUT: 0xFFF79288:loc_FFF79288
  FFF791C0  AC8D              mov.l   0CCh+var_80[sp], r5
  FFF791C2  7625FF01          and     #1FFh, r5
  FFF791C6  A48D              mov.l   r5, 0CCh+var_80[sp]
  FFF791C8  EC81              mov.l   [r8], r1
  FFF791CA  056B1300          bsr.a   sub_FFF7A535  ; XREF OUT: 0xFFF7A535:sub_FFF7A535
  FFF791CE  6601              mov.l   #0, r1
  FFF791D0  3998EE            bsr.w   sub_FFF78068  ; XREF OUT: 0xFFF78068:sub_FFF78068
  FFF791D3  710570            add     #0CCh+var_5C, sp, r5
  FFF791D6  7EA5              push.l  r5
  FFF791D8  710478            add     #0D0h+var_58, sp, r4
  FFF791DB  71037C            add     #0D0h+var_54, sp, r3
  FFF791DE  710104            add     #0D0h+var_CC, sp, r1
  FFF791E1  6602              mov.l   #0, r2
  FFF791E3  399FF5            bsr.w   sub_FFF78782  ; XREF OUT: 0xFFF78782:sub_FFF78782
  FFF791E6  6240              add     #4, sp
  FFF791E8  711600            add     #0, r1, r6
  FFF791EB  3B7F00            bne.w   locret_FFF7926A  ; XREF OUT: 0xFFF7926A:locret_FFF7926A
  FFF791EE  AF0C              mov.l   0CCh+var_58[sp], r4
  FFF791F0  71017C            add     #0CCh+var_50, sp, r1
  FFF791F3  A8C5              mov.l   8[r4], r5
  FFF791F5  754338            mov.l   #38h, r3 ; '8'
  FFF791F8  6215              add     #1, r5
  FFF791FA  A0C5              mov.l   r5, 8[r4]
  FFF791FC  6602              mov.l   #0, r2
  FFF791FE  7F88              sstr.b
  FFF79200  71057C            add     #0CCh+var_50, sp, r5
  FFF79203  7EA5              push.l  r5
  FFF79205  7205B800          add     #0D0h+var_18, sp, r5
  FFF79209  7EA5              push.l  r5
  FFF7920B  7205C000          add     #0D4h+var_14, sp, r5
  FFF7920F  7EA5              push.l  r5
  FFF79211  AF8A              mov.l   0D8h+var_5C[sp], r2
  FFF79213  71030C            add     #0D8h+var_CC, sp, r3
  FFF79216  72018000          add     #0D8h+var_58, sp, r1
  FFF7921A  6604              mov.l   #0, r4
  FFF7921C  390AF1            bsr.w   sub_FFF78326  ; XREF OUT: 0xFFF78326:sub_FFF78326
  FFF7921F  62C0              add     #0Ch, sp
  FFF79221  711600            add     #0, r1, r6
  FFF79224  2146              bne.b   locret_FFF7926A  ; XREF OUT: 0xFFF7926A:locret_FFF7926A
  FFF79226  6603              mov.l   #0, r3
  FFF79228  AF09              mov.l   0CCh+var_58[sp], r1
  FFF7922A  6644              mov.l   #4, r4
  FFF7922C  EF32              mov.l   r3, r2
  FFF7922E  39ADE6            bsr.w   sub_FFF778DB  ; XREF OUT: 0xFFF778DB:sub_FFF778DB
  FFF79231  6101              cmp     #0, r1
  FFF79233  17                beq.s   loc_FFF7923A  ; XREF OUT: 0xFFF7923A:loc_FFF7923A
  FFF79234  FB6AFFB9          mov.l   #-4601h, r6
  FFF79238  2E2A              bra.b   loc_FFF79262  ; XREF OUT: 0xFFF79262:loc_FFF79262
loc_FFF7923A:
  ; XREF IN: 0xFFF79233(Code_Near_Jump)
  FFF7923A  ED012D            mov.l   0CCh+var_18[sp], r1
  FFF7923D  B81D              movu.w  2[r1], r5
  FFF7923F  7C65              btst    #6, r5
  FFF79241  211D              bne.b   loc_FFF7925E  ; XREF OUT: 0xFFF7925E:loc_FFF7925E
  FFF79243  AF0C              mov.l   0CCh+var_58[sp], r4
  FFF79245  B8C5              movu.w  4[r4], r5
  FFF79247  7C05              btst    #0, r5
  FFF79249  2115              bne.b   loc_FFF7925E  ; XREF OUT: 0xFFF7925E:loc_FFF7925E
  FFF7924B  6605              mov.l   #0, r5
  FFF7924D  A40D              mov.l   r5, 0CCh+var_88[sp]
  FFF7924F  D70524            mov.w   r5, 0CCh+var_84[sp]
  FFF79252  A945              mov.l   10h[r4], r5
  FFF79254  71023C            add     #0CCh+var_90, sp, r2
  FFF79257  AADC              mov.l   2Ch[r5], r4
  FFF79259  7F14              jsr     r4
  FFF7925B  EF16              mov.l   r1, r6
  FFF7925D  0D                bra.s   loc_FFF79262  ; XREF OUT: 0xFFF79262:loc_FFF79262
loc_FFF7925E:
  ; XREF IN: 0xFFF79241(Code_Near_Jump), 0xFFF79249(Code_Near_Jump)
  FFF7925E  FB6AF9B9          mov.l   #-4607h, r6
loc_FFF79262:
  ; XREF IN: 0xFFF79238(Code_Near_Jump), 0xFFF7925D(Code_Near_Jump)
  FFF79262  ED012D            mov.l   0CCh+var_18[sp], r1
  FFF79265  6622              mov.l   #2, r2
  FFF79267  39C1E3            bsr.w   sub_FFF77628  ; XREF OUT: 0xFFF77628:sub_FFF77628
locret_FFF7926A:
  ; XREF IN: 0xFFF791EB(Code_Near_Jump), 0xFFF79224(Code_Near_Jump)
  FFF7926A  AF81              mov.l   0CCh+var_54[sp], r1
  FFF7926C  6101              cmp     #0, r1
  FFF7926E  14                beq.s   locret_FFF79272  ; XREF OUT: 0xFFF79272:locret_FFF79272
  FFF7926F  3928DC            bsr.w   sub_FFF76E97  ; XREF OUT: 0xFFF76E97:sub_FFF76E97
locret_FFF79272:
  ; XREF IN: 0xFFF7926E(Code_Near_Jump)
  FFF79272  AF0C              mov.l   0CCh+var_58[sp], r4
  FFF79274  6104              cmp     #0, r4
  FFF79276  17                beq.s   loc_FFF7927D  ; XREF OUT: 0xFFF7927D:loc_FFF7927D
  FFF79277  A8C5              mov.l   8[r4], r5
  FFF79279  6015              sub     #1, r5
  FFF7927B  A0C5              mov.l   r5, 8[r4]
loc_FFF7927D:
  ; XREF IN: 0xFFF79276(Code_Near_Jump)
  FFF7927D  EC81              mov.l   [r8], r1
  FFF7927F  05CC1200          bsr.a   sub_FFF7A54B  ; XREF OUT: 0xFFF7A54B:sub_FFF7A54B
loc_FFF79283:
  ; XREF IN: 0xFFF791A6(Code_Near_Jump)
  FFF79283  EF61              mov.l   r6, r1
  FFF79285  3F6836            rtsd    #0D8h, r6-r8
loc_FFF79288:
  ; XREF IN: 0xFFF791BD(Code_Near_Jump)
  FFF79288  FB1AEAB9          mov.l   #-4616h, r1
  FFF7928C  3F6836            rtsd    #0D8h, r6-r8
