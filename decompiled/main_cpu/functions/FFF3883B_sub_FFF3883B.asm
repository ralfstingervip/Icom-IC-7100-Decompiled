; ============================================================================
; Function: sub_FFF3883B
; Address:  0xFFF3883B - 0xFFF38850 (size=21 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF53B7C (sub_FFF53B7C) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Jump]
; ============================================================================

sub_FFF3883B:
  ; XREF IN: 0xFFF38860(Data_Offset)
  FFF3883B  6611              mov.l   #1, r1
  FFF3883D  053FB301          bsr.a   sub_FFF53B7C  ; XREF OUT: 0xFFF53B7C:sub_FFF53B7C
  FFF38841  6101              cmp     #0, r1
  FFF38843  210C              bne.b   loc_FFF3884F  ; XREF OUT: 0xFFF3884F:loc_FFF3884F
  FFF38845  7541A8            mov.l   #-58h, r1
  FFF38848  05A53800          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF3884C  3892EB            bra.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
loc_FFF3884F:
  ; XREF IN: 0xFFF38843(Code_Near_Jump)
  FFF3884F  02                rts
