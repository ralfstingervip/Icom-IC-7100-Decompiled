; ============================================================================
; Function: sub_FFF0B9A2
; Address:  0xFFF0B9A2 - 0xFFF0B9B2 (size=16 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF2165E (sub_FFF2165E) [Code_Near_Call]
; ============================================================================

sub_FFF0B9A2:
  ; XREF IN: 0xFFF7DD48(Data_Offset)
  FFF0B9A2  7EA6              push.l  r6
  FFF0B9A4  EF16              mov.l   r1, r6
  FFF0B9A6  05B85C01          bsr.a   sub_FFF2165E  ; XREF OUT: 0xFFF2165E:sub_FFF2165E
  FFF0B9AA  C361              mov.b   r1, [r6]
  FFF0B9AC  716101            add     #1, r6, r1
  FFF0B9AF  3F6601            rtsd    #4, r6-r6
