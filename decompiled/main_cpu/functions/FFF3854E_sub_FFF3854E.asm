; ============================================================================
; Function: sub_FFF3854E
; Address:  0xFFF3854E - 0xFFF38574 (size=38 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF4C401 (sub_FFF4C401) [Code_Near_Call]
;   -> 0xFFF4C53A (sub_FFF4C53A) [Code_Near_Call]
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF3854E:
  ; XREF IN: 0xFFF806DC(Data_Offset)
  FFF3854E  7EA6              push.l  r6
  FFF38550  EF16              mov.l   r1, r6
  FFF38552  05AF3E01          bsr.a   sub_FFF4C401  ; XREF OUT: 0xFFF4C401:sub_FFF4C401
  FFF38556  6101              cmp     #0, r1
  FFF38558  16                beq.s   loc_FFF3855E  ; XREF OUT: 0xFFF3855E:loc_FFF3855E
  FFF38559  F86400            mov.b   #0, [r6]
  FFF3855C  2E13              bra.b   loc_FFF3856F  ; XREF OUT: 0xFFF3856F:loc_FFF3856F
loc_FFF3855E:
  ; XREF IN: 0xFFF38558(Code_Near_Jump)
  FFF3855E  6601              mov.l   #0, r1
  FFF38560  05DA3F01          bsr.a   sub_FFF4C53A  ; XREF OUT: 0xFFF4C53A:sub_FFF4C53A
  FFF38564  C361              mov.b   r1, [r6]
  FFF38566  FB124885F3FF      mov.l   #sub_FFF38548, r1  ; XREF OUT: 0xFFF38548:sub_FFF38548
  FFF3856C  39F0EF            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
loc_FFF3856F:
  ; XREF IN: 0xFFF3855C(Code_Near_Jump)
  FFF3856F  6611              mov.l   #1, r1
  FFF38571  3F6601            rtsd    #4, r6-r6
