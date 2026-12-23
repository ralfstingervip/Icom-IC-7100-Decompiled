; ============================================================================
; Function: sub_FFF64B09
; Address:  0xFFF64B09 - 0xFFF64B10 (size=7 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF5ECCF (sub_FFF5EC97) [Code_Near_Call]
;   <- 0xFFF5F17B (sub_FFF5F01A) [Code_Near_Call]
; ============================================================================

sub_FFF64B09:
  ; XREF IN: 0xFFF5ECCF(Code_Near_Call), 0xFFF5F17B(Code_Near_Call)
  FFF64B09  FB1258190000      mov.l   #byte_1958, r1  ; XREF OUT: 0x00001958:byte_1958
  FFF64B0F  02                rts
