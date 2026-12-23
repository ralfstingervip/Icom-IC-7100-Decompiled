; ============================================================================
; Function: sub_FFF4EECD
; Address:  0xFFF4EECD - 0xFFF4EEE5 (size=24 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF0A26E (sub_FFF0A1FA) [Code_Near_Call]
;   <- 0xFFF4C126 (sub_FFF4C0BF) [Code_Near_Call]
;   <- 0xFFF4C300 (sub_FFF4C291) [Code_Near_Call]
;   <- 0xFFF4EEAB (sub_FFF4EE96) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1754D (sub_FFF1754D) [Code_Near_Jump]
; ============================================================================

sub_FFF4EECD:
  ; XREF IN: 0xFFF0A26E(Code_Near_Call), 0xFFF4C126(Code_Near_Call), 0xFFF4C300(Code_Near_Call), 0xFFF4EEAB(Code_Near_Call)
  FFF4EECD  6603              mov.l   #0, r3
  FFF4EECF  5B24              movu.b  r2, r4
  FFF4EED1  63C4              mul     #0Ch, r4
  FFF4EED3  7335C78701        add     #187C7h, r3, r5
  FFF4EED8  EF12              mov.l   r1, r2
  FFF4EEDA  FF2154            add     r5, r4, r1
  FFF4EEDD  4331              sub     r3, r1
  FFF4EEDF  66C3              mov.l   #0Ch, r3
  FFF4EEE1  046C86FC          bra.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
