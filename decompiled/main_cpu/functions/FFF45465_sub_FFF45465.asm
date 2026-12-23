; ============================================================================
; Function: sub_FFF45465
; Address:  0xFFF45465 - 0xFFF45471 (size=12 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF44956 (sub_FFF4490E) [Code_Near_Call]
; ============================================================================

sub_FFF45465:
  ; XREF IN: 0xFFF44956(Code_Near_Call)
  FFF45465  FB52E0DB0000      mov.l   #byte_DBE0, r5  ; XREF OUT: 0x0000DBE0:byte_DBE0
  FFF4546B  7C01              btst    #0, r1
  FFF4546D  FCE452            bmgeu   #1, [r5].b
  FFF45470  02                rts
