; ============================================================================
; Function: sub_FFF0E46C
; Address:  0xFFF0E46C - 0xFFF0E479 (size=13 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF3F9E1 (sub_FFF0D498) [Code_Near_Call]
;   <- 0xFFF3FA77 (sub_FFF3F9EA) [Code_Near_Call]
;   <- 0xFFF3FD37 (sub_FFF0D4BC) [Code_Near_Call]
; ============================================================================

sub_FFF0E46C:
  ; XREF IN: 0xFFF3F9E1(Code_Near_Call), 0xFFF3FA77(Code_Near_Call), 0xFFF3FD37(Code_Near_Call)
  FFF0E46C  FB5274030000      mov.l   #byte_374, r5  ; XREF OUT: 0x00000374:byte_374
  FFF0E472  7C01              btst    #0, r1
  FFF0E474  FCE15212          bmgeu   #0, 12h[r5].b
  FFF0E478  02                rts
