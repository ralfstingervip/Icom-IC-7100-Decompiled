; ============================================================================
; Function: sub_FFF384E4
; Address:  0xFFF384E4 - 0xFFF384F4 (size=16 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF4C0BF (sub_FFF4C0BF) [Code_Near_Call]
; ============================================================================

sub_FFF384E4:
  ; XREF IN: 0xFFF384F9(Data_Offset)
  FFF384E4  7EA6              push.l  r6
  FFF384E6  EF16              mov.l   r1, r6
  FFF384E8  05D73B01          bsr.a   sub_FFF4C0BF  ; XREF OUT: 0xFFF4C0BF:sub_FFF4C0BF
  FFF384EC  F86403            mov.b   #3, [r6]
  FFF384EF  6621              mov.l   #2, r1
  FFF384F1  3F6601            rtsd    #4, r6-r6
