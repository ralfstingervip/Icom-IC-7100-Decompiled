; ============================================================================
; Function: sub_FFF1236F
; Address:  0xFFF1236F - 0xFFF1237D (size=14 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF119D1 (sub_FFF110E6) [Code_Near_Call]
;   <- 0xFFF11DE1 (sub_FFF11D3E) [Code_Near_Call]
;   <- 0xFFF123E5 (sub_FFF123AE) [Code_Near_Call]
; ============================================================================

sub_FFF1236F:
  ; XREF IN: 0xFFF119D1(Code_Near_Call), 0xFFF11DE1(Code_Near_Call), 0xFFF123E5(Code_Near_Call)
  FFF1236F  FB52748D0000      mov.l   #byte_8D74, r5  ; XREF OUT: 0x00008D74:byte_8D74
  FFF12375  F456              btst    #6, [r5].b
  FFF12377  FCDB52            scgeu.l r5
  FFF1237A  EF51              mov.l   r5, r1
  FFF1237C  02                rts
