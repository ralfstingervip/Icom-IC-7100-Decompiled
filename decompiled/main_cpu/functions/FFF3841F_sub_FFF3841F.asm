; ============================================================================
; Function: sub_FFF3841F
; Address:  0xFFF3841F - 0xFFF38434 (size=21 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF4CB27 (sub_FFF4CB27) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Jump]
; ============================================================================

sub_FFF3841F:
  ; XREF IN: 0xFFF38438(Data_Offset)
  FFF3841F  05084701          bsr.a   sub_FFF4CB27  ; XREF OUT: 0xFFF4CB27:sub_FFF4CB27
  FFF38423  6101              cmp     #0, r1
  FFF38425  1D                bne.s   loc_FFF3842A  ; XREF OUT: 0xFFF3842A:loc_FFF3842A
  FFF38426  754190            mov.l   #-70h, r1
  FFF38429  0C                bra.s   loc_FFF3842D  ; XREF OUT: 0xFFF3842D:loc_FFF3842D
loc_FFF3842A:
  ; XREF IN: 0xFFF38425(Code_Near_Jump)
  FFF3842A  75418F            mov.l   #-71h, r1
loc_FFF3842D:
  ; XREF IN: 0xFFF38429(Code_Near_Jump)
  FFF3842D  05C03C00          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF38431  38ADEF            bra.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
