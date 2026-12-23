; ============================================================================
; Function: sub_FFF2B7F1
; Address:  0xFFF2B7F1 - 0xFFF2B808 (size=23 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2B81A (sub_FFF2B808) [Code_Near_Call]
;   <- 0xFFF2B884 (sub_FFF2B87B) [Code_Near_Call]
; ============================================================================

sub_FFF2B7F1:
  ; XREF IN: 0xFFF2B81A(Code_Near_Call), 0xFFF2B884(Code_Near_Call)
  FFF2B7F1  FB52A8360000      mov.l   #byte_36A8, r5  ; XREF OUT: 0x000036A8:byte_36A8
  FFF2B7F7  B15B              movu.b  5[r5], r3
  FFF2B7F9  FB42B8C40000      mov.l   #byte_C4B8, r4  ; XREF OUT: 0x0000C4B8:byte_C4B8
  FFF2B7FF  6C23              shll    #2, r3
  FFF2B801  4B34              add     r3, r4
  FFF2B803  D341              mov.w   r1, [r4]
  FFF2B805  904A              mov.w   r2, 2[r4]
  FFF2B807  02                rts
