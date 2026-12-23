; ============================================================================
; Function: sub_FFF56BE5
; Address:  0xFFF56BE5 - 0xFFF56BF2 (size=13 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF34722 (sub_FFF3470C) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF56BFF (sub_FFF56BF2) [Code_Near_Jump]
; ============================================================================

sub_FFF56BE5:
  ; XREF IN: 0xFFF34722(Code_Near_Call)
  FFF56BE5  FB42C5420000      mov.l   #byte_42C5, r4  ; XREF OUT: 0x000042C5:byte_42C5
  FFF56BEB  5B15              movu.b  r1, r5
  FFF56BED  FEC541            movu.b  [r5, r4], r1
  FFF56BF0  2E0F              bra.b   loc_FFF56BFF  ; XREF OUT: 0xFFF56BFF:loc_FFF56BFF
