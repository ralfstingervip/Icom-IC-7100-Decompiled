; ============================================================================
; Function: sub_FFF0B65F
; Address:  0xFFF0B65F - 0xFFF0B66A (size=11 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF0AA62 (sub_FFF0AA62) [Code_Near_Jump]
; ============================================================================

sub_FFF0B65F:
  ; XREF IN: 0xFFF7DC08(Data_Offset)
  FFF0B65F  FB52C1D50000      mov.l   #byte_D5C1, r5  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF0B665  B1DA              movu.b  7[r5], r2
  FFF0B667  38FBF3            bra.w   sub_FFF0AA62  ; XREF OUT: 0xFFF0AA62:sub_FFF0AA62
