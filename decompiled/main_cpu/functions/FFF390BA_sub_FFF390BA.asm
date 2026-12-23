; ============================================================================
; Function: sub_FFF390BA
; Address:  0xFFF390BA - 0xFFF390C4 (size=10 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Jump]
; ============================================================================

sub_FFF390BA:
  ; XREF IN: 0xFFF390C8(Data_Offset)
  FFF390BA  3924E3            bsr.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
  FFF390BD  754182            mov.l   #-7Eh, r1
  FFF390C0  042D3000          bra.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
