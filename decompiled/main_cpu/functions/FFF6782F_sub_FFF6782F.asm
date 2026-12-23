; ============================================================================
; Function: sub_FFF6782F
; Address:  0xFFF6782F - 0xFFF67918 (size=233 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF67B01 (sub_FFF67AF3) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF13E5E (sub_FFF13E5E) [Code_Near_Call]
;   -> 0xFFF645EF (sub_FFF645EF) [Code_Near_Call]
;   -> 0xFFF13E6E (sub_FFF13E6E) [Code_Near_Call]
;   -> 0xFFF13E78 (sub_FFF13E78) [Code_Near_Call]
; ============================================================================

sub_FFF6782F:
  ; XREF IN: 0xFFF67B01(Code_Near_Call)
  FFF6782F  7EA6              push.l  r6
  FFF67831  FB62B81A0000      mov.l   #byte_1AB8, r6  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF67837  A9EB              mov.l   1Ch[r6], r3
  FFF67839  6103              cmp     #0, r3
  FFF6783B  2072              beq.b   loc_FFF678AD  ; XREF OUT: 0xFFF678AD:loc_FFF678AD
  FFF6783D  FB52D81A0000      mov.l   #byte_1AD8, r5  ; XREF OUT: 0x00001AD8:byte_1AD8
  FFF67843  BADA              movu.w  16h[r5], r2
  FFF67845  FB42B6CB0107      mov.l   #701CBB6h, r4
  FFF6784B  FB12941B0000      mov.l   #byte_1B94, r1  ; XREF OUT: 0x00001B94:byte_1B94
  FFF67851  F86400            mov.b   #0, [r6]
  FFF67854  906A              mov.w   r2, 2[r6]
  FFF67856  F84600            mov.l   #0, [r4]
  FFF67859  D11101            mov.w   2[r1], [r1]
  FFF6785C  3C9101            mov.b   #1, 11h[r1]
  FFF6785F  6103              cmp     #0, r3
  FFF67861  281B              bge.b   loc_FFF6787C  ; XREF OUT: 0xFFF6787C:loc_FFF6787C
  FFF67863  FB42B81A0000      mov.l   #byte_1AB8, r4  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF67869  A9CD              mov.l   1Ch[r4], r5
  FFF6786B  A91C              mov.l   14h[r1], r4
  FFF6786D  7E15              neg     r5
  FFF6786F  4745              cmp     r4, r5
  FFF67871  2505              bleu.b  loc_FFF67876  ; XREF OUT: 0xFFF67876:loc_FFF67876
  FFF67873  6604              mov.l   #0, r4
  FFF67875  0B                bra.s   loc_FFF67878  ; XREF OUT: 0xFFF67878:loc_FFF67878
loc_FFF67876:
  ; XREF IN: 0xFFF67871(Code_Near_Jump)
  FFF67876  4354              sub     r5, r4
loc_FFF67878:
  ; XREF IN: 0xFFF67875(Code_Near_Jump)
  FFF67878  A11C              mov.l   r4, 14h[r1]
  FFF6787A  2E7B              bra.b   loc_FFF678F5  ; XREF OUT: 0xFFF678F5:loc_FFF678F5
loc_FFF6787C:
  ; XREF IN: 0xFFF67861(Code_Near_Jump)
  FFF6787C  FB42D81A0000      mov.l   #byte_1AD8, r4  ; XREF OUT: 0x00001AD8:byte_1AD8
  FFF67882  AB45              mov.l   30h[r4], r5
  FFF67884  A91C              mov.l   14h[r1], r4
  FFF67886  FD74950A          divu    #0Ah, r5
  FFF6788A  4B34              add     r3, r4
  FFF6788C  6845              shlr    #4, r5
  FFF6788E  A11C              mov.l   r4, 14h[r1]
  FFF67890  4754              cmp     r5, r4
  FFF67892  2563              bleu.b  loc_FFF678F5  ; XREF OUT: 0xFFF678F5:loc_FFF678F5
  FFF67894  EF54              mov.l   r5, r4
  FFF67896  A11D              mov.l   r5, 14h[r1]
  FFF67898  FB52B81A0000      mov.l   #byte_1AB8, r5  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF6789E  F55318            btst    #3, 18h[r5].b
  FFF678A1  2054              beq.b   loc_FFF678F5  ; XREF OUT: 0xFFF678F5:loc_FFF678F5
  FFF678A3  3C6104            mov.b   #4, 1[r6]
  FFF678A6  F15218            bset    #2, 18h[r5].b
  FFF678A9  906A              mov.w   r2, 2[r6]
  FFF678AB  2E4A              bra.b   loc_FFF678F5  ; XREF OUT: 0xFFF678F5:loc_FFF678F5
loc_FFF678AD:
  ; XREF IN: 0xFFF6783B(Code_Near_Jump)
  FFF678AD  5865              movu.b  [r6], r5
  FFF678AF  6105              cmp     #0, r5
  FFF678B1  2139              bne.b   loc_FFF678EA  ; XREF OUT: 0xFFF678EA:loc_FFF678EA
  FFF678B3  05ABC5FA          bsr.a   sub_FFF13E5E  ; XREF OUT: 0xFFF13E5E:sub_FFF13E5E
  FFF678B7  6101              cmp     #0, r1
  FFF678B9  2131              bne.b   loc_FFF678EA  ; XREF OUT: 0xFFF678EA:loc_FFF678EA
  FFF678BB  FB42181C0100      mov.l   #byte_11C18, r4  ; XREF OUT: 0x00011C18:byte_11C18
  FFF678C1  5845              movu.b  [r4], r5
  FFF678C3  6105              cmp     #0, r5
  FFF678C5  2125              bne.b   loc_FFF678EA  ; XREF OUT: 0xFFF678EA:loc_FFF678EA
  FFF678C7  0528CDFF          bsr.a   sub_FFF645EF  ; XREF OUT: 0xFFF645EF:sub_FFF645EF
  FFF678CB  6101              cmp     #0, r1
  FFF678CD  2A1D              bgt.b   loc_FFF678EA  ; XREF OUT: 0xFFF678EA:loc_FFF678EA
  FFF678CF  FB52B81A0000      mov.l   #byte_1AB8, r5  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF678D5  F55318            btst    #3, 18h[r5].b
  FFF678D8  15                beq.s   loc_FFF678DD  ; XREF OUT: 0xFFF678DD:loc_FFF678DD
  FFF678D9  3C6101            mov.b   #1, 1[r6]
  FFF678DC  0C                bra.s   loc_FFF678E0  ; XREF OUT: 0xFFF678E0:loc_FFF678E0
loc_FFF678DD:
  ; XREF IN: 0xFFF678D8(Code_Near_Jump)
  FFF678DD  3C6102            mov.b   #2, 1[r6]
loc_FFF678E0:
  ; XREF IN: 0xFFF678DC(Code_Near_Jump)
  FFF678E0  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF678E6  F056              bset    #6, [r5].b
  FFF678E8  F054              bset    #4, [r5].b
loc_FFF678EA:
  ; XREF IN: 0xFFF678B1(Code_Near_Jump), 0xFFF678B9(Code_Near_Jump), 0xFFF678C5(Code_Near_Jump), 0xFFF678CD(Code_Near_Jump)
  FFF678EA  0584C5FA          bsr.a   sub_FFF13E6E  ; XREF OUT: 0xFFF13E6E:sub_FFF13E6E
  FFF678EE  058AC5FA          bsr.a   sub_FFF13E78  ; XREF OUT: 0xFFF13E78:sub_FFF13E78
  FFF678F2  3F6601            rtsd    #4, r6-r6
loc_FFF678F5:
  ; XREF IN: 0xFFF6787A(Code_Near_Jump), 0xFFF67892(Code_Near_Jump), 0xFFF678A1(Code_Near_Jump), 0xFFF678AB(Code_Near_Jump)
  FFF678F5  A164              mov.l   r4, 10h[r6]
  FFF678F7  3E6700            mov.l   #0, 1Ch[r6]
  FFF678FA  0574C5FA          bsr.a   sub_FFF13E6E  ; XREF OUT: 0xFFF13E6E:sub_FFF13E6E
  FFF678FE  057AC5FA          bsr.a   sub_FFF13E78  ; XREF OUT: 0xFFF13E78:sub_FFF13E78
  FFF67902  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF67908  F056              bset    #6, [r5].b
  FFF6790A  FB42181C0100      mov.l   #byte_11C18, r4  ; XREF OUT: 0x00011C18:byte_11C18
  FFF67910  F84401            mov.b   #1, [r4]
  FFF67913  F054              bset    #4, [r5].b
  FFF67915  3F6601            rtsd    #4, r6-r6
