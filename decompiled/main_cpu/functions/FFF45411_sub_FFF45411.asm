; ============================================================================
; Function: sub_FFF45411
; Address:  0xFFF45411 - 0xFFF45418 (size=7 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF05E9B (sub_FFF05DDC) [Code_Near_Call]
;   <- 0xFFF06784 (sub_FFF0667A) [Code_Near_Call]
;   <- 0xFFF32DCB (sub_FFF32C92) [Code_Near_Call]
; ============================================================================

sub_FFF45411:
  ; XREF IN: 0xFFF05E9B(Code_Near_Call), 0xFFF06784(Code_Near_Call), 0xFFF32DCB(Code_Near_Call)
  FFF45411  FB12D4DB0000      mov.l   #byte_DBD4, r1  ; XREF OUT: 0x0000DBD4:byte_DBD4
  FFF45417  02                rts
