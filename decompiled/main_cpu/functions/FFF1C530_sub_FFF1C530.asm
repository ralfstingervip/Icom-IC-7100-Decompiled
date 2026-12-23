; ============================================================================
; Function: sub_FFF1C530
; Address:  0xFFF1C530 - 0xFFF1C550 (size=32 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF1BA33 (sub_FFF1B9B1) [Code_Near_Call]
;   <- 0xFFF1BA58 (sub_FFF1B9B1) [Code_Near_Call]
;   <- 0xFFF1C586 (sub_FFF1C550) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF3F787 (sub_FFF3F787) [Code_Near_Call]
; ============================================================================

sub_FFF1C530:
  ; XREF IN: 0xFFF1BA33(Code_Near_Call), 0xFFF1BA58(Code_Near_Call), 0xFFF1C586(Code_Near_Jump)
  FFF1C530  5B11              movu.b  r1, r1
  FFF1C532  6101              cmp     #0, r1
  FFF1C534  210C              bne.b   loc_FFF1C540  ; XREF OUT: 0xFFF1C540:loc_FFF1C540
  FFF1C536  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1C53C  F15B01            bclr    #3, 1[r5].b
  FFF1C53F  02                rts
loc_FFF1C540:
  ; XREF IN: 0xFFF1C534(Code_Near_Jump)
  FFF1C540  6611              mov.l   #1, r1
  FFF1C542  05453202          bsr.a   sub_FFF3F787  ; XREF OUT: 0xFFF3F787:sub_FFF3F787
  FFF1C546  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1C54C  F15301            bset    #3, 1[r5].b
  FFF1C54F  02                rts
