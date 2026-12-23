; ============================================================================
; Function: sub_FFF5FC38
; Address:  0xFFF5FC38 - 0xFFF5FC53 (size=27 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF78C7E (sub_FFF78C7E) [Code_Near_Call]
; ============================================================================

sub_FFF5FC38:
  ; XREF IN: 0xFFF876B4(Data_Offset)
  FFF5FC38  A904              mov.l   arg_C[sp], r4
  FFF5FC3A  FB3A8001          mov.l   #180h, r3
  FFF5FC3E  7C04              btst    #0, r4
  FFF5FC40  15                beq.s   loc_FFF5FC45  ; XREF OUT: 0xFFF5FC45:loc_FFF5FC45
  FFF5FC41  FB3A0001          mov.l   #100h, r3
loc_FFF5FC45:
  ; XREF IN: 0xFFF5FC40(Code_Near_Jump)
  FFF5FC45  A90D              mov.l   arg_10[sp], r5
  FFF5FC47  7EA5              push.l  r5
  FFF5FC49  A901              mov.l   4+arg_8[sp], r1
  FFF5FC4B  6622              mov.l   #2, r2
  FFF5FC4D  05319001          bsr.a   sub_FFF78C7E  ; XREF OUT: 0xFFF78C7E:sub_FFF78C7E
  FFF5FC51  6701              rtsd    #1
