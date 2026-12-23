; ============================================================================
; Function: sub_FFF4F71E
; Address:  0xFFF4F71E - 0xFFF4F744 (size=38 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF50B06 (sub_FFF50ACC) [Code_Near_Call]
;   <- 0xFFF50C47 (sub_FFF50BFB) [Code_Near_Call]
;   <- 0xFFF5662A (sub_FFF565B0) [Code_Near_Call]
; ============================================================================

sub_FFF4F71E:
  ; XREF IN: 0xFFF50B06(Code_Near_Call), 0xFFF50C47(Code_Near_Call), 0xFFF5662A(Code_Near_Call)
  FFF4F71E  FB52303E0000      mov.l   #byte_3E30, r5  ; XREF OUT: 0x00003E30:byte_3E30
  FFF4F724  F057              bset    #7, [r5].b
  FFF4F726  FB52383E0000      mov.l   #byte_3E38, r5  ; XREF OUT: 0x00003E38:byte_3E38
  FFF4F72C  F057              bset    #7, [r5].b
  FFF4F72E  FB423C3E0000      mov.l   #byte_3E3C, r4  ; XREF OUT: 0x00003E3C:byte_3E3C
  FFF4F734  EF12              mov.l   r1, r2
  FFF4F736  F84400            mov.b   #0, [r4]
  FFF4F739  FB129DE80000      mov.l   #byte_E89D, r1  ; XREF OUT: 0x0000E89D:byte_E89D
  FFF4F73F  6683              mov.l   #8, r3
  FFF4F741  7F8F              smovf
  FFF4F743  02                rts
