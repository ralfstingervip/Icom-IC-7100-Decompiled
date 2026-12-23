; ============================================================================
; Function: sub_FFF23F53
; Address:  0xFFF23F53 - 0xFFF23F5B (size=8 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF15D58 (sub_FFF15D58) [Code_Near_Call]
;   -> 0xFFF23F4F (sub_FFF23F4F) [Code_Near_Jump]
; ============================================================================

sub_FFF23F53:
  ; XREF IN: 0xFFF23F7F(Data_Offset)
  FFF23F53  6611              mov.l   #1, r1
  FFF23F55  05031EFF          bsr.a   sub_FFF15D58  ; XREF OUT: 0xFFF15D58:sub_FFF15D58
  FFF23F59  2EF6              bra.b   sub_FFF23F4F  ; XREF OUT: 0xFFF23F4F:sub_FFF23F4F
