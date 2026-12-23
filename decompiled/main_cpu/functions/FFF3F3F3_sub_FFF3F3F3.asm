; ============================================================================
; Function: sub_FFF3F3F3
; Address:  0xFFF3F3F3 - 0xFFF3F409 (size=22 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF0AD81 (sub_FFF0AD6C) [Code_Near_Call]
;   <- 0xFFF0B309 (sub_FFF0B2CD) [Code_Near_Call]
;   <- 0xFFF32C38 (sub_FFF329EA) [Code_Near_Call]
;   <- 0xFFF3F426 (sub_FFF3F41C) [Code_Near_Call]
;   <- 0xFFF3F477 (sub_FFF3F446) [Code_Near_Call]
; ============================================================================

sub_FFF3F3F3:
  ; XREF IN: 0xFFF0AD81(Code_Near_Call), 0xFFF0B309(Code_Near_Call), 0xFFF32C38(Code_Near_Call), 0xFFF3F426(Code_Near_Call), 0xFFF3F477(Code_Near_Call)
  FFF3F3F3  FB42ADD50000      mov.l   #byte_D5AD, r4  ; XREF OUT: 0x0000D5AD:byte_D5AD
  FFF3F3F9  5844              movu.b  [r4], r4
  FFF3F3FB  FB52C9D30000      mov.l   #byte_D3C9, r5  ; XREF OUT: 0x0000D3C9:byte_D3C9
  FFF3F401  751424            mul     #24h, r4 ; '$'
  FFF3F404  4B45              add     r4, r5
  FFF3F406  EC51              mov.l   [r5], r1
  FFF3F408  02                rts
