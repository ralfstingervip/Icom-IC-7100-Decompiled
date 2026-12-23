; ============================================================================
; Function: sub_FFF5AE91
; Address:  0xFFF5AE91 - 0xFFF5AEB1 (size=32 bytes, chunks=1)
; Callers (12):
;   <- 0xFFF3C7BB (sub_FFF3C790) [Code_Near_Call]
;   <- 0xFFF3C8A2 (sub_FFF3C890) [Code_Near_Call]
;   <- 0xFFF4D25D (sub_FFF4D23C) [Code_Near_Call]
;   <- 0xFFF4D6B8 (sub_FFF4D69D) [Code_Near_Call]
;   <- 0xFFF4D7F2 (sub_FFF4D7DF) [Code_Near_Call]
;   <- 0xFFF4D97C (sub_FFF4D907) [Code_Near_Call]
;   <- 0xFFF4D996 (sub_FFF4D907) [Code_Near_Call]
;   <- 0xFFF4D9E2 (sub_FFF4D9CC) [Code_Near_Call]
;   <- 0xFFF57108 (sub_FFF570FC) [Code_Near_Call]
;   <- 0xFFF57738 (sub_FFF5772B) [Code_Near_Call]
;   <- 0xFFF57783 (sub_FFF4D2AB) [Code_Near_Call]
;   <- 0xFFF588A3 (sub_FFF58894) [Code_Near_Call]
; ============================================================================

sub_FFF5AE91:
  ; XREF IN: 0xFFF3C7BB(Code_Near_Call), 0xFFF3C8A2(Code_Near_Call), 0xFFF4D25D(Code_Near_Call), 0xFFF4D6B8(Code_Near_Call), 0xFFF4D7F2(Code_Near_Call), 0xFFF4D97C(Code_Near_Call), 0xFFF4D996(Code_Near_Call), 0xFFF4D9E2(Code_Near_Call), ... (+4)
  FFF5AE91  FB42ECEB0000      mov.l   #byte_EBEC, r4  ; XREF OUT: 0x0000EBEC:byte_EBEC
  FFF5AE97  5B11              movu.b  r1, r1
  FFF5AE99  5845              movu.b  [r4], r5
  FFF5AE9B  6101              cmp     #0, r1
  FFF5AE9D  2011              beq.b   loc_FFF5AEAE  ; XREF OUT: 0xFFF5AEAE:loc_FFF5AEAE
  FFF5AE9F  FB32ECEB0000      mov.l   #byte_EBEC, r3  ; XREF OUT: 0x0000EBEC:byte_EBEC
  FFF5AEA5  5A34F605          movu.b  5F6h[r3], r4
  FFF5AEA9  6104              cmp     #0, r4
  FFF5AEAB  1B                bne.s   loc_FFF5AEAE  ; XREF OUT: 0xFFF5AEAE:loc_FFF5AEAE
  FFF5AEAC  6605              mov.l   #0, r5
loc_FFF5AEAE:
  ; XREF IN: 0xFFF5AE9D(Code_Near_Jump), 0xFFF5AEAB(Code_Near_Jump)
  FFF5AEAE  EF51              mov.l   r5, r1
  FFF5AEB0  02                rts
