; ============================================================================
; Function: sub_FFF4475F
; Address:  0xFFF4475F - 0xFFF44785 (size=38 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF442F4 (sub_FFF442C2) [Code_Near_Jump]
;   <- 0xFFF44785 (sub_FFF44785) [Code_Near_Call]
;   <- 0xFFF44799 (sub_FFF44799) [Code_Near_Call]
;   <- 0xFFF44847 (sub_FFF44847) [Code_Near_Call]
;   <- 0xFFF448A2 (sub_FFF448A2) [Code_Near_Call]
;   <- 0xFFF44912 (sub_FFF4490E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF448AD (sub_FFF448AD) [Code_Near_Call]
; ============================================================================

sub_FFF4475F:
  ; XREF IN: 0xFFF442F4(Code_Near_Jump), 0xFFF44785(Code_Near_Call), 0xFFF44799(Code_Near_Call), 0xFFF44847(Code_Near_Call), 0xFFF448A2(Code_Near_Call), 0xFFF44912(Code_Near_Call)
  FFF4475F  FB32BFDB0000      mov.l   #byte_DBBF, r3  ; XREF OUT: 0x0000DBBF:byte_DBBF
  FFF44765  5835              movu.b  [r3], r5
  FFF44767  6125              cmp     #2, r5
  FFF44769  2113              bne.b   loc_FFF4477C  ; XREF OUT: 0xFFF4477C:loc_FFF4477C
  FFF4476B  FB52DAE90000      mov.l   #byte_E9DA, r5  ; XREF OUT: 0x0000E9DA:byte_E9DA
  FFF44771  5855              movu.b  [r5], r5
  FFF44773  6105              cmp     #0, r5
  FFF44775  1F                bne.s   loc_FFF4477C  ; XREF OUT: 0xFFF4477C:loc_FFF4477C
  FFF44776  F83400            mov.b   #0, [r3]
  FFF44779  393401            bsr.w   sub_FFF448AD  ; XREF OUT: 0xFFF448AD:sub_FFF448AD
loc_FFF4477C:
  ; XREF IN: 0xFFF44769(Code_Near_Jump), 0xFFF44775(Code_Near_Jump)
  FFF4477C  FB32BFDB0000      mov.l   #byte_DBBF, r3  ; XREF OUT: 0x0000DBBF:byte_DBBF
  FFF44782  5831              movu.b  [r3], r1
  FFF44784  02                rts
