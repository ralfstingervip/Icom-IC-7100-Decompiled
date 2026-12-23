; ============================================================================
; Function: sub_FFF5E085
; Address:  0xFFF5E085 - 0xFFF5E091 (size=12 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF690AD (sub_FFF69080) [Code_Near_Call]
;   <- 0xFFF69F2A (sub_FFF69EFF) [Code_Near_Call]
;   <- 0xFFF6BB0D (sub_FFF6BAF9) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5DB6B (sub_FFF5DB6B) [Code_Near_Jump]
; ============================================================================

sub_FFF5E085:
  ; XREF IN: 0xFFF690AD(Code_Near_Call), 0xFFF69F2A(Code_Near_Call), 0xFFF6BB0D(Code_Near_Call)
  FFF5E085  FB4221160100      mov.l   #byte_11621, r4  ; XREF OUT: 0x00011621:byte_11621
  FFF5E08B  F84412            mov.b   #12h, [r4]
  FFF5E08E  38DDFA            bra.w   sub_FFF5DB6B  ; XREF OUT: 0xFFF5DB6B:sub_FFF5DB6B
