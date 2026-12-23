; ============================================================================
; Function: sub_FFF4552D
; Address:  0xFFF4552D - 0xFFF45536 (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2619C (sub_FFF26196) [Code_Near_Call]
; ============================================================================

sub_FFF4552D:
  ; XREF IN: 0xFFF2619C(Code_Near_Call)
  FFF4552D  FB42DA370000      mov.l   #byte_37DA, r4  ; XREF OUT: 0x000037DA:byte_37DA
  FFF45533  5C41              movu.w  [r4], r1
  FFF45535  02                rts
