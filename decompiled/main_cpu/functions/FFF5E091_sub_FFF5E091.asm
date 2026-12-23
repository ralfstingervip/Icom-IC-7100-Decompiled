; ============================================================================
; Function: sub_FFF5E091
; Address:  0xFFF5E091 - 0xFFF5E0A5 (size=20 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF69F96 (sub_FFF69EFF) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5DB6B (sub_FFF5DB6B) [Code_Near_Jump]
; ============================================================================

sub_FFF5E091:
  ; XREF IN: 0xFFF69F96(Code_Near_Call)
  FFF5E091  FB4221160100      mov.l   #byte_11621, r4  ; XREF OUT: 0x00011621:byte_11621
  FFF5E097  FB5290140000      mov.l   #byte_1490, r5  ; XREF OUT: 0x00001490:byte_1490
  FFF5E09D  F8441D            mov.b   #1Dh, [r4]
  FFF5E0A0  E351              mov.l   r1, [r5]
  FFF5E0A2  38C9FA            bra.w   sub_FFF5DB6B  ; XREF OUT: 0xFFF5DB6B:sub_FFF5DB6B
