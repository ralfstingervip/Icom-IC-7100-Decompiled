; ============================================================================
; Function: sub_FFF53B57
; Address:  0xFFF53B57 - 0xFFF53B67 (size=16 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF53B6C (sub_FFF53B67) [Code_Near_Call]
; ============================================================================

sub_FFF53B57:
  ; XREF IN: 0xFFF53B6C(Code_Near_Call)
  FFF53B57  5B11              movu.b  r1, r1
  FFF53B59  FB4282D3F8FF      mov.l   #off_FFF8D382, r4  ; XREF OUT: 0xFFF8D382:off_FFF8D382
  FFF53B5F  6C11              shll    #1, r1
  FFF53B61  FEC141            movu.b  [r1, r4], r1
  FFF53B64  6531              or      #3, r1
  FFF53B66  02                rts
