; ============================================================================
; Function: sub_FFF384CF
; Address:  0xFFF384CF - 0xFFF384E4 (size=21 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF384CF:
  ; XREF IN: 0xFFF8064C(Data_Offset)
  FFF384CF  7EA6              push.l  r6
  FFF384D1  EF16              mov.l   r1, r6
  FFF384D3  FB12C884F3FF      mov.l   #sub_FFF384C8, r1  ; XREF OUT: 0xFFF384C8:sub_FFF384C8
  FFF384D9  3983F0            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF384DC  F86401            mov.b   #1, [r6]
  FFF384DF  6611              mov.l   #1, r1
  FFF384E1  3F6601            rtsd    #4, r6-r6
