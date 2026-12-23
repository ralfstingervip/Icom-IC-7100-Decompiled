; ============================================================================
; Function: sub_FFF261CE
; Address:  0xFFF261CE - 0xFFF261D8 (size=10 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF10AD3 (sub_FFF107BA) [Code_Near_Call]
;   <- 0xFFF4CBE7 (sub_FFF4CB7D) [Code_Near_Call]
; ============================================================================

sub_FFF261CE:
  ; XREF IN: 0xFFF10AD3(Code_Near_Call), 0xFFF4CBE7(Code_Near_Call)
  FFF261CE  FB526FDA0000      mov.l   #byte_DA6F, r5  ; XREF OUT: 0x0000DA6F:byte_DA6F
  FFF261D4  3C5500            mov.b   #0, 5[r5]
  FFF261D7  02                rts
