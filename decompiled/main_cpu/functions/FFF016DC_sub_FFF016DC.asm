; ============================================================================
; Function: sub_FFF016DC
; Address:  0xFFF016DC - 0xFFF016E5 (size=9 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF0118D (sub_FFF01152) [Code_Near_Call]
;   <- 0xFFF01296 (sub_FFF0124A) [Code_Near_Call]
;   <- 0xFFF01372 (sub_FFF012C8) [Code_Near_Call]
;   <- 0xFFF01384 (sub_FFF012C8) [Code_Near_Call]
;   <- 0xFFF0140D (sub_FFF013C1) [Code_Near_Call]
;   <- 0xFFF01554 (sub_FFF014EC) [Code_Near_Call]
;   <- 0xFFF015D6 (sub_FFF01586) [Code_Near_Call]
; ============================================================================

sub_FFF016DC:
  ; XREF IN: 0xFFF0118D(Code_Near_Call), 0xFFF01296(Code_Near_Call), 0xFFF01372(Code_Near_Call), 0xFFF01384(Code_Near_Call), 0xFFF0140D(Code_Near_Call), 0xFFF01554(Code_Near_Call), 0xFFF015D6(Code_Near_Call)
  FFF016DC  EC15              mov.l   [r1], r5
  FFF016DE  5B24              movu.b  r2, r4
  FFF016E0  4B45              add     r4, r5
  FFF016E2  5851              movu.b  [r5], r1
  FFF016E4  02                rts
