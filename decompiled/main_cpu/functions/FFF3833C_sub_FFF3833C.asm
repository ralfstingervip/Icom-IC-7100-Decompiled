; ============================================================================
; Function: sub_FFF3833C
; Address:  0xFFF3833C - 0xFFF38346 (size=10 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Jump]
; ============================================================================

sub_FFF3833C:
  ; XREF IN: 0xFFF3834A(Data_Offset)
  FFF3833C  754177            mov.l   #77h, r1 ; 'w'
  FFF3833F  05AE3D00          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF38343  389BF0            bra.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
