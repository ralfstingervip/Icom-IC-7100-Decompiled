; ============================================================================
; Function: sub_FFF44FA2
; Address:  0xFFF44FA2 - 0xFFF44FBA (size=24 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF43C3D (sub_FFF43BC7) [Code_Near_Call]
; ============================================================================

sub_FFF44FA2:
  ; XREF IN: 0xFFF43C3D(Code_Near_Call)
  FFF44FA2  FB3267DC0000      mov.l   #byte_DC67, r3  ; XREF OUT: 0x0000DC67:byte_DC67
  FFF44FA8  5B11              movu.b  r1, r1
  FFF44FAA  453101            cmp     1[r3], r1
  FFF44FAD  200C              beq.b   loc_FFF44FB9  ; XREF OUT: 0xFFF44FB9:loc_FFF44FB9
  FFF44FAF  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF44FB5  F055              bset    #5, [r5].b
  FFF44FB7  8039              mov.b   r1, 1[r3]
loc_FFF44FB9:
  ; XREF IN: 0xFFF44FAD(Code_Near_Jump)
  FFF44FB9  02                rts
