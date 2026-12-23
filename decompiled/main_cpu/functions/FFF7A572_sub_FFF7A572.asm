; ============================================================================
; Function: sub_FFF7A572
; Address:  0xFFF7A572 - 0xFFF7A57D (size=11 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF73A3E (sub_FFF738C0) [Code_Near_Call]
;   <- 0xFFF791B6 (sub_FFF79182) [Code_Near_Call]
;   <- 0xFFF793A9 (sub_FFF79322) [Code_Near_Call]
;   <- 0xFFF7975F (sub_FFF7973E) [Code_Near_Call]
;   <- 0xFFF79F82 (sub_FFF79F3B) [Code_Near_Call]
; ============================================================================

sub_FFF7A572:
  ; XREF IN: 0xFFF73A3E(Code_Near_Call), 0xFFF791B6(Code_Near_Call), 0xFFF793A9(Code_Near_Call), 0xFFF7975F(Code_Near_Call), 0xFFF79F82(Code_Near_Call)
  FFF7A572  7EA6              push.l  r6
  FFF7A574  EF36              mov.l   r3, r6
  FFF7A576  7F8F              smovf
  FFF7A578  EF61              mov.l   r6, r1
  FFF7A57A  3F6601            rtsd    #4, r6-r6
