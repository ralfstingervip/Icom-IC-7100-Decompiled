; ============================================================================
; Function: sub_FFF5038E
; Address:  0xFFF5038E - 0xFFF503AE (size=32 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF50400 (sub_FFF504F8) [Code_Near_Call]
; ============================================================================

sub_FFF5038E:
  ; XREF IN: 0xFFF50400(Code_Near_Call)
  FFF5038E  FB32D0E70000      mov.l   #byte_E7D0, r3  ; XREF OUT: 0x0000E7D0:byte_E7D0
  FFF50394  5834              movu.b  [r3], r4
  FFF50396  B03D              movu.b  1[r3], r5
  FFF50398  FF0354            sub     r5, r4, r3
  FFF5039B  4754              cmp     r5, r4
  FFF5039D  2905              blt.b   loc_FFF503A2  ; XREF OUT: 0xFFF503A2:loc_FFF503A2
  FFF5039F  EF35              mov.l   r3, r5
  FFF503A1  0D                bra.s   loc_FFF503A6  ; XREF OUT: 0xFFF503A6:loc_FFF503A6
loc_FFF503A2:
  ; XREF IN: 0xFFF5039D(Code_Near_Jump)
  FFF503A2  7235C800          add     #0C8h, r3, r5
loc_FFF503A6:
  ; XREF IN: 0xFFF503A1(Code_Near_Jump)
  FFF503A6  7544C8            mov.l   #-38h, r4
  FFF503A9  4354              sub     r5, r4
  FFF503AB  5B41              movu.b  r4, r1
  FFF503AD  02                rts
