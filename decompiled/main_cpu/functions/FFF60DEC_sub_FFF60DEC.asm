; ============================================================================
; Function: sub_FFF60DEC
; Address:  0xFFF60DEC - 0xFFF60DFF (size=19 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF78142 (sub_FFF78142) [Code_Near_Call]
; ============================================================================

sub_FFF60DEC:
  ; XREF IN: 0xFFF876F4(Data_Offset)
  FFF60DEC  A90B              mov.l   arg_10[sp], r3
  FFF60DEE  A902              mov.l   arg_C[sp], r2
  FFF60DF0  A889              mov.l   arg_8[sp], r1
  FFF60DF2  05507301          bsr.a   sub_FFF78142  ; XREF OUT: 0xFFF78142:sub_FFF78142
  FFF60DF6  A985              mov.l   arg_14[sp], r5
  FFF60DF8  E351              mov.l   r1, [r5]
  FFF60DFA  FD745100          min     #0, r1
  FFF60DFE  02                rts
