; ============================================================================
; Function: sub_FFF514B7
; Address:  0xFFF514B7 - 0xFFF514C1 (size=10 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2B649 (sub_FFF2B535) [Code_Near_Call]
;   <- 0xFFF2B686 (sub_FFF2B535) [Code_Near_Call]
; ============================================================================

sub_FFF514B7:
  ; XREF IN: 0xFFF2B649(Code_Near_Call), 0xFFF2B686(Code_Near_Call)
  FFF514B7  FB42C40C0000      mov.l   #byte_CC4, r4  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF514BD  5941B5            movu.b  0B5h[r4], r1
  FFF514C0  02                rts
