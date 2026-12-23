; ============================================================================
; Function: sub_FFF00A10
; Address:  0xFFF00A10 - 0xFFF00A13 (size=3 bytes, chunks=1)
; Callers (8):
;   <- 0xFFF00B69 (app_reset) [Code_Near_Call]
;   <- 0xFFF01158 (sub_FFF01152) [Code_Near_Call]
;   <- 0xFFF0127C (sub_FFF0124A) [Code_Near_Call]
;   <- 0xFFF012D4 (sub_FFF012C8) [Code_Near_Call]
;   <- 0xFFF0136B (sub_FFF012C8) [Code_Near_Call]
;   <- 0xFFF013F3 (sub_FFF013C1) [Code_Near_Call]
;   <- 0xFFF014F8 (sub_FFF014EC) [Code_Near_Call]
;   <- 0xFFF015B7 (sub_FFF01586) [Code_Near_Call]
; ============================================================================

sub_FFF00A10:
  ; XREF IN: 0xFFF00B69(Code_Near_Call), 0xFFF01158(Code_Near_Call), 0xFFF0127C(Code_Near_Call), 0xFFF012D4(Code_Near_Call), 0xFFF0136B(Code_Near_Call), 0xFFF013F3(Code_Near_Call), 0xFFF014F8(Code_Near_Call), 0xFFF015B7(Code_Near_Call)
  FFF00A10  B111              movu.b  4[r1], r1
  FFF00A12  02                rts
