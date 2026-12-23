; ============================================================================
; Function: sub_FFF5DF3C
; Address:  0xFFF5DF3C - 0xFFF5DF48 (size=12 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF68D0E (sub_FFF68CE0) [Code_Near_Call]
;   <- 0xFFF69460 (sub_FFF69424) [Code_Near_Call]
;   <- 0xFFF6A383 (sub_FFF6A2BA) [Code_Near_Call]
;   <- 0xFFF6A524 (sub_FFF6A2BA) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5DB6B (sub_FFF5DB6B) [Code_Near_Jump]
; ============================================================================

sub_FFF5DF3C:
  ; XREF IN: 0xFFF68D0E(Code_Near_Call), 0xFFF69460(Code_Near_Call), 0xFFF6A383(Code_Near_Call), 0xFFF6A524(Code_Near_Call)
  FFF5DF3C  FB4221160100      mov.l   #byte_11621, r4  ; XREF OUT: 0x00011621:byte_11621
  FFF5DF42  F8441C            mov.b   #1Ch, [r4]
  FFF5DF45  3826FC            bra.w   sub_FFF5DB6B  ; XREF OUT: 0xFFF5DB6B:sub_FFF5DB6B
