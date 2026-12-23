; ============================================================================
; Function: sub_FFF60DCD
; Address:  0xFFF60DCD - 0xFFF60DE4 (size=23 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF78A9E (sub_FFF78A9E) [Code_Near_Call]
; ============================================================================

sub_FFF60DCD:
  ; XREF IN: 0xFFF876EC(Data_Offset)
  FFF60DCD  A984              mov.l   arg_14[sp], r4
  FFF60DCF  A902              mov.l   arg_C[sp], r2
  FFF60DD1  A889              mov.l   arg_8[sp], r1
  FFF60DD3  FB3A8001          mov.l   #180h, r3
  FFF60DD7  05C77C01          bsr.a   sub_FFF78A9E  ; XREF OUT: 0xFFF78A9E:sub_FFF78A9E
  FFF60DDB  A90D              mov.l   arg_10[sp], r5
  FFF60DDD  E351              mov.l   r1, [r5]
  FFF60DDF  FD745100          min     #0, r1
  FFF60DE3  02                rts
