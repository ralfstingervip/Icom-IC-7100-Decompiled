; ============================================================================
; Function: sub_FFF387D7
; Address:  0xFFF387D7 - 0xFFF387EC (size=21 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF387D7:
  ; XREF IN: 0xFFF8094C(Data_Offset)
  FFF387D7  7EA6              push.l  r6
  FFF387D9  EF16              mov.l   r1, r6
  FFF387DB  FB12C487F3FF      mov.l   #sub_FFF387C4, r1  ; XREF OUT: 0xFFF387C4:sub_FFF387C4
  FFF387E1  397BED            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF387E4  F86401            mov.b   #1, [r6]
  FFF387E7  6611              mov.l   #1, r1
  FFF387E9  3F6601            rtsd    #4, r6-r6
