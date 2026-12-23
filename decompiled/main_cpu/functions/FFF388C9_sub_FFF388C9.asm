; ============================================================================
; Function: sub_FFF388C9
; Address:  0xFFF388C9 - 0xFFF388D9 (size=16 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF53958 (sub_FFF53958) [Code_Near_Call]
; ============================================================================

sub_FFF388C9:
  ; XREF IN: 0xFFF388DB(Data_Offset)
  FFF388C9  7EA6              push.l  r6
  FFF388CB  EF16              mov.l   r1, r6
  FFF388CD  058BB001          bsr.a   sub_FFF53958  ; XREF OUT: 0xFFF53958:sub_FFF53958
  FFF388D1  F86403            mov.b   #3, [r6]
  FFF388D4  6621              mov.l   #2, r1
  FFF388D6  3F6601            rtsd    #4, r6-r6
