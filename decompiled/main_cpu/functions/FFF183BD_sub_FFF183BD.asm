; ============================================================================
; Function: sub_FFF183BD
; Address:  0xFFF183BD - 0xFFF183D3 (size=22 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF1BCA8 (sub_FFF1B9B1) [Code_Near_Call]
;   <- 0xFFF3CA6F (sub_FFF3CA6F) [Code_Near_Call]
;   <- 0xFFF4355E (sub_FFF4356F) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF183E9 (sub_FFF183E9) [Code_Near_Call]
; ============================================================================

sub_FFF183BD:
  ; XREF IN: 0xFFF1BCA8(Code_Near_Call), 0xFFF3CA6F(Code_Near_Call), 0xFFF4355E(Code_Near_Call)
  FFF183BD  FB52B3C20000      mov.l   #byte_C2B3, r5  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF183C3  B0DA              movu.b  3[r5], r2
  FFF183C5  B0D1              movu.b  2[r5], r1
  FFF183C7  392200            bsr.w   sub_FFF183E9  ; XREF OUT: 0xFFF183E9:sub_FFF183E9
  FFF183CA  FB52C0890000      mov.l   #byte_89C0, r5  ; XREF OUT: 0x000089C0:byte_89C0
  FFF183D0  C351              mov.b   r1, [r5]
  FFF183D2  02                rts
