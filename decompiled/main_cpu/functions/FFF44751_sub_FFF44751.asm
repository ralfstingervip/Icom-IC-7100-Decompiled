; ============================================================================
; Function: sub_FFF44751
; Address:  0xFFF44751 - 0xFFF4475F (size=14 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF11D87 (sub_FFF11D3E) [Code_Near_Call]
;   <- 0xFFF11F56 (sub_FFF11F21) [Code_Near_Call]
;   <- 0xFFF6EEBE (sub_FFF6ED05) [Code_Near_Call]
; ============================================================================

sub_FFF44751:
  ; XREF IN: 0xFFF11D87(Code_Near_Call), 0xFFF11F56(Code_Near_Call), 0xFFF6EEBE(Code_Near_Call)
  FFF44751  FB42BFDB0000      mov.l   #byte_DBBF, r4  ; XREF OUT: 0x0000DBBF:byte_DBBF
  FFF44757  5845              movu.b  [r4], r5
  FFF44759  6105              cmp     #0, r5
  FFF4475B  FCDB10            sceq.l  r1
  FFF4475E  02                rts
