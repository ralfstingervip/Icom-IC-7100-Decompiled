; ============================================================================
; Function: sub_FFF53F50
; Address:  0xFFF53F50 - 0xFFF53F5F (size=15 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF4BBD5 (sub_FFF4BB9C) [Code_Near_Call]
;   <- 0xFFF4C578 (sub_FFF4C53A) [Code_Near_Call]
;   <- 0xFFF532B4 (sub_FFF532AD) [Code_Near_Call]
;   <- 0xFFF53764 (sub_FFF53762) [Code_Near_Call]
;   <- 0xFFF53B80 (sub_FFF53B7C) [Code_Near_Call]
;   <- 0xFFF56A28 (sub_FFF569C3) [Code_Near_Call]
; ============================================================================

sub_FFF53F50:
  ; XREF IN: 0xFFF4BBD5(Code_Near_Call), 0xFFF4C578(Code_Near_Call), 0xFFF532B4(Code_Near_Call), 0xFFF53764(Code_Near_Call), 0xFFF53B80(Code_Near_Call), 0xFFF56A28(Code_Near_Call)
  FFF53F50  FB42ECEB0000      mov.l   #byte_EBEC, r4  ; XREF OUT: 0x0000EBEC:byte_EBEC
  FFF53F56  5845              movu.b  [r4], r5
  FFF53F58  7555C8            cmp     #-38h, r5
  FFF53F5B  FCDB13            scltu.l r1
  FFF53F5E  02                rts
