; ============================================================================
; Function: sub_FFF26DE1
; Address:  0xFFF26DE1 - 0xFFF26E48 (size=103 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF26E48 (sub_FFF26E48) [Code_Near_Jump]
;   <- 0xFFF26E4A (sub_FFF26E4A) [Code_Near_Jump]
;   <- 0xFFF26E4C (sub_FFF26E4C) [Code_Near_Jump]
;   <- 0xFFF26E4E (sub_FFF26E4E) [Code_Near_Jump]
;   <- 0xFFF26E50 (sub_FFF26E50) [Code_Near_Jump]
; ============================================================================

sub_FFF26DE1:
  ; XREF IN: 0xFFF26E48(Code_Near_Jump), 0xFFF26E4A(Code_Near_Jump), 0xFFF26E4C(Code_Near_Jump), 0xFFF26E4E(Code_Near_Jump), 0xFFF26E50(Code_Near_Jump)
  FFF26DE1  7EA6              push.l  r6
  FFF26DE3  FB5228D90000      mov.l   #byte_D928, r5  ; XREF OUT: 0x0000D928:byte_D928
  FFF26DE9  5854              movu.b  [r5], r4
  FFF26DEB  FB628072F8FF      mov.l   #unk_FFF87280, r6  ; XREF OUT: 0xFFF87280:unk_FFF87280
  FFF26DF1  6C54              shll    #5, r4
  FFF26DF3  FB12A2B20000      mov.l   #byte_B2A2, r1  ; XREF OUT: 0x0000B2A2:byte_B2A2
  FFF26DF9  754314            mov.l   #14h, r3
  FFF26DFC  754220            mov.l   #20h, r2 ; ' '
  FFF26DFF  4B46              add     r4, r6
  FFF26E01  7F88              sstr.b
  FFF26E03  754214            mov.l   #14h, r2
  FFF26E06  A9E1              mov.l   18h[r6], r1
  FFF26E08  FBF2A2B20000      mov.l   #byte_B2A2, r15  ; XREF OUT: 0x0000B2A2:byte_B2A2
  FFF26E0E  6603              mov.l   #0, r3
loc_FFF26E10:
  ; XREF IN: 0xFFF26E1F(Code_Near_Jump)
  FFF26E10  FF2513            add     r1, r3, r5
  FFF26E13  5854              movu.b  [r5], r4
  FFF26E15  6104              cmp     #0, r4
  FFF26E17  12                beq.s   loc_FFF26E21  ; XREF OUT: 0xFFF26E21:loc_FFF26E21
  FFF26E18  FD20F4            mov.b   r4, [r15+]
  FFF26E1B  6213              add     #1, r3
  FFF26E1D  6012              sub     #1, r2
  FFF26E1F  21F1              bne.b   loc_FFF26E10  ; XREF OUT: 0xFFF26E10:loc_FFF26E10
loc_FFF26E21:
  ; XREF IN: 0xFFF26E17(Code_Near_Jump)
  FFF26E21  B765              movu.b  1Ch[r6], r5
  FFF26E23  FB429C46F8FF      mov.l   #byte_FFF8469C, r4; BE32 fn -> 0xFFF26C27  ; XREF OUT: 0xFFF8469C:byte_FFF8469C
  FFF26E29  6C35              shll    #3, r5
  FFF26E2B  4B54              add     r5, r4
  FFF26E2D  EC43              mov.l   [r4], r3
  FFF26E2F  FB52B36DF2FF      mov.l   #sub_FFF26DB3, r5  ; XREF OUT: 0xFFF26DB3:sub_FFF26DB3
  FFF26E35  4753              cmp     r5, r3
  FFF26E37  1A                bne.s   loc_FFF26E41  ; XREF OUT: 0xFFF26E41:loc_FFF26E41
  FFF26E38  A84A              mov.l   4[r4], r2
  FFF26E3A  EF61              mov.l   r6, r1
  FFF26E3C  7F13              jsr     r3
  FFF26E3E  3F6601            rtsd    #4, r6-r6
loc_FFF26E41:
  ; XREF IN: 0xFFF26E37(Code_Near_Jump)
  FFF26E41  EF61              mov.l   r6, r1
  FFF26E43  7F13              jsr     r3
  FFF26E45  3F6601            rtsd    #4, r6-r6
