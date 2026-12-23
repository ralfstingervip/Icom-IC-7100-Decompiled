; ============================================================================
; Function: sub_FFF20C84
; Address:  0xFFF20C84 - 0xFFF20C9D (size=25 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF20C84:
  ; XREF IN: 0xFFF20C12(Data_Offset)
  FFF20C84  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF20C8A  B94D              movu.w  0Ah[r4], r5
  FFF20C8C  6145              cmp     #4, r5
  FFF20C8E  1E                bne.s   loc_FFF20C94  ; XREF OUT: 0xFFF20C94:loc_FFF20C94
  FFF20C8F  05E0B201          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF20C93  0F                bra.s   loc_FFF20C9A  ; XREF OUT: 0xFFF20C9A:loc_FFF20C9A
loc_FFF20C94:
  ; XREF IN: 0xFFF20C8E(Code_Near_Jump)
  FFF20C94  6641              mov.l   #4, r1
  FFF20C96  0557B401          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
loc_FFF20C9A:
  ; XREF IN: 0xFFF20C93(Code_Near_Jump)
  FFF20C9A  6641              mov.l   #4, r1
  FFF20C9C  02                rts
