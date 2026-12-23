; ============================================================================
; Function: sub_FFF53EC5
; Address:  0xFFF53EC5 - 0xFFF53ED0 (size=11 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF2B6F3 (sub_FFF2B535) [Code_Near_Call]
;   <- 0xFFF2B94A (sub_FFF2B8AD) [Code_Near_Call]
;   <- 0xFFF3B5C2 (sub_FFF3B566) [Code_Near_Call]
;   <- 0xFFF3B795 (sub_FFF3B75A) [Code_Near_Call]
;   <- 0xFFF3B922 (sub_FFF3B8FC) [Code_Near_Call]
; ============================================================================

sub_FFF53EC5:
  ; XREF IN: 0xFFF2B6F3(Code_Near_Call), 0xFFF2B94A(Code_Near_Call), 0xFFF3B5C2(Code_Near_Call), 0xFFF3B795(Code_Near_Call), 0xFFF3B922(Code_Near_Call)
  FFF53EC5  FB42ECEB0000      mov.l   #byte_EBEC, r4  ; XREF OUT: 0x0000EBEC:byte_EBEC
  FFF53ECB  5A41D905          movu.b  5D9h[r4], r1
  FFF53ECF  02                rts
