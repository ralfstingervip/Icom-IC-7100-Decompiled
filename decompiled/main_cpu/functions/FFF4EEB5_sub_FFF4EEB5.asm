; ============================================================================
; Function: sub_FFF4EEB5
; Address:  0xFFF4EEB5 - 0xFFF4EECD (size=24 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF1C408 (sub_FFF1C3DE) [Code_Near_Call]
;   <- 0xFFF4C264 (sub_FFF4C198) [Code_Near_Call]
;   <- 0xFFF4E48A (sub_FFF4E488) [Code_Near_Jump]
;   <- 0xFFF4E577 (sub_FFF4E555) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF175AE (sub_FFF175AE) [Code_Near_Jump]
; ============================================================================

sub_FFF4EEB5:
  ; XREF IN: 0xFFF1C408(Code_Near_Call), 0xFFF4C264(Code_Near_Call), 0xFFF4E48A(Code_Near_Jump), 0xFFF4E577(Code_Near_Call)
  FFF4EEB5  6603              mov.l   #0, r3
  FFF4EEB7  5B24              movu.b  r2, r4
  FFF4EEB9  63C4              mul     #0Ch, r4
  FFF4EEBB  7335C78701        add     #187C7h, r3, r5
  FFF4EEC0  EF12              mov.l   r1, r2
  FFF4EEC2  FF2154            add     r5, r4, r1
  FFF4EEC5  4331              sub     r3, r1
  FFF4EEC7  66C3              mov.l   #0Ch, r3
  FFF4EEC9  04E586FC          bra.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
