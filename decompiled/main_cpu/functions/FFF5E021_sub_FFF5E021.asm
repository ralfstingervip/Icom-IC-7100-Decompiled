; ============================================================================
; Function: sub_FFF5E021
; Address:  0xFFF5E021 - 0xFFF5E035 (size=20 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF65737 (sub_FFF654BE) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5DB6B (sub_FFF5DB6B) [Code_Near_Jump]
; ============================================================================

sub_FFF5E021:
  ; XREF IN: 0xFFF65737(Code_Near_Call)
  FFF5E021  FB52AC140000      mov.l   #byte_14AC, r5  ; XREF OUT: 0x000014AC:byte_14AC
  FFF5E027  FB4221160100      mov.l   #byte_11621, r4  ; XREF OUT: 0x00011621:byte_11621
  FFF5E02D  E351              mov.l   r1, [r5]
  FFF5E02F  F8442D            mov.b   #2Dh, [r4] ; '-'
  FFF5E032  3839FB            bra.w   sub_FFF5DB6B  ; XREF OUT: 0xFFF5DB6B:sub_FFF5DB6B
