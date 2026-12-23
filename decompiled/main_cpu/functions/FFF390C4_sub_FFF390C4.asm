; ============================================================================
; Function: sub_FFF390C4
; Address:  0xFFF390C4 - 0xFFF390D9 (size=21 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF390C4:
  ; XREF IN: 0xFFF815AC(Data_Offset)
  FFF390C4  7EA6              push.l  r6
  FFF390C6  EF16              mov.l   r1, r6
  FFF390C8  FB12BA90F3FF      mov.l   #sub_FFF390BA, r1  ; XREF OUT: 0xFFF390BA:sub_FFF390BA
  FFF390CE  398EE4            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF390D1  F86401            mov.b   #1, [r6]
  FFF390D4  6611              mov.l   #1, r1
  FFF390D6  3F6601            rtsd    #4, r6-r6
