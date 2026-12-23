; ============================================================================
; Function: sub_FFF183D3
; Address:  0xFFF183D3 - 0xFFF183E9 (size=22 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF1BCAC (sub_FFF1B9B1) [Code_Near_Call]
;   <- 0xFFF3CC89 (sub_FFF3CC89) [Code_Near_Call]
;   <- 0xFFF43562 (sub_FFF4356F) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF183E9 (sub_FFF183E9) [Code_Near_Call]
; ============================================================================

sub_FFF183D3:
  ; XREF IN: 0xFFF1BCAC(Code_Near_Call), 0xFFF3CC89(Code_Near_Call), 0xFFF43562(Code_Near_Call)
  FFF183D3  FB52FCC30000      mov.l   #byte_C3FC, r5  ; XREF OUT: 0x0000C3FC:byte_C3FC
  FFF183D9  B05A              movu.b  1[r5], r2
  FFF183DB  5851              movu.b  [r5], r1
  FFF183DD  390C00            bsr.w   sub_FFF183E9  ; XREF OUT: 0xFFF183E9:sub_FFF183E9
  FFF183E0  FB52C1890000      mov.l   #byte_89C1, r5  ; XREF OUT: 0x000089C1:byte_89C1
  FFF183E6  C351              mov.b   r1, [r5]
  FFF183E8  02                rts
