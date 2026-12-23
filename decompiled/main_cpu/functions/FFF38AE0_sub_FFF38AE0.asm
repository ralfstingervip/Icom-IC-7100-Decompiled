; ============================================================================
; Function: sub_FFF38AE0
; Address:  0xFFF38AE0 - 0xFFF38AF0 (size=16 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF50ACC (sub_FFF50ACC) [Code_Near_Call]
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF38AE0:
  ; XREF IN: 0xFFF80CDC(Data_Offset)
  FFF38AE0  05EC7F01          bsr.a   sub_FFF50ACC  ; XREF OUT: 0xFFF50ACC:sub_FFF50ACC
  FFF38AE4  FB12DC8AF3FF      mov.l   #sub_FFF38ADC, r1  ; XREF OUT: 0xFFF38ADC:sub_FFF38ADC
  FFF38AEA  3972EA            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF38AED  6611              mov.l   #1, r1
  FFF38AEF  02                rts
