; ============================================================================
; Function: sub_FFF5DB66
; Address:  0xFFF5DB66 - 0xFFF5DB6B (size=5 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF5E7B7 (sub_FFF5E772) [Code_Near_Call]
;   <- 0xFFF5E7C0 (sub_FFF5E772) [Code_Near_Call]
;   <- 0xFFF63D38 (sub_FFF63CF6) [Code_Near_Call]
;   <- 0xFFF6DE2E (sub_FFF6DDEA) [Code_Near_Call]
; ============================================================================

sub_FFF5DB66:
  ; XREF IN: 0xFFF5E7B7(Code_Near_Call), 0xFFF5E7C0(Code_Near_Call), 0xFFF63D38(Code_Near_Call), 0xFFF6DE2E(Code_Near_Call)
  FFF5DB66  6892              shlr    #9, r2
  FFF5DB68  4F21              mul     r2, r1
  FFF5DB6A  02                rts
