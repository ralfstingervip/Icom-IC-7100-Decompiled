; ============================================================================
; Function: sub_FFF3E4DD
; Address:  0xFFF3E4DD - 0xFFF3E53F (size=98 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF23972 (sub_FFF23913) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF3F6B0 (sub_FFF3F6B0) [Code_Near_Call]
;   -> 0xFFF3E6A9 (sub_FFF3E6A9) [Code_Near_Call]
;   -> 0xFFF3E55A (sub_FFF3E55A) [Code_Near_Call]
; ============================================================================

sub_FFF3E4DD:
  ; XREF IN: 0xFFF23972(Code_Near_Call)
  FFF3E4DD  6E67              pushm   r6-r7
  FFF3E4DF  FB721C0A0000      mov.l   #byte_A1C, r7  ; XREF OUT: 0x00000A1C:byte_A1C
  FFF3E4E5  6616              mov.l   #1, r6
  FFF3E4E7  F57712            btst    #7, 12h[r7].b
  FFF3E4EA  2150              bne.b   loc_FFF3E53A  ; XREF OUT: 0xFFF3E53A:loc_FFF3E53A
  FFF3E4EC  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3E4F2  F457              btst    #7, [r5].b
  FFF3E4F4  2146              bne.b   loc_FFF3E53A  ; XREF OUT: 0xFFF3E53A:loc_FFF3E53A
  FFF3E4F6  FB42AFD50000      mov.l   #byte_D5AF, r4  ; XREF OUT: 0x0000D5AF:byte_D5AF
  FFF3E4FC  5845              movu.b  [r4], r5
  FFF3E4FE  6105              cmp     #0, r5
  FFF3E500  213A              bne.b   loc_FFF3E53A  ; XREF OUT: 0xFFF3E53A:loc_FFF3E53A
  FFF3E502  EF71              mov.l   r7, r1
  FFF3E504  754318            mov.l   #18h, r3
  FFF3E507  6602              mov.l   #0, r2
  FFF3E509  7F88              sstr.b
  FFF3E50B  05A51100          bsr.a   sub_FFF3F6B0  ; XREF OUT: 0xFFF3F6B0:sub_FFF3F6B0
  FFF3E50F  FB521C0A0000      mov.l   #byte_A1C, r5  ; XREF OUT: 0x00000A1C:byte_A1C
  FFF3E515  E351              mov.l   r1, [r5]
  FFF3E517  FB52F8090000      mov.l   #byte_9F8, r5  ; XREF OUT: 0x000009F8:byte_9F8
  FFF3E51D  F17712            bset    #7, 12h[r7].b
  FFF3E520  F15618            bset    #6, 18h[r5].b
  FFF3E523  398601            bsr.w   sub_FFF3E6A9  ; XREF OUT: 0xFFF3E6A9:sub_FFF3E6A9
  FFF3E526  FB5243DA0000      mov.l   #byte_DA43, r5  ; XREF OUT: 0x0000DA43:byte_DA43
  FFF3E52C  6611              mov.l   #1, r1
  FFF3E52E  3CD000            mov.b   #0, 10h[r5]
  FFF3E531  392900            bsr.w   sub_FFF3E55A  ; XREF OUT: 0xFFF3E55A:sub_FFF3E55A
  FFF3E534  F57712            btst    #7, 12h[r7].b
  FFF3E537  13                beq.s   loc_FFF3E53A  ; XREF OUT: 0xFFF3E53A:loc_FFF3E53A
  FFF3E538  6606              mov.l   #0, r6
loc_FFF3E53A:
  ; XREF IN: 0xFFF3E4EA(Code_Near_Jump), 0xFFF3E4F4(Code_Near_Jump), 0xFFF3E500(Code_Near_Jump), 0xFFF3E537(Code_Near_Jump)
  FFF3E53A  EF61              mov.l   r6, r1
  FFF3E53C  3F6702            rtsd    #8, r6-r7
