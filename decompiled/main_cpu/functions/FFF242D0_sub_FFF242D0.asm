; ============================================================================
; Function: sub_FFF242D0
; Address:  0xFFF242D0 - 0xFFF242F0 (size=32 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF2428F (sub_FFF2428F) [Code_Near_Call]
; ============================================================================

sub_FFF242D0:
  ; XREF IN: 0xFFF7F9FC(Data_Offset)
  FFF242D0  7EA6              push.l  r6
  FFF242D2  6601              mov.l   #0, r1
  FFF242D4  39BBFF            bsr.w   sub_FFF2428F  ; XREF OUT: 0xFFF2428F:sub_FFF2428F
  FFF242D7  6626              mov.l   #2, r6
  FFF242D9  6101              cmp     #0, r1
  FFF242DB  13                beq.s   loc_FFF242DE  ; XREF OUT: 0xFFF242DE:loc_FFF242DE
  FFF242DC  6616              mov.l   #1, r6
loc_FFF242DE:
  ; XREF IN: 0xFFF242DB(Code_Near_Jump)
  FFF242DE  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF242E4  EF61              mov.l   r6, r1
  FFF242E6  F456              btst    #6, [r5].b
  FFF242E8  13                beq.s   loc_FFF242EB  ; XREF OUT: 0xFFF242EB:loc_FFF242EB
  FFF242E9  6601              mov.l   #0, r1
loc_FFF242EB:
  ; XREF IN: 0xFFF242E8(Code_Near_Jump)
  FFF242EB  5B11              movu.b  r1, r1
  FFF242ED  3F6601            rtsd    #4, r6-r6
