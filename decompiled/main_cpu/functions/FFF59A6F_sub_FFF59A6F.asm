; ============================================================================
; Function: sub_FFF59A6F
; Address:  0xFFF59A6F - 0xFFF59A76 (size=7 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF52351 (sub_FFF52343) [Code_Near_Call]
;   <- 0xFFF523C0 (sub_FFF523B2) [Code_Near_Call]
; ============================================================================

sub_FFF59A6F:
  ; XREF IN: 0xFFF52351(Code_Near_Call), 0xFFF523C0(Code_Near_Call)
  FFF59A6F  FB1212630000      mov.l   #byte_6312, r1  ; XREF OUT: 0x00006312:byte_6312
  FFF59A75  02                rts
