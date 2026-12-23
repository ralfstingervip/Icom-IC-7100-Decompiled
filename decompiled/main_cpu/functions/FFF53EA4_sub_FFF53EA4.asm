; ============================================================================
; Function: sub_FFF53EA4
; Address:  0xFFF53EA4 - 0xFFF53EAF (size=11 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF37B16 (sub_FFF37AFC) [Code_Near_Call]
;   <- 0xFFF3B5B2 (sub_FFF3B566) [Code_Near_Call]
;   <- 0xFFF3B785 (sub_FFF3B75A) [Code_Near_Call]
;   <- 0xFFF3B87F (sub_FFF3B86F) [Code_Near_Call]
;   <- 0xFFF3B912 (sub_FFF3B8FC) [Code_Near_Call]
; ============================================================================

sub_FFF53EA4:
  ; XREF IN: 0xFFF37B16(Code_Near_Call), 0xFFF3B5B2(Code_Near_Call), 0xFFF3B785(Code_Near_Call), 0xFFF3B87F(Code_Near_Call), 0xFFF3B912(Code_Near_Call)
  FFF53EA4  FB42ECEB0000      mov.l   #byte_EBEC, r4  ; XREF OUT: 0x0000EBEC:byte_EBEC
  FFF53EAA  5A419305          movu.b  593h[r4], r1
  FFF53EAE  02                rts
