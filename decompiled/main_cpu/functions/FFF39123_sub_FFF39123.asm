; ============================================================================
; Function: sub_FFF39123
; Address:  0xFFF39123 - 0xFFF3912D (size=10 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Jump]
; ============================================================================

sub_FFF39123:
  ; XREF IN: 0xFFF39131(Data_Offset)
  FFF39123  39BBE2            bsr.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
  FFF39126  754181            mov.l   #-7Fh, r1
  FFF39129  04C42F00          bra.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
