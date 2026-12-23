; ============================================================================
; Function: sub_FFF20B63
; Address:  0xFFF20B63 - 0xFFF20B71 (size=14 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF20E56 (sub_FFF20E56) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF20B63:
  ; XREF IN: 0xFFF20AF6(Data_Offset), 0xFFF20B30(Data_Offset)
  FFF20B63  6611              mov.l   #1, r1
  FFF20B65  39F102            bsr.w   sub_FFF20E56  ; XREF OUT: 0xFFF20E56:sub_FFF20E56
  FFF20B68  6651              mov.l   #5, r1
  FFF20B6A  0583B501          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF20B6E  6641              mov.l   #4, r1
  FFF20B70  02                rts
