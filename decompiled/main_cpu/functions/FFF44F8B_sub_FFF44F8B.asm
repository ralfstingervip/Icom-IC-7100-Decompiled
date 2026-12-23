; ============================================================================
; Function: sub_FFF44F8B
; Address:  0xFFF44F8B - 0xFFF44FA2 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF43C31 (sub_FFF43BC7) [Code_Near_Call]
; ============================================================================

sub_FFF44F8B:
  ; XREF IN: 0xFFF43C31(Code_Near_Call)
  FFF44F8B  FB3267DC0000      mov.l   #byte_DC67, r3  ; XREF OUT: 0x0000DC67:byte_DC67
  FFF44F91  5B11              movu.b  r1, r1
  FFF44F93  4431              cmp     [r3], r1
  FFF44F95  200C              beq.b   loc_FFF44FA1  ; XREF OUT: 0xFFF44FA1:loc_FFF44FA1
  FFF44F97  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF44F9D  F055              bset    #5, [r5].b
  FFF44F9F  C331              mov.b   r1, [r3]
loc_FFF44FA1:
  ; XREF IN: 0xFFF44F95(Code_Near_Jump)
  FFF44FA1  02                rts
