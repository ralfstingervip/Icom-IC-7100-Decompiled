; ============================================================================
; Function: sub_FFF45FDF
; Address:  0xFFF45FDF - 0xFFF45FF2 (size=19 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF43F20 (sub_FFF43DFA) [Code_Near_Call]
; ============================================================================

sub_FFF45FDF:
  ; XREF IN: 0xFFF43F20(Code_Near_Call)
  FFF45FDF  FB52E0DB0000      mov.l   #byte_DBE0, r5  ; XREF OUT: 0x0000DBE0:byte_DBE0
  FFF45FE5  F452              btst    #2, [r5].b
  FFF45FE7  12                beq.s   loc_FFF45FF1  ; XREF OUT: 0xFFF45FF1:loc_FFF45FF1
  FFF45FE8  FB42D1DB0000      mov.l   #byte_DBD1, r4  ; XREF OUT: 0x0000DBD1:byte_DBD1
  FFF45FEE  F84400            mov.b   #0, [r4]
loc_FFF45FF1:
  ; XREF IN: 0xFFF45FE7(Code_Near_Jump)
  FFF45FF1  02                rts
