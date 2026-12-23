; ============================================================================
; Function: sub_FFF5E1CD
; Address:  0xFFF5E1CD - 0xFFF5E1E1 (size=20 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF0DEBA (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0E172 (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0E1E0 (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0E259 (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0E382 (sub_FFF0C94B) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5DB6B (sub_FFF5DB6B) [Code_Near_Jump]
; ============================================================================

sub_FFF5E1CD:
  ; XREF IN: 0xFFF0DEBA(Code_Near_Call), 0xFFF0E172(Code_Near_Call), 0xFFF0E1E0(Code_Near_Call), 0xFFF0E259(Code_Near_Call), 0xFFF0E382(Code_Near_Call)
  FFF5E1CD  FB4221160100      mov.l   #byte_11621, r4  ; XREF OUT: 0x00011621:byte_11621
  FFF5E1D3  FB52AC140000      mov.l   #byte_14AC, r5  ; XREF OUT: 0x000014AC:byte_14AC
  FFF5E1D9  F84426            mov.b   #26h, [r4] ; '&'
  FFF5E1DC  E351              mov.l   r1, [r5]
  FFF5E1DE  388DF9            bra.w   sub_FFF5DB6B  ; XREF OUT: 0xFFF5DB6B:sub_FFF5DB6B
