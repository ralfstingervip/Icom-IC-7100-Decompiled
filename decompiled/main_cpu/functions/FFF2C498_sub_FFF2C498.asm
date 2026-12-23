; ============================================================================
; Function: sub_FFF2C498
; Address:  0xFFF2C498 - 0xFFF2C53B (size=163 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2C667 (sub_FFF2C64A) [Code_Near_Call]
;   <- 0xFFF34196 (sub_FFF34181) [Code_Near_Jump]
; Callees (2):
;   -> 0xFFF295CD (sub_FFF295CD) [Code_Near_Call]
;   -> 0xFFF0E548 (sub_FFF0E548) [Code_Near_Call]
; ============================================================================

sub_FFF2C498:
  ; XREF IN: 0xFFF2C667(Code_Near_Call), 0xFFF34196(Code_Near_Jump)
  FFF2C498  6E67              pushm   r6-r7
  FFF2C49A  6080              sub     #8, sp
  FFF2C49C  5B13              movu.b  r1, r3
  FFF2C49E  FB22C0C10000      mov.l   #byte_C1C0, r2  ; XREF OUT: 0x0000C1C0:byte_C1C0
  FFF2C4A4  FDC134            shll    #1, r3, r4
  FFF2C4A7  FE6425            mov.l   [r4, r2], r5
  FFF2C4AA  6617              mov.l   #1, r7
  FFF2C4AC  6105              cmp     #0, r5
  FFF2C4AE  3B8600            bne.w   loc_FFF2C534  ; XREF OUT: 0xFFF2C534:loc_FFF2C534
  FFF2C4B1  EF02              mov.l   sp, r2
  FFF2C4B3  710104            add     #8+var_4, sp, r1
  FFF2C4B6  0517D1FF          bsr.a   sub_FFF295CD  ; XREF OUT: 0xFFF295CD:sub_FFF295CD
  FFF2C4BA  A80D              mov.l   8+var_4[sp], r5
  FFF2C4BC  6105              cmp     #0, r5
  FFF2C4BE  211D              bne.b   loc_FFF2C4DB  ; XREF OUT: 0xFFF2C4DB:loc_FFF2C4DB
  FFF2C4C0  EC05              mov.l   8+var_8[sp], r5
  FFF2C4C2  6105              cmp     #0, r5
  FFF2C4C4  2070              beq.b   loc_FFF2C534  ; XREF OUT: 0xFFF2C534:loc_FFF2C534
  FFF2C4C6  7151FF            add     #-1, r5, r1
  FFF2C4C9  6602              mov.l   #0, r2
  FFF2C4CB  057D20FE          bsr.a   sub_FFF0E548  ; XREF OUT: 0xFFF0E548:sub_FFF0E548
  FFF2C4CF  7C71              btst    #7, r1
  FFF2C4D1  2063              beq.b   loc_FFF2C534  ; XREF OUT: 0xFFF2C534:loc_FFF2C534
  FFF2C4D3  FD74C17F          tst     #7Fh, r1
  FFF2C4D7  215D              bne.b   loc_FFF2C534  ; XREF OUT: 0xFFF2C534:loc_FFF2C534
  FFF2C4D9  2E5D              bra.b   loc_FFF2C536  ; XREF OUT: 0xFFF2C536:loc_FFF2C536
loc_FFF2C4DB:
  ; XREF IN: 0xFFF2C4BE(Code_Near_Jump)
  FFF2C4DB  715101            add     #1, r5, r1
  FFF2C4DE  EC05              mov.l   8+var_8[sp], r5
  FFF2C4E0  6602              mov.l   #0, r2
  FFF2C4E2  6105              cmp     #0, r5
  FFF2C4E4  2122              bne.b   loc_FFF2C506  ; XREF OUT: 0xFFF2C506:loc_FFF2C506
  FFF2C4E6  056220FE          bsr.a   sub_FFF0E548  ; XREF OUT: 0xFFF0E548:sub_FFF0E548
  FFF2C4EA  EF15              mov.l   r1, r5
  FFF2C4EC  7C71              btst    #7, r1
  FFF2C4EE  2046              beq.b   loc_FFF2C534  ; XREF OUT: 0xFFF2C534:loc_FFF2C534
  FFF2C4F0  75257F            and     #7Fh, r5
  FFF2C4F3  FB42F0060000      mov.l   #byte_6F0, r4  ; XREF OUT: 0x000006F0:byte_6F0
  FFF2C4F9  6C35              shll    #3, r5
  FFF2C4FB  4B54              add     r5, r4
  FFF2C4FD  5845              movu.b  [r4], r5
  FFF2C4FF  7555FF            cmp     #-1, r5
  FFF2C502  2132              bne.b   loc_FFF2C534  ; XREF OUT: 0xFFF2C534:loc_FFF2C534
  FFF2C504  2E32              bra.b   loc_FFF2C536  ; XREF OUT: 0xFFF2C536:loc_FFF2C536
loc_FFF2C506:
  ; XREF IN: 0xFFF2C4E4(Code_Near_Jump)
  FFF2C506  054220FE          bsr.a   sub_FFF0E548  ; XREF OUT: 0xFFF0E548:sub_FFF0E548
  FFF2C50A  EF16              mov.l   r1, r6
  FFF2C50C  EC01              mov.l   8+var_8[sp], r1
  FFF2C50E  6602              mov.l   #0, r2
  FFF2C510  6011              sub     #1, r1
  FFF2C512  053620FE          bsr.a   sub_FFF0E548  ; XREF OUT: 0xFFF0E548:sub_FFF0E548
  FFF2C516  A80B              mov.l   8+var_4[sp], r3
  FFF2C518  EC02              mov.l   8+var_8[sp], r2
  FFF2C51A  6213              add     #1, r3
  FFF2C51C  6012              sub     #1, r2
  FFF2C51E  EF14              mov.l   r1, r4
  FFF2C520  4723              cmp     r2, r3
  FFF2C522  2414              bgtu.b  loc_FFF2C536  ; XREF OUT: 0xFFF2C536:loc_FFF2C536
  FFF2C524  7C76              btst    #7, r6
  FFF2C526  200E              beq.b   loc_FFF2C534  ; XREF OUT: 0xFFF2C534:loc_FFF2C534
  FFF2C528  7C74              btst    #7, r4
  FFF2C52A  12                beq.s   loc_FFF2C534  ; XREF OUT: 0xFFF2C534:loc_FFF2C534
  FFF2C52B  75267F            and     #7Fh, r6
  FFF2C52E  75247F            and     #7Fh, r4
  FFF2C531  4746              cmp     r4, r6
  FFF2C533  13                beq.s   loc_FFF2C536  ; XREF OUT: 0xFFF2C536:loc_FFF2C536
loc_FFF2C534:
  ; XREF IN: 0xFFF2C4AE(Code_Near_Jump), 0xFFF2C4C4(Code_Near_Jump), 0xFFF2C4D1(Code_Near_Jump), 0xFFF2C4D7(Code_Near_Jump), 0xFFF2C4EE(Code_Near_Jump), 0xFFF2C502(Code_Near_Jump), 0xFFF2C526(Code_Near_Jump), 0xFFF2C52A(Code_Near_Jump)
  FFF2C534  6607              mov.l   #0, r7
loc_FFF2C536:
  ; XREF IN: 0xFFF2C4D9(Code_Near_Jump), 0xFFF2C504(Code_Near_Jump), 0xFFF2C522(Code_Near_Jump), 0xFFF2C533(Code_Near_Jump)
  FFF2C536  EF71              mov.l   r7, r1
  FFF2C538  3F6704            rtsd    #10h, r6-r7
