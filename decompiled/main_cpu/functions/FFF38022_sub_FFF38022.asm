; ============================================================================
; Function: sub_FFF38022
; Address:  0xFFF38022 - 0xFFF38040 (size=30 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF38022:
  ; XREF IN: 0xFFF802C0(Data_Offset)
  FFF38022  FB42AC070000      mov.l   #byte_7AC, r4  ; XREF OUT: 0x000007AC:byte_7AC
  FFF38028  B0CD              movu.b  3[r4], r5
  FFF3802A  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF38030  CB455F01          mov.b   r5, 15Fh[r4]
  FFF38034  FB123A74F3FF      mov.l   #sub_FFF3743A, r1  ; XREF OUT: 0xFFF3743A:sub_FFF3743A
  FFF3803A  3922F5            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF3803D  6641              mov.l   #4, r1
  FFF3803F  02                rts
