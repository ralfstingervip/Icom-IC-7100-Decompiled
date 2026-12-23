; ============================================================================
; Function: sub_FFF08488
; Address:  0xFFF08488 - 0xFFF08491 (size=9 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF08499 (sub_FFF08499) [Code_Near_Jump]
; ============================================================================

sub_FFF08488:
  ; XREF IN: 0xFFF7D7C4(Data_Offset)
  FFF08488  FB224384F0FF      mov.l   #sub_FFF08443, r2  ; XREF OUT: 0xFFF08443:sub_FFF08443
  FFF0848E  5B11              movu.b  r1, r1
  FFF08490  09                bra.s   sub_FFF08499  ; XREF OUT: 0xFFF08499:sub_FFF08499
