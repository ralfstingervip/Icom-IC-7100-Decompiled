; ============================================================================
; Function: sub_FFF0FA8C
; Address:  0xFFF0FA8C - 0xFFF0FAA4 (size=24 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF22589 (sub_FFF223EC) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0F940 (sub_FFF0F940) [Code_Near_Jump]
; ============================================================================

sub_FFF0FA8C:
  ; XREF IN: 0xFFF22589(Code_Near_Call)
  FFF0FA8C  FB52598D0000      mov.l   #byte_8D59, r5  ; XREF OUT: 0x00008D59:byte_8D59
  FFF0FA92  C352              mov.b   r2, [r5]
  FFF0FA94  FB525D8D0000      mov.l   #byte_8D5D, r5  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF0FA9A  7C03              btst    #0, r3
  FFF0FA9C  FCFC52            bmgeu   #7, [r5].b
  FFF0FA9F  5B11              movu.b  r1, r1
  FFF0FAA1  389FFE            bra.w   sub_FFF0F940  ; XREF OUT: 0xFFF0F940:sub_FFF0F940
