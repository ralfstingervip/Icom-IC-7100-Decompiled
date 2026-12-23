; ============================================================================
; Function: sub_FFF566ED
; Address:  0xFFF566ED - 0xFFF566FB (size=14 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3B5EE (sub_FFF3B5DE) [Code_Near_Call]
;   <- 0xFFF3B694 (sub_FFF3B68B) [Code_Near_Call]
; ============================================================================

sub_FFF566ED:
  ; XREF IN: 0xFFF3B5EE(Code_Near_Call), 0xFFF3B694(Code_Near_Call)
  FFF566ED  FB4232430000      mov.l   #byte_4332, r4  ; XREF OUT: 0x00004332:byte_4332
  FFF566F3  5841              movu.b  [r4], r1
  FFF566F5  414102            sub     2[r4], r1
  FFF566F8  5B11              movu.b  r1, r1
  FFF566FA  02                rts
