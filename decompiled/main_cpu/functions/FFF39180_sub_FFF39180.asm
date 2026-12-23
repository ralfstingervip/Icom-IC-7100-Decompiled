; ============================================================================
; Function: sub_FFF39180
; Address:  0xFFF39180 - 0xFFF3919A (size=26 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF6BE69 (sub_FFF6BE69) [Code_Near_Call]
; ============================================================================

sub_FFF39180:
  ; XREF IN: 0xFFF391A7(Data_Offset)
  FFF39180  6E67              pushm   r6-r7
  FFF39182  F81400            mov.b   #0, [r1]
  FFF39185  EF17              mov.l   r1, r7
  FFF39187  05E22C03          bsr.a   sub_FFF6BE69  ; XREF OUT: 0xFFF6BE69:sub_FFF6BE69
  FFF3918B  6606              mov.l   #0, r6
  FFF3918D  6101              cmp     #0, r1
  FFF3918F  16                beq.s   loc_FFF39195  ; XREF OUT: 0xFFF39195:loc_FFF39195
  FFF39190  F87403            mov.b   #3, [r7]
  FFF39193  6626              mov.l   #2, r6
loc_FFF39195:
  ; XREF IN: 0xFFF3918F(Code_Near_Jump)
  FFF39195  EF61              mov.l   r6, r1
  FFF39197  3F6702            rtsd    #8, r6-r7
