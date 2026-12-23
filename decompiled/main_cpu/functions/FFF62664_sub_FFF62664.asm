; ============================================================================
; Function: sub_FFF62664
; Address:  0xFFF62664 - 0xFFF6266F (size=11 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF6269E (sub_FFF62688) [Code_Near_Call]
;   <- 0xFFF626A9 (sub_FFF62688) [Code_Near_Call]
;   <- 0xFFF626DB (sub_FFF62688) [Code_Near_Call]
;   <- 0xFFF626EA (sub_FFF62688) [Code_Near_Call]
; ============================================================================

sub_FFF62664:
  ; XREF IN: 0xFFF6269E(Code_Near_Call), 0xFFF626A9(Code_Near_Call), 0xFFF626DB(Code_Near_Call), 0xFFF626EA(Code_Near_Call)
  FFF62664  5815              movu.b  [r1], r5
  FFF62666  B019              movu.b  1[r1], r1
  FFF62668  6C81              shll    #8, r1
  FFF6266A  4B51              add     r5, r1
  FFF6266C  5F11              movu.w  r1, r1
  FFF6266E  02                rts
