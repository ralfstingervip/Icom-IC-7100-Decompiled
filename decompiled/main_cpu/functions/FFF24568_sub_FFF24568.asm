; ============================================================================
; Function: sub_FFF24568
; Address:  0xFFF24568 - 0xFFF24577 (size=15 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF0352E (sub_FFF0352E) [Code_Near_Call]
;   <- 0xFFF03592 (sub_FFF03592) [Code_Near_Call]
;   <- 0xFFF035C6 (sub_FFF035C6) [Code_Near_Call]
;   <- 0xFFF035FA (sub_FFF035FA) [Code_Near_Call]
;   <- 0xFFF03691 (sub_FFF03691) [Code_Near_Call]
; ============================================================================

sub_FFF24568:
  ; XREF IN: 0xFFF0352E(Code_Near_Call), 0xFFF03592(Code_Near_Call), 0xFFF035C6(Code_Near_Call), 0xFFF035FA(Code_Near_Call), 0xFFF03691(Code_Near_Call)
  FFF24568  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF2456E  5845              movu.b  [r4], r5
  FFF24570  755530            cmp     #30h, r5 ; '0'
  FFF24573  FCDB10            sceq.l  r1
  FFF24576  02                rts
