; ============================================================================
; Function: sub_FFF38434
; Address:  0xFFF38434 - 0xFFF38449 (size=21 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF38434:
  ; XREF IN: 0xFFF805BC(Data_Offset)
  FFF38434  7EA6              push.l  r6
  FFF38436  EF16              mov.l   r1, r6
  FFF38438  FB121F84F3FF      mov.l   #sub_FFF3841F, r1  ; XREF OUT: 0xFFF3841F:sub_FFF3841F
  FFF3843E  391EF1            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF38441  F86401            mov.b   #1, [r6]
  FFF38444  6611              mov.l   #1, r1
  FFF38446  3F6601            rtsd    #4, r6-r6
