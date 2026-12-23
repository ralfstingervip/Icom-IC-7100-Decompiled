; ============================================================================
; Function: sub_FFF06F11
; Address:  0xFFF06F11 - 0xFFF06F1B (size=10 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF3EC06 (sub_FFF3EBF0) [Code_Near_Call]
;   <- 0xFFF3EE55 (sub_FFF3EDF6) [Code_Near_Call]
;   <- 0xFFF3EEDD (sub_FFF3EED3) [Code_Near_Call]
;   <- 0xFFF3EEF0 (sub_FFF3EEE5) [Code_Near_Call]
;   <- 0xFFF3EFE3 (sub_FFF3EFC1) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF3E945 (sub_FFF3E945) [Code_Near_Call]
;   -> 0xFFF06F1B (sub_FFF06F1B) [Code_Near_Jump]
; ============================================================================

sub_FFF06F11:
  ; XREF IN: 0xFFF3EC06(Code_Near_Call), 0xFFF3EE55(Code_Near_Call), 0xFFF3EEDD(Code_Near_Call), 0xFFF3EEF0(Code_Near_Call), 0xFFF3EFE3(Code_Near_Call)
  FFF06F11  05347A03          bsr.a   sub_FFF3E945  ; XREF OUT: 0xFFF3E945:sub_FFF3E945
  FFF06F15  6101              cmp     #0, r1
  FFF06F17  13                beq.s   loc_FFF06F1A  ; XREF OUT: 0xFFF06F1A:loc_FFF06F1A
  FFF06F18  2E03              bra.b   sub_FFF06F1B  ; XREF OUT: 0xFFF06F1B:sub_FFF06F1B
loc_FFF06F1A:
  ; XREF IN: 0xFFF06F17(Code_Near_Jump)
  FFF06F1A  02                rts
