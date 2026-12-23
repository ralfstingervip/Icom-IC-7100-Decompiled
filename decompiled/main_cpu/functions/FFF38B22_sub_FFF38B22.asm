; ============================================================================
; Function: sub_FFF38B22
; Address:  0xFFF38B22 - 0xFFF38B48 (size=38 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF5329A (sub_FFF5329A) [Code_Near_Call]
;   -> 0xFFF532AD (sub_FFF532AD) [Code_Near_Call]
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF38B22:
  ; XREF IN: 0xFFF80D6C(Data_Offset)
  FFF38B22  7EA6              push.l  r6
  FFF38B24  EF16              mov.l   r1, r6
  FFF38B26  0574A701          bsr.a   sub_FFF5329A  ; XREF OUT: 0xFFF5329A:sub_FFF5329A
  FFF38B2A  6101              cmp     #0, r1
  FFF38B2C  16                beq.s   loc_FFF38B32  ; XREF OUT: 0xFFF38B32:loc_FFF38B32
  FFF38B2D  F86400            mov.b   #0, [r6]
  FFF38B30  2E13              bra.b   loc_FFF38B43  ; XREF OUT: 0xFFF38B43:loc_FFF38B43
loc_FFF38B32:
  ; XREF IN: 0xFFF38B2C(Code_Near_Jump)
  FFF38B32  6601              mov.l   #0, r1
  FFF38B34  0579A701          bsr.a   sub_FFF532AD  ; XREF OUT: 0xFFF532AD:sub_FFF532AD
  FFF38B38  C361              mov.b   r1, [r6]
  FFF38B3A  FB121C8BF3FF      mov.l   #sub_FFF38B1C, r1  ; XREF OUT: 0xFFF38B1C:sub_FFF38B1C
  FFF38B40  391CEA            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
loc_FFF38B43:
  ; XREF IN: 0xFFF38B30(Code_Near_Jump)
  FFF38B43  6611              mov.l   #1, r1
  FFF38B45  3F6601            rtsd    #4, r6-r6
