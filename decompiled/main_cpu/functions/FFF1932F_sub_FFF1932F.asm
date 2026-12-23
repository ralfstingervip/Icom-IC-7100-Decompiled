; ============================================================================
; Function: sub_FFF1932F
; Address:  0xFFF1932F - 0xFFF19352 (size=35 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1935A (sub_FFF19352) [Code_Near_Call]
; ============================================================================

sub_FFF1932F:
  ; XREF IN: 0xFFF1935A(Code_Near_Call)
  FFF1932F  FB22202D0000      mov.l   #byte_2D20, r2  ; XREF OUT: 0x00002D20:byte_2D20
  FFF19335  5C23              movu.w  [r2], r3
  FFF19337  5F11              movu.w  r1, r1
  FFF19339  4731              cmp     r3, r1
  FFF1933B  2808              bge.b   loc_FFF19343  ; XREF OUT: 0xFFF19343:loc_FFF19343
  FFF1933D  EF13              mov.l   r1, r3
  FFF1933F  D321              mov.w   r1, [r2]
  FFF19341  2E0E              bra.b   loc_FFF1934F  ; XREF OUT: 0xFFF1934F:loc_FFF1934F
loc_FFF19343:
  ; XREF IN: 0xFFF1933B(Code_Near_Jump)
  FFF19343  713505            add     #5, r3, r5
  FFF19346  4715              cmp     r1, r5
  FFF19348  2807              bge.b   loc_FFF1934F  ; XREF OUT: 0xFFF1934F:loc_FFF1934F
  FFF1934A  7113FB            add     #-5, r1, r3
  FFF1934D  D323              mov.w   r3, [r2]
loc_FFF1934F:
  ; XREF IN: 0xFFF19341(Code_Near_Jump), 0xFFF19348(Code_Near_Jump)
  FFF1934F  5F31              movu.w  r3, r1
  FFF19351  02                rts
