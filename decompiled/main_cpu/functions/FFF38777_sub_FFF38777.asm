; ============================================================================
; Function: sub_FFF38777
; Address:  0xFFF38777 - 0xFFF3878C (size=21 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF38777:
  ; XREF IN: 0xFFF808EC(Data_Offset)
  FFF38777  7EA6              push.l  r6
  FFF38779  EF16              mov.l   r1, r6
  FFF3877B  FB126487F3FF      mov.l   #sub_FFF38764, r1  ; XREF OUT: 0xFFF38764:sub_FFF38764
  FFF38781  39DBED            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF38784  F86401            mov.b   #1, [r6]
  FFF38787  6611              mov.l   #1, r1
  FFF38789  3F6601            rtsd    #4, r6-r6
