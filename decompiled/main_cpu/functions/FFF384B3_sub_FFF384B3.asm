; ============================================================================
; Function: sub_FFF384B3
; Address:  0xFFF384B3 - 0xFFF384C8 (size=21 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF384B3:
  ; XREF IN: 0xFFF8061C(Data_Offset)
  FFF384B3  7EA6              push.l  r6
  FFF384B5  EF16              mov.l   r1, r6
  FFF384B7  FB127E84F3FF      mov.l   #sub_FFF3847E, r1  ; XREF OUT: 0xFFF3847E:sub_FFF3847E
  FFF384BD  399FF0            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF384C0  F86401            mov.b   #1, [r6]
  FFF384C3  6611              mov.l   #1, r1
  FFF384C5  3F6601            rtsd    #4, r6-r6
