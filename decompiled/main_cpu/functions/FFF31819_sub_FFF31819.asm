; ============================================================================
; Function: sub_FFF31819
; Address:  0xFFF31819 - 0xFFF31820 (size=7 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3185E (sub_FFF3185E) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF53DF6 (sub_FFF53DF6) [Code_Near_Call]
;   -> 0xFFF2E6C3 (sub_FFF2E6C3) [Code_Near_Jump]
; ============================================================================

sub_FFF31819:
  ; XREF IN: 0xFFF3185E(Code_Near_Call), 0xFFF81ACC(Data_Offset), 0xFFF81B54(Data_Offset), 0xFFF81BC4(Data_Offset)
  FFF31819  05DD2502          bsr.a   sub_FFF53DF6  ; XREF OUT: 0xFFF53DF6:sub_FFF53DF6
  FFF3181D  38A6CE            bra.w   sub_FFF2E6C3  ; XREF OUT: 0xFFF2E6C3:sub_FFF2E6C3
