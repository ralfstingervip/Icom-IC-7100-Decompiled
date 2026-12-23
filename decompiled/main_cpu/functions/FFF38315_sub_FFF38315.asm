; ============================================================================
; Function: sub_FFF38315
; Address:  0xFFF38315 - 0xFFF38327 (size=18 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Jump]
; ============================================================================

sub_FFF38315:
  ; XREF IN: 0xFFF3832B(Data_Offset)
  FFF38315  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3831B  B94D              movu.w  0Ah[r4], r5
  FFF3831D  6185              cmp     #8, r5
  FFF3831F  1D                bne.s   loc_FFF38324  ; XREF OUT: 0xFFF38324:loc_FFF38324
  FFF38320  054F3C00          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
loc_FFF38324:
  ; XREF IN: 0xFFF3831F(Code_Near_Jump)
  FFF38324  38BAF0            bra.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
