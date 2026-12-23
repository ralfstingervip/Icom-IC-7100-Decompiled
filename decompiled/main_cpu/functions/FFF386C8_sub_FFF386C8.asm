; ============================================================================
; Function: sub_FFF386C8
; Address:  0xFFF386C8 - 0xFFF386EA (size=34 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF550BC (sub_FFF550BC) [Code_Near_Call]
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF386C8:
  ; XREF IN: 0xFFF8082C(Data_Offset)
  FFF386C8  7EA6              push.l  r6
  FFF386CA  EF16              mov.l   r1, r6
  FFF386CC  6601              mov.l   #0, r1
  FFF386CE  05EEC901          bsr.a   sub_FFF550BC  ; XREF OUT: 0xFFF550BC:sub_FFF550BC
  FFF386D2  6101              cmp     #0, r1
  FFF386D4  1D                bne.s   loc_FFF386D9  ; XREF OUT: 0xFFF386D9:loc_FFF386D9
  FFF386D5  F86401            mov.b   #1, [r6]
  FFF386D8  0C                bra.s   loc_FFF386DC  ; XREF OUT: 0xFFF386DC:loc_FFF386DC
loc_FFF386D9:
  ; XREF IN: 0xFFF386D4(Code_Near_Jump)
  FFF386D9  F86402            mov.b   #2, [r6]
loc_FFF386DC:
  ; XREF IN: 0xFFF386D8(Code_Near_Jump)
  FFF386DC  FB12B386F3FF      mov.l   #sub_FFF386B3, r1  ; XREF OUT: 0xFFF386B3:sub_FFF386B3
  FFF386E2  397AEE            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF386E5  6611              mov.l   #1, r1
  FFF386E7  3F6601            rtsd    #4, r6-r6
