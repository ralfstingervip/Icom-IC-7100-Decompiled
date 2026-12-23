; ============================================================================
; Function: sub_FFF59733
; Address:  0xFFF59733 - 0xFFF59742 (size=15 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF587C7 (sub_FFF5872F) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1AA89 (sub_FFF1AA89) [Code_Near_Call]
; ============================================================================

sub_FFF59733:
  ; XREF IN: 0xFFF587C7(Code_Near_Call)
  FFF59733  5F12              movu.w  r1, r2
  FFF59735  FB1265640000      mov.l   #byte_6465, r1  ; XREF OUT: 0x00006465:byte_6465
  FFF5973B  054E13FC          bsr.a   sub_FFF1AA89  ; XREF OUT: 0xFFF1AA89:sub_FFF1AA89
  FFF5973F  5B11              movu.b  r1, r1
  FFF59741  02                rts
