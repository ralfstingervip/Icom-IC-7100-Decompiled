; ============================================================================
; Function: sub_FFF5FF2E
; Address:  0xFFF5FF2E - 0xFFF5FF45 (size=23 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF78A9E (sub_FFF78A9E) [Code_Near_Call]
; ============================================================================

sub_FFF5FF2E:
  ; XREF IN: 0xFFF876C8(Data_Offset)
  FFF5FF2E  A90C              mov.l   arg_10[sp], r4
  FFF5FF30  A889              mov.l   arg_8[sp], r1
  FFF5FF32  FB3A0001          mov.l   #100h, r3
  FFF5FF36  6602              mov.l   #0, r2
  FFF5FF38  05668B01          bsr.a   sub_FFF78A9E  ; XREF OUT: 0xFFF78A9E:sub_FFF78A9E
  FFF5FF3C  A905              mov.l   arg_C[sp], r5
  FFF5FF3E  E351              mov.l   r1, [r5]
  FFF5FF40  FD745100          min     #0, r1
  FFF5FF44  02                rts
