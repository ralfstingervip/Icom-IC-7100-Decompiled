; ============================================================================
; Function: sub_FFF3840A
; Address:  0xFFF3840A - 0xFFF3841F (size=21 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF3840A:
  ; XREF IN: 0xFFF8049C(Data_Offset)
  FFF3840A  7EA6              push.l  r6
  FFF3840C  EF16              mov.l   r1, r6
  FFF3840E  FB12DE83F3FF      mov.l   #sub_FFF383DE, r1  ; XREF OUT: 0xFFF383DE:sub_FFF383DE
  FFF38414  3948F1            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF38417  F86401            mov.b   #1, [r6]
  FFF3841A  6611              mov.l   #1, r1
  FFF3841C  3F6601            rtsd    #4, r6-r6
