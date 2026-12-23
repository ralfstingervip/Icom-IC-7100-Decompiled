; ============================================================================
; Function: sub_FFF60E50
; Address:  0xFFF60E50 - 0xFFF60E63 (size=19 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF781EA (sub_FFF781EA) [Code_Near_Call]
; ============================================================================

sub_FFF60E50:
  ; XREF IN: 0xFFF876F8(Data_Offset)
  FFF60E50  A90B              mov.l   arg_10[sp], r3
  FFF60E52  A902              mov.l   arg_C[sp], r2
  FFF60E54  A889              mov.l   arg_8[sp], r1
  FFF60E56  05947301          bsr.a   sub_FFF781EA  ; XREF OUT: 0xFFF781EA:sub_FFF781EA
  FFF60E5A  A985              mov.l   arg_14[sp], r5
  FFF60E5C  E351              mov.l   r1, [r5]
  FFF60E5E  FD745100          min     #0, r1
  FFF60E62  02                rts
