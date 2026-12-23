; ============================================================================
; Function: sub_FFF44785
; Address:  0xFFF44785 - 0xFFF44799 (size=20 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF43F3A (sub_FFF43F29) [Code_Near_Call]
;   <- 0xFFF448AA (sub_FFF448A2) [Code_Near_Jump]
; Callees (2):
;   -> 0xFFF4475F (sub_FFF4475F) [Code_Near_Call]
;   -> 0xFFF448AD (sub_FFF448AD) [Code_Near_Jump]
; ============================================================================

sub_FFF44785:
  ; XREF IN: 0xFFF43F3A(Code_Near_Call), 0xFFF448AA(Code_Near_Jump)
  FFF44785  39DAFF            bsr.w   sub_FFF4475F  ; XREF OUT: 0xFFF4475F:sub_FFF4475F
  FFF44788  6101              cmp     #0, r1
  FFF4478A  200E              beq.b   loc_FFF44798  ; XREF OUT: 0xFFF44798:loc_FFF44798
  FFF4478C  FB42BFDB0000      mov.l   #byte_DBBF, r4  ; XREF OUT: 0x0000DBBF:byte_DBBF
  FFF44792  F84400            mov.b   #0, [r4]
  FFF44795  381801            bra.w   sub_FFF448AD  ; XREF OUT: 0xFFF448AD:sub_FFF448AD
loc_FFF44798:
  ; XREF IN: 0xFFF4478A(Code_Near_Jump)
  FFF44798  02                rts
