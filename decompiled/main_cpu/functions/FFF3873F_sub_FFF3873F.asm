; ============================================================================
; Function: sub_FFF3873F
; Address:  0xFFF3873F - 0xFFF38754 (size=21 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF3873F:
  ; XREF IN: 0xFFF808BC(Data_Offset)
  FFF3873F  7EA6              push.l  r6
  FFF38741  EF16              mov.l   r1, r6
  FFF38743  FB122587F3FF      mov.l   #sub_FFF38725, r1  ; XREF OUT: 0xFFF38725:sub_FFF38725
  FFF38749  3913EE            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF3874C  F86401            mov.b   #1, [r6]
  FFF3874F  6611              mov.l   #1, r1
  FFF38751  3F6601            rtsd    #4, r6-r6
