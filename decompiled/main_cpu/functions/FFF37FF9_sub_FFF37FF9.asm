; ============================================================================
; Function: sub_FFF37FF9
; Address:  0xFFF37FF9 - 0xFFF38017 (size=30 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF37FF9:
  ; XREF IN: 0xFFF80290(Data_Offset)
  FFF37FF9  FB42AC070000      mov.l   #byte_7AC, r4  ; XREF OUT: 0x000007AC:byte_7AC
  FFF37FFF  B0CD              movu.b  3[r4], r5
  FFF38001  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF38007  CB455E01          mov.b   r5, 15Eh[r4]
  FFF3800B  FB12EA7FF3FF      mov.l   #sub_FFF37FEA, r1  ; XREF OUT: 0xFFF37FEA:sub_FFF37FEA
  FFF38011  394BF5            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF38014  6641              mov.l   #4, r1
  FFF38016  02                rts
