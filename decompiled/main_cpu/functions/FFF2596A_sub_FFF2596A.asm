; ============================================================================
; Function: sub_FFF2596A
; Address:  0xFFF2596A - 0xFFF25996 (size=44 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2662B (sub_FFF2652E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0E487 (sub_FFF0E487) [Code_Near_Call]
; ============================================================================

sub_FFF2596A:
  ; XREF IN: 0xFFF2662B(Code_Near_Call)
  FFF2596A  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF25970  B059              movu.b  1[r5], r1
  FFF25972  F55709            btst    #7, 9[r5].b
  FFF25975  FCDB22            scgeu.l r2
  FFF25978  64F1              and     #0Fh, r1
  FFF2597A  050D8BFE          bsr.a   sub_FFF0E487  ; XREF OUT: 0xFFF0E487:sub_FFF0E487
  FFF2597E  6101              cmp     #0, r1
  FFF25980  2115              bne.b   loc_FFF25995  ; XREF OUT: 0xFFF25995:loc_FFF25995
  FFF25982  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF25988  FB52F0B10000      mov.l   #byte_B1F0, r5  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF2598E  F54601            btst    #6, 1[r4].b
  FFF25991  FCFD5231          bmgeu   #7, 31h[r5].b
loc_FFF25995:
  ; XREF IN: 0xFFF25980(Code_Near_Jump)
  FFF25995  02                rts
