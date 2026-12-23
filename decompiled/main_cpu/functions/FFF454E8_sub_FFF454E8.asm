; ============================================================================
; Function: sub_FFF454E8
; Address:  0xFFF454E8 - 0xFFF454F7 (size=15 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF43F42 (sub_FFF43F71) [Code_Near_Call]
;   <- 0xFFF440BC (sub_FFF43FC3) [Code_Near_Call]
;   <- 0xFFF44135 (sub_FFF43FC3) [Code_Near_Call]
;   <- 0xFFF441AD (sub_FFF44187) [Code_Near_Call]
;   <- 0xFFF441CC (sub_FFF44187) [Code_Near_Call]
;   <- 0xFFF4605B (sub_FFF4604C) [Code_Near_Call]
; ============================================================================

sub_FFF454E8:
  ; XREF IN: 0xFFF43F42(Code_Near_Call), 0xFFF440BC(Code_Near_Call), 0xFFF44135(Code_Near_Call), 0xFFF441AD(Code_Near_Call), 0xFFF441CC(Code_Near_Call), 0xFFF4605B(Code_Near_Call)
  FFF454E8  FB52E2DB0000      mov.l   #byte_DBE2, r5  ; XREF OUT: 0x0000DBE2:byte_DBE2
  FFF454EE  F55429            btst    #4, 29h[r5].b
  FFF454F1  FCDB52            scgeu.l r5
  FFF454F4  EF51              mov.l   r5, r1
  FFF454F6  02                rts
