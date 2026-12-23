; ============================================================================
; Function: sub_FFF38725
; Address:  0xFFF38725 - 0xFFF3873F (size=26 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Jump]
; ============================================================================

sub_FFF38725:
  ; XREF IN: 0xFFF38743(Data_Offset)
  FFF38725  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3872B  B94D              movu.w  0Ah[r4], r5
  FFF3872D  75557C            cmp     #7Ch, r5 ; '|'
  FFF38730  1D                bne.s   loc_FFF38735  ; XREF OUT: 0xFFF38735:loc_FFF38735
  FFF38731  053E3800          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
loc_FFF38735:
  ; XREF IN: 0xFFF38730(Code_Near_Jump)
  FFF38735  75417E            mov.l   #7Eh, r1 ; '~'
  FFF38738  05B53900          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF3873C  38A2EC            bra.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
