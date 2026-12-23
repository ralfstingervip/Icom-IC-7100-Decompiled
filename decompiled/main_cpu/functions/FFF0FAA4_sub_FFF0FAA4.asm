; ============================================================================
; Function: sub_FFF0FAA4
; Address:  0xFFF0FAA4 - 0xFFF0FABC (size=24 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3A604 (sub_FFF3A59C) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0F95F (sub_FFF0F95F) [Code_Near_Jump]
; ============================================================================

sub_FFF0FAA4:
  ; XREF IN: 0xFFF3A604(Code_Near_Call)
  FFF0FAA4  FB52598D0000      mov.l   #byte_8D59, r5  ; XREF OUT: 0x00008D59:byte_8D59
  FFF0FAAA  C352              mov.b   r2, [r5]
  FFF0FAAC  FB525D8D0000      mov.l   #byte_8D5D, r5  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF0FAB2  7C03              btst    #0, r3
  FFF0FAB4  FCFC52            bmgeu   #7, [r5].b
  FFF0FAB7  5B11              movu.b  r1, r1
  FFF0FAB9  38A6FE            bra.w   sub_FFF0F95F  ; XREF OUT: 0xFFF0F95F:sub_FFF0F95F
