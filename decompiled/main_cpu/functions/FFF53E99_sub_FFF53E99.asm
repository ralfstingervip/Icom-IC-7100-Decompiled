; ============================================================================
; Function: sub_FFF53E99
; Address:  0xFFF53E99 - 0xFFF53EA4 (size=11 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF342C3 (sub_FFF342B3) [Code_Near_Call]
;   <- 0xFFF342D5 (sub_FFF342B3) [Code_Near_Call]
;   <- 0xFFF3B949 (sub_FFF3B93D) [Code_Near_Call]
; ============================================================================

sub_FFF53E99:
  ; XREF IN: 0xFFF342C3(Code_Near_Call), 0xFFF342D5(Code_Near_Call), 0xFFF3B949(Code_Near_Call)
  FFF53E99  FB42ECEB0000      mov.l   #byte_EBEC, r4  ; XREF OUT: 0x0000EBEC:byte_EBEC
  FFF53E9F  5A41F405          movu.b  5F4h[r4], r1
  FFF53EA3  02                rts
