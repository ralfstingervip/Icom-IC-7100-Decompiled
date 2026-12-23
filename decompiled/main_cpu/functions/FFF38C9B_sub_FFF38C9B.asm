; ============================================================================
; Function: sub_FFF38C9B
; Address:  0xFFF38C9B - 0xFFF38CAE (size=19 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Call]
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Jump]
; ============================================================================

sub_FFF38C9B:
  ; XREF IN: 0xFFF38CFA(Data_Offset)
  FFF38C9B  3943E7            bsr.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
  FFF38C9E  6603              mov.l   #0, r3
  FFF38CA0  FB227F8CF3FF      mov.l   #sub_FFF38C7F, r2  ; XREF OUT: 0xFFF38C7F:sub_FFF38C7F
  FFF38CA6  EF34              mov.l   r3, r4
  FFF38CA8  6611              mov.l   #1, r1
  FFF38CAA  04C382FD          bra.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
