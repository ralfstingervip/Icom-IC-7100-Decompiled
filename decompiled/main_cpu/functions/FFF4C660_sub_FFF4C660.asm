; ============================================================================
; Function: sub_FFF4C660
; Address:  0xFFF4C660 - 0xFFF4C675 (size=21 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF3C075 (sub_FFF3BF6F) [Code_Near_Call]
;   <- 0xFFF4CD70 (sub_FFF4CD1B) [Code_Near_Call]
;   <- 0xFFF4CE22 (sub_FFF4CDCD) [Code_Near_Call]
; ============================================================================

sub_FFF4C660:
  ; XREF IN: 0xFFF3C075(Code_Near_Call), 0xFFF4CD70(Code_Near_Call), 0xFFF4CE22(Code_Near_Call)
  FFF4C660  FB42B83A0000      mov.l   #byte_3AB8, r4  ; XREF OUT: 0x00003AB8:byte_3AB8
  FFF4C666  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF4C66C  F9447000          mov.b   #0, 70h[r4]
  FFF4C670  F054              bset    #4, [r5].b
  FFF4C672  6641              mov.l   #4, r1
  FFF4C674  02                rts
