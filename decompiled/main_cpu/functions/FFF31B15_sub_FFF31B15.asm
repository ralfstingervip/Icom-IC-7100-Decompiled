; ============================================================================
; Function: sub_FFF31B15
; Address:  0xFFF31B15 - 0xFFF31B1B (size=6 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF31B04 (sub_FFF31B04) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF31A79 (sub_FFF31A79) [Code_Near_Call]
;   -> 0xFFF2E6C3 (sub_FFF2E6C3) [Code_Near_Jump]
; ============================================================================

sub_FFF31B15:
  ; XREF IN: 0xFFF31B04(Code_Near_Call), 0xFFF81BE4(Data_Offset)
  FFF31B15  3964FF            bsr.w   sub_FFF31A79  ; XREF OUT: 0xFFF31A79:sub_FFF31A79
  FFF31B18  38ABCB            bra.w   sub_FFF2E6C3  ; XREF OUT: 0xFFF2E6C3:sub_FFF2E6C3
