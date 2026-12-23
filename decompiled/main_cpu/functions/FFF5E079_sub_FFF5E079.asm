; ============================================================================
; Function: sub_FFF5E079
; Address:  0xFFF5E079 - 0xFFF5E085 (size=12 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF1CCCB (sub_FFF1CC36) [Code_Near_Call]
;   <- 0xFFF29226 (sub_FFF29139) [Code_Near_Call]
;   <- 0xFFF6A72D (sub_FFF6A2BA) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5DB6B (sub_FFF5DB6B) [Code_Near_Jump]
; ============================================================================

sub_FFF5E079:
  ; XREF IN: 0xFFF1CCCB(Code_Near_Call), 0xFFF29226(Code_Near_Call), 0xFFF6A72D(Code_Near_Call)
  FFF5E079  FB4221160100      mov.l   #byte_11621, r4  ; XREF OUT: 0x00011621:byte_11621
  FFF5E07F  F84416            mov.b   #16h, [r4]
  FFF5E082  38E9FA            bra.w   sub_FFF5DB6B  ; XREF OUT: 0xFFF5DB6B:sub_FFF5DB6B
