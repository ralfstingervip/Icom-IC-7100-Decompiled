; ============================================================================
; Function: sub_FFF53E4D
; Address:  0xFFF53E4D - 0xFFF53E55 (size=8 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF53AD2 (sub_FFF37B27) [Code_Near_Call]
;   <- 0xFFF53B69 (sub_FFF53B67) [Code_Near_Call]
; ============================================================================

sub_FFF53E4D:
  ; XREF IN: 0xFFF53AD2(Code_Near_Call), 0xFFF53B69(Code_Near_Call)
  FFF53E4D  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF53E53  B959              movu.w  0Ah[r5], r1
