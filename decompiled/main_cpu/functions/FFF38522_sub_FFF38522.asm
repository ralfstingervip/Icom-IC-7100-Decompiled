; ============================================================================
; Function: sub_FFF38522
; Address:  0xFFF38522 - 0xFFF38548 (size=38 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF4C401 (sub_FFF4C401) [Code_Near_Call]
;   -> 0xFFF4C433 (sub_FFF4C433) [Code_Near_Call]
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF38522:
  ; XREF IN: 0xFFF806AC(Data_Offset)
  FFF38522  7EA6              push.l  r6
  FFF38524  EF16              mov.l   r1, r6
  FFF38526  05DB3E01          bsr.a   sub_FFF4C401  ; XREF OUT: 0xFFF4C401:sub_FFF4C401
  FFF3852A  6101              cmp     #0, r1
  FFF3852C  16                beq.s   loc_FFF38532  ; XREF OUT: 0xFFF38532:loc_FFF38532
  FFF3852D  F86400            mov.b   #0, [r6]
  FFF38530  2E13              bra.b   loc_FFF38543  ; XREF OUT: 0xFFF38543:loc_FFF38543
loc_FFF38532:
  ; XREF IN: 0xFFF3852C(Code_Near_Jump)
  FFF38532  6601              mov.l   #0, r1
  FFF38534  05FF3E01          bsr.a   sub_FFF4C433  ; XREF OUT: 0xFFF4C433:sub_FFF4C433
  FFF38538  C361              mov.b   r1, [r6]
  FFF3853A  FB121C85F3FF      mov.l   #sub_FFF3851C, r1  ; XREF OUT: 0xFFF3851C:sub_FFF3851C
  FFF38540  391CF0            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
loc_FFF38543:
  ; XREF IN: 0xFFF38530(Code_Near_Jump)
  FFF38543  6611              mov.l   #1, r1
  FFF38545  3F6601            rtsd    #4, r6-r6
