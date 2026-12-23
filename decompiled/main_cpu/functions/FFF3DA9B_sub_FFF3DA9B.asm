; ============================================================================
; Function: sub_FFF3DA9B
; Address:  0xFFF3DA9B - 0xFFF3DAA5 (size=10 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF20898 (sub_FFF2076D) [Code_Near_Call]
;   <- 0xFFF209E1 (sub_FFF20979) [Code_Near_Call]
; ============================================================================

sub_FFF3DA9B:
  ; XREF IN: 0xFFF20898(Code_Near_Call), 0xFFF209E1(Code_Near_Call)
  FFF3DA9B  FB42B2360000      mov.l   #byte_36B2, r4  ; XREF OUT: 0x000036B2:byte_36B2
  FFF3DAA1  594131            movu.b  31h[r4], r1
  FFF3DAA4  02                rts
