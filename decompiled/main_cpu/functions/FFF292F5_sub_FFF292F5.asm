; ============================================================================
; Function: sub_FFF292F5
; Address:  0xFFF292F5 - 0xFFF29306 (size=17 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF29282 (sub_FFF2927C) [Code_Near_Call]
;   <- 0xFFF3DDB9 (sub_FFF3DD13) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF175AE (sub_FFF175AE) [Code_Near_Jump]
; ============================================================================

sub_FFF292F5:
  ; XREF IN: 0xFFF29282(Code_Near_Call), 0xFFF3DDB9(Code_Near_Call)
  FFF292F5  6605              mov.l   #0, r5
  FFF292F7  EF12              mov.l   r1, r2
  FFF292F9  7351E1FB01        add     #1FBE1h, r5, r1
  FFF292FE  4351              sub     r5, r1
  FFF29300  6643              mov.l   #4, r3
  FFF29302  04ACE2FE          bra.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
