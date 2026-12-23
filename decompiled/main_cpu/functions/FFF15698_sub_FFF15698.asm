; ============================================================================
; Function: sub_FFF15698
; Address:  0xFFF15698 - 0xFFF156A1 (size=9 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF2D354 (sub_FFF2D34E) [Code_Near_Call]
;   <- 0xFFF2D5D5 (sub_FFF2D54C) [Code_Near_Call]
;   <- 0xFFF2DB56 (sub_FFF2DAAE) [Code_Near_Call]
;   <- 0xFFF2DD92 (sub_FFF2DD58) [Code_Near_Call]
;   <- 0xFFF2DDEE (sub_FFF2DDAA) [Code_Near_Call]
; ============================================================================

sub_FFF15698:
  ; XREF IN: 0xFFF2D354(Code_Near_Call), 0xFFF2D5D5(Code_Near_Call), 0xFFF2DB56(Code_Near_Call), 0xFFF2DD92(Code_Near_Call), 0xFFF2DDEE(Code_Near_Call)
  FFF15698  FB4240050000      mov.l   #byte_540, r4  ; XREF OUT: 0x00000540:byte_540
  FFF1569E  B049              movu.b  1[r4], r1
  FFF156A0  02                rts
