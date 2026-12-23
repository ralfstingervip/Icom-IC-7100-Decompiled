; ============================================================================
; Function: sub_FFF448A2
; Address:  0xFFF448A2 - 0xFFF448AD (size=11 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF36B71 (sub_FFF3698E) [Code_Near_Call]
;   <- 0xFFF439CA (sub_FFF4394F) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF4475F (sub_FFF4475F) [Code_Near_Call]
;   -> 0xFFF448F9 (sub_FFF448F9) [Code_Near_Jump]
;   -> 0xFFF44785 (sub_FFF44785) [Code_Near_Jump]
; ============================================================================

sub_FFF448A2:
  ; XREF IN: 0xFFF36B71(Code_Near_Call), 0xFFF439CA(Code_Near_Call)
  FFF448A2  39BDFE            bsr.w   sub_FFF4475F  ; XREF OUT: 0xFFF4475F:sub_FFF4475F
  FFF448A5  6111              cmp     #1, r1
  FFF448A7  13                beq.s   loc_FFF448AA  ; XREF OUT: 0xFFF448AA:loc_FFF448AA
  FFF448A8  2E51              bra.b   sub_FFF448F9  ; XREF OUT: 0xFFF448F9:sub_FFF448F9
loc_FFF448AA:
  ; XREF IN: 0xFFF448A7(Code_Near_Jump)
  FFF448AA  38DBFE            bra.w   sub_FFF44785  ; XREF OUT: 0xFFF44785:sub_FFF44785
