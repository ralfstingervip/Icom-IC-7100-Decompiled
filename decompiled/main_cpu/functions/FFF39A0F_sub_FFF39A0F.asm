; ============================================================================
; Function: sub_FFF39A0F
; Address:  0xFFF39A0F - 0xFFF39A1B (size=12 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF397FC (sub_FFF18866) [Code_Near_Call]
;   <- 0xFFF39813 (sub_FFF18866) [Code_Near_Call]
; ============================================================================

sub_FFF39A0F:
  ; XREF IN: 0xFFF397FC(Code_Near_Call), 0xFFF39813(Code_Near_Call)
  FFF39A0F  6C81              shll    #8, r1
  FFF39A11  6C81              shll    #8, r1
  FFF39A13  FD7891E817        divu    #17E8h, r1
  FFF39A18  5F11              movu.w  r1, r1
  FFF39A1A  02                rts
