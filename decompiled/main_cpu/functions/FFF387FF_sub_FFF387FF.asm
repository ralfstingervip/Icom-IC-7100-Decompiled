; ============================================================================
; Function: sub_FFF387FF
; Address:  0xFFF387FF - 0xFFF38814 (size=21 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF387FF:
  ; XREF IN: 0xFFF8097C(Data_Offset)
  FFF387FF  7EA6              push.l  r6
  FFF38801  EF16              mov.l   r1, r6
  FFF38803  FB12EC87F3FF      mov.l   #sub_FFF387EC, r1  ; XREF OUT: 0xFFF387EC:sub_FFF387EC
  FFF38809  3953ED            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF3880C  F86401            mov.b   #1, [r6]
  FFF3880F  6611              mov.l   #1, r1
  FFF38811  3F6601            rtsd    #4, r6-r6
