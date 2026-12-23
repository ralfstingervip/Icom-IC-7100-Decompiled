; ============================================================================
; Function: sub_FFF3A7DD
; Address:  0xFFF3A7DD - 0xFFF3A7FA (size=29 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3A57D (sub_FFF3A52A) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF436F6 (sub_FFF436F6) [Code_Near_Call]
;   -> 0xFFF3A7FA (sub_FFF3A7FA) [Code_Near_Call]
; ============================================================================

sub_FFF3A7DD:
  ; XREF IN: 0xFFF3A57D(Code_Near_Call)
  FFF3A7DD  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3A7E3  F15732            bset    #7, 32h[r5].b
  FFF3A7E6  F55431            btst    #4, 31h[r5].b
  FFF3A7E9  FCDB12            scgeu.l r1
  FFF3A7EC  050A8F00          bsr.a   sub_FFF436F6  ; XREF OUT: 0xFFF436F6:sub_FFF436F6
  FFF3A7F0  6602              mov.l   #0, r2
  FFF3A7F2  6631              mov.l   #3, r1
  FFF3A7F4  390600            bsr.w   sub_FFF3A7FA  ; XREF OUT: 0xFFF3A7FA:sub_FFF3A7FA
  FFF3A7F7  6601              mov.l   #0, r1
  FFF3A7F9  02                rts
