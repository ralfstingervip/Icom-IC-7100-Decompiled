; ============================================================================
; Function: sub_FFF5721B
; Address:  0xFFF5721B - 0xFFF5722F (size=20 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF4D1E1 (sub_FFF4D1E1) [Code_Near_Jump]
;   <- 0xFFF4D8AA (sub_FFF4D838) [Code_Near_Call]
;   <- 0xFFF4DB91 (sub_FFF4DB72) [Code_Near_Call]
;   <- 0xFFF5734C (sub_FFF572B9) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF58FDE (sub_FFF58FDE) [Code_Near_Jump]
; ============================================================================

sub_FFF5721B:
  ; XREF IN: 0xFFF4D1E1(Code_Near_Jump), 0xFFF4D8AA(Code_Near_Call), 0xFFF4DB91(Code_Near_Call), 0xFFF5734C(Code_Near_Call)
  FFF5721B  FB52B40F0000      mov.l   #byte_FB4, r5  ; XREF OUT: 0x00000FB4:byte_FB4
  FFF57221  A8DC              mov.l   0Ch[r5], r4
  FFF57223  714505            add     #5, r4, r5
  FFF57226  5C52              movu.w  [r5], r2
  FFF57228  714107            add     #7, r4, r1
  FFF5722B  04B31D00          bra.a   sub_FFF58FDE  ; XREF OUT: 0xFFF58FDE:sub_FFF58FDE
