; ============================================================================
; Function: sub_FFF38969
; Address:  0xFFF38969 - 0xFFF3897E (size=21 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF38969:
  ; XREF IN: 0xFFF80AFC(Data_Offset)
  FFF38969  7EA6              push.l  r6
  FFF3896B  EF16              mov.l   r1, r6
  FFF3896D  FB125F89F3FF      mov.l   #sub_FFF3895F, r1  ; XREF OUT: 0xFFF3895F:sub_FFF3895F
  FFF38973  39E9EB            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF38976  F86401            mov.b   #1, [r6]
  FFF38979  6611              mov.l   #1, r1
  FFF3897B  3F6601            rtsd    #4, r6-r6
