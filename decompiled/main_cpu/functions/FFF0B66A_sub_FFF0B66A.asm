; ============================================================================
; Function: sub_FFF0B66A
; Address:  0xFFF0B66A - 0xFFF0B675 (size=11 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF0AA62 (sub_FFF0AA62) [Code_Near_Jump]
; ============================================================================

sub_FFF0B66A:
  ; XREF IN: 0xFFF7DC18(Data_Offset)
  FFF0B66A  FB52C1D50000      mov.l   #byte_D5C1, r5  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF0B670  B252              movu.b  8[r5], r2
  FFF0B672  38F0F3            bra.w   sub_FFF0AA62  ; XREF OUT: 0xFFF0AA62:sub_FFF0AA62
