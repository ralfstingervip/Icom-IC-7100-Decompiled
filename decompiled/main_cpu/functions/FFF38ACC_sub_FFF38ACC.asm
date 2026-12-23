; ============================================================================
; Function: sub_FFF38ACC
; Address:  0xFFF38ACC - 0xFFF38ADC (size=16 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF50BFB (sub_FFF50BFB) [Code_Near_Call]
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF38ACC:
  ; XREF IN: 0xFFF80D0C(Data_Offset)
  FFF38ACC  052F8101          bsr.a   sub_FFF50BFB  ; XREF OUT: 0xFFF50BFB:sub_FFF50BFB
  FFF38AD0  FB12C88AF3FF      mov.l   #sub_FFF38AC8, r1  ; XREF OUT: 0xFFF38AC8:sub_FFF38AC8
  FFF38AD6  3986EA            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF38AD9  6611              mov.l   #1, r1
  FFF38ADB  02                rts
