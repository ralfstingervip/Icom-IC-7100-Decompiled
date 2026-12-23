; ============================================================================
; Function: sub_FFF38107
; Address:  0xFFF38107 - 0xFFF38113 (size=12 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF38107:
  ; XREF IN: 0xFFF802F0(Data_Offset)
  FFF38107  FB12FB80F3FF      mov.l   #sub_FFF380FB, r1  ; XREF OUT: 0xFFF380FB:sub_FFF380FB
  FFF3810D  394FF4            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF38110  6631              mov.l   #3, r1
  FFF38112  02                rts
