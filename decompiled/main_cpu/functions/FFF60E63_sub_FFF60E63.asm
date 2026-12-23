; ============================================================================
; Function: sub_FFF60E63
; Address:  0xFFF60E63 - 0xFFF60E76 (size=19 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF782BC (sub_FFF782BC) [Code_Near_Call]
; ============================================================================

sub_FFF60E63:
  ; XREF IN: 0xFFF876FC(Data_Offset)
  FFF60E63  A90B              mov.l   arg_10[sp], r3
  FFF60E65  A902              mov.l   arg_C[sp], r2
  FFF60E67  A889              mov.l   arg_8[sp], r1
  FFF60E69  05537401          bsr.a   sub_FFF782BC  ; XREF OUT: 0xFFF782BC:sub_FFF782BC
  FFF60E6D  A985              mov.l   arg_14[sp], r5
  FFF60E6F  E351              mov.l   r1, [r5]
  FFF60E71  FD745100          min     #0, r1
  FFF60E75  02                rts
