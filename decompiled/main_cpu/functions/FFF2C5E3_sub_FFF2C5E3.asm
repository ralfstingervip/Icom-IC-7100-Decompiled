; ============================================================================
; Function: sub_FFF2C5E3
; Address:  0xFFF2C5E3 - 0xFFF2C63C (size=89 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2C648 (sub_FFF2C63C) [Code_Near_Jump]
;   <- 0xFFF2C656 (sub_FFF2C64A) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF3CA7C (sub_FFF3CA7C) [Code_Near_Call]
;   -> 0xFFF2C54B (sub_FFF2C54B) [Code_Near_Call]
; ============================================================================

sub_FFF2C5E3:
  ; XREF IN: 0xFFF2C648(Code_Near_Jump), 0xFFF2C656(Code_Near_Call)
  FFF2C5E3  FB42C0C10000      mov.l   #byte_C1C0, r4  ; XREF OUT: 0x0000C1C0:byte_C1C0
  FFF2C5E9  ED453A            mov.l   0E8h[r4], r5
  FFF2C5EC  EF1F              mov.l   r1, r15
  FFF2C5EE  6601              mov.l   #0, r1
  FFF2C5F0  FB32A0C20000      mov.l   #byte_C2A0, r3  ; XREF OUT: 0x0000C2A0:byte_C2A0
  FFF2C5F6  6105              cmp     #0, r5
  FFF2C5F8  2143              bne.b   loc_FFF2C63B  ; XREF OUT: 0xFFF2C63B:loc_FFF2C63B
  FFF2C5FA  5B22              movu.b  r2, r2
  FFF2C5FC  6102              cmp     #0, r2
  FFF2C5FE  203B              beq.b   loc_FFF2C639  ; XREF OUT: 0xFFF2C639:loc_FFF2C639
  FFF2C600  75421D            mov.l   #1Dh, r2
  FFF2C603  43F2              sub     r15, r2
  FFF2C605  5B25              movu.b  r2, r5
  FFF2C607  6604              mov.l   #0, r4
  FFF2C609  2E0D              bra.b   loc_FFF2C616  ; XREF OUT: 0xFFF2C616:loc_FFF2C616
loc_FFF2C60B:
  ; XREF IN: 0xFFF2C618(Code_Near_Jump)
  FFF2C60B  E43302            mov.l   [r3], 8[r3]
  FFF2C60E  E5330103          mov.l   4[r3], 0Ch[r3]
  FFF2C612  6083              sub     #8, r3
  FFF2C614  6214              add     #1, r4
loc_FFF2C616:
  ; XREF IN: 0xFFF2C609(Code_Near_Jump)
  FFF2C616  4754              cmp     r5, r4
  FFF2C618  29F3              blt.b   loc_FFF2C60B  ; XREF OUT: 0xFFF2C60B:loc_FFF2C60B
  FFF2C61A  3E3200            mov.l   #0, 8[r3]
  FFF2C61D  3E3300            mov.l   #0, 0Ch[r3]
  FFF2C620  055C0401          bsr.a   sub_FFF3CA7C  ; XREF OUT: 0xFFF3CA7C:sub_FFF3CA7C
  FFF2C624  FB4222340000      mov.l   #byte_3422, r4  ; XREF OUT: 0x00003422:byte_3422
  FFF2C62A  5C45              movu.w  [r4], r5
  FFF2C62C  5B51              movu.b  r5, r1
  FFF2C62E  391DFF            bsr.w   sub_FFF2C54B  ; XREF OUT: 0xFFF2C54B:sub_FFF2C54B
  FFF2C631  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF2C637  F054              bset    #4, [r5].b
loc_FFF2C639:
  ; XREF IN: 0xFFF2C5FE(Code_Near_Jump)
  FFF2C639  6611              mov.l   #1, r1
loc_FFF2C63B:
  ; XREF IN: 0xFFF2C5F8(Code_Near_Jump)
  FFF2C63B  02                rts
