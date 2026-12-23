; ============================================================================
; Function: sub_FFF7A57D
; Address:  0xFFF7A57D - 0xFFF7A588 (size=11 bytes, chunks=1)
; Callers (13):
;   <- 0xFFF738A8 (sub_FFF737F4) [Code_Near_Call]
;   <- 0xFFF79156 (sub_FFF790A0) [Code_Near_Call]
;   <- 0xFFF79406 (sub_FFF79322) [Code_Near_Call]
;   <- 0xFFF7941F (sub_FFF79322) [Code_Near_Call]
;   <- 0xFFF795F5 (sub_FFF794EF) [Code_Near_Call]
;   <- 0xFFF79786 (sub_FFF7973E) [Code_Near_Call]
;   <- 0xFFF79794 (sub_FFF7973E) [Code_Near_Call]
;   <- 0xFFF797A7 (sub_FFF7973E) [Code_Near_Call]
;   <- 0xFFF7998D (sub_FFF798F3) [Code_Near_Call]
;   <- 0xFFF799A0 (sub_FFF798F3) [Code_Near_Call]
;   <- 0xFFF79A44 (sub_FFF799CF) [Code_Near_Call]
;   <- 0xFFF79E97 (sub_FFF79E51) [Code_Near_Call]
;   <- 0xFFF79FA7 (sub_FFF79F3B) [Code_Near_Call]
; ============================================================================

sub_FFF7A57D:
  ; XREF IN: 0xFFF738A8(Code_Near_Call), 0xFFF79156(Code_Near_Call), 0xFFF79406(Code_Near_Call), 0xFFF7941F(Code_Near_Call), 0xFFF795F5(Code_Near_Call), 0xFFF79786(Code_Near_Call), 0xFFF79794(Code_Near_Call), 0xFFF797A7(Code_Near_Call), ... (+5)
  FFF7A57D  7EA6              push.l  r6
  FFF7A57F  EF36              mov.l   r3, r6
  FFF7A581  7F8F              smovf
  FFF7A583  EF61              mov.l   r6, r1
  FFF7A585  3F6601            rtsd    #4, r6-r6
