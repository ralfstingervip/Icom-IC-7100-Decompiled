; ============================================================================
; Function: sub_FFF60D62
; Address:  0xFFF60D62 - 0xFFF60D7D (size=27 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF78C7E (sub_FFF78C7E) [Code_Near_Call]
; ============================================================================

sub_FFF60D62:
  ; XREF IN: 0xFFF876DC(Data_Offset)
  FFF60D62  A904              mov.l   arg_C[sp], r4
  FFF60D64  FB3A8001          mov.l   #180h, r3
  FFF60D68  7C04              btst    #0, r4
  FFF60D6A  15                beq.s   loc_FFF60D6F  ; XREF OUT: 0xFFF60D6F:loc_FFF60D6F
  FFF60D6B  FB3A0001          mov.l   #100h, r3
loc_FFF60D6F:
  ; XREF IN: 0xFFF60D6A(Code_Near_Jump)
  FFF60D6F  A90D              mov.l   arg_10[sp], r5
  FFF60D71  7EA5              push.l  r5
  FFF60D73  A901              mov.l   4+arg_8[sp], r1
  FFF60D75  6612              mov.l   #1, r2
  FFF60D77  05077F01          bsr.a   sub_FFF78C7E  ; XREF OUT: 0xFFF78C7E:sub_FFF78C7E
  FFF60D7B  6701              rtsd    #1
