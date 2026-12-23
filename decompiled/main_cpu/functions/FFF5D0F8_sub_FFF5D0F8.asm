; ============================================================================
; Function: sub_FFF5D0F8
; Address:  0xFFF5D0F8 - 0xFFF5D118 (size=32 bytes, chunks=1)
; Callers (9):
;   <- 0xFFF5E595 (sub_FFF5E522) [Code_Near_Call]
;   <- 0xFFF5E5D0 (sub_FFF5E522) [Code_Near_Call]
;   <- 0xFFF5E5FF (sub_FFF5E522) [Code_Near_Call]
;   <- 0xFFF5E649 (sub_FFF5E522) [Code_Near_Call]
;   <- 0xFFF5E679 (sub_FFF5E522) [Code_Near_Call]
;   <- 0xFFF5E6A9 (sub_FFF5E522) [Code_Near_Call]
;   <- 0xFFF5E6E3 (sub_FFF5E522) [Code_Near_Call]
;   <- 0xFFF5E71A (sub_FFF5E522) [Code_Near_Call]
;   <- 0xFFF5E74A (sub_FFF5E522) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF613DD (sub_FFF613DD) [Code_Near_Call]
;   -> 0xFFF5CF5E (sub_FFF5CF5E) [Code_Near_Call]
;   -> 0xFFF61405 (sub_FFF61405) [Code_Near_Call]
; ============================================================================

sub_FFF5D0F8:
  ; XREF IN: 0xFFF5E595(Code_Near_Call), 0xFFF5E5D0(Code_Near_Call), 0xFFF5E5FF(Code_Near_Call), 0xFFF5E649(Code_Near_Call), 0xFFF5E679(Code_Near_Call), 0xFFF5E6A9(Code_Near_Call), 0xFFF5E6E3(Code_Near_Call), 0xFFF5E71A(Code_Near_Call), ... (+1)
  FFF5D0F8  6040              sub     #4, sp
  FFF5D0FA  EF23              mov.l   r2, r3
  FFF5D0FC  EF02              mov.l   sp, r2
  FFF5D0FE  39DF42            bsr.w   sub_FFF613DD  ; XREF OUT: 0xFFF613DD:sub_FFF613DD
  FFF5D101  754244            mov.l   #44h, r2 ; 'D'
  FFF5D104  395AFE            bsr.w   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
  FFF5D107  6101              cmp     #0, r1
  FFF5D109  210D              bne.b   loc_FFF5D116  ; XREF OUT: 0xFFF5D116:loc_FFF5D116
  FFF5D10B  EC01              mov.l   4+var_4[sp], r1
  FFF5D10D  39F842            bsr.w   sub_FFF61405  ; XREF OUT: 0xFFF61405:sub_FFF61405
  FFF5D110  754244            mov.l   #44h, r2 ; 'D'
  FFF5D113  394BFE            bsr.w   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
loc_FFF5D116:
  ; XREF IN: 0xFFF5D109(Code_Near_Jump)
  FFF5D116  6701              rtsd    #1
