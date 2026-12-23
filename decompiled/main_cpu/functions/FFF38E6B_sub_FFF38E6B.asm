; ============================================================================
; Function: sub_FFF38E6B
; Address:  0xFFF38E6B - 0xFFF38E7A (size=15 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF38E6B:
  ; XREF IN: 0xFFF813FC(Data_Offset)
  FFF38E6B  F81403            mov.b   #3, [r1]
  FFF38E6E  FB12648EF3FF      mov.l   #sub_FFF38E64, r1  ; XREF OUT: 0xFFF38E64:sub_FFF38E64
  FFF38E74  39E8E6            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF38E77  6611              mov.l   #1, r1
  FFF38E79  02                rts
