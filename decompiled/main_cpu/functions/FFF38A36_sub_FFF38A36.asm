; ============================================================================
; Function: sub_FFF38A36
; Address:  0xFFF38A36 - 0xFFF38A4B (size=21 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF38A36:
  ; XREF IN: 0xFFF80C1C(Data_Offset)
  FFF38A36  7EA6              push.l  r6
  FFF38A38  EF16              mov.l   r1, r6
  FFF38A3A  FB122C8AF3FF      mov.l   #sub_FFF38A2C, r1  ; XREF OUT: 0xFFF38A2C:sub_FFF38A2C
  FFF38A40  391CEB            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF38A43  F86401            mov.b   #1, [r6]
  FFF38A46  6611              mov.l   #1, r1
  FFF38A48  3F6601            rtsd    #4, r6-r6
