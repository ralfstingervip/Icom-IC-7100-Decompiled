; ============================================================================
; Function: sub_FFF3860D
; Address:  0xFFF3860D - 0xFFF38620 (size=19 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Call]
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Jump]
; ============================================================================

sub_FFF3860D:
  ; XREF IN: 0xFFF38633(Data_Offset)
  FFF3860D  39D1ED            bsr.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
  FFF38610  6603              mov.l   #0, r3
  FFF38612  FB22EF85F3FF      mov.l   #sub_FFF385EF, r2  ; XREF OUT: 0xFFF385EF:sub_FFF385EF
  FFF38618  EF34              mov.l   r3, r4
  FFF3861A  6641              mov.l   #4, r1
  FFF3861C  045189FD          bra.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
