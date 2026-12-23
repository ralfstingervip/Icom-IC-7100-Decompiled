; ============================================================================
; Function: sub_FFF38D6A
; Address:  0xFFF38D6A - 0xFFF38D7D (size=19 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Call]
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Jump]
; ============================================================================

sub_FFF38D6A:
  ; XREF IN: 0xFFF38D81(Data_Offset)
  FFF38D6A  3974E6            bsr.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
  FFF38D6D  6603              mov.l   #0, r3
  FFF38D6F  FB225A8DF3FF      mov.l   #sub_FFF38D5A, r2  ; XREF OUT: 0xFFF38D5A:sub_FFF38D5A
  FFF38D75  EF34              mov.l   r3, r4
  FFF38D77  6611              mov.l   #1, r1
  FFF38D79  04F481FD          bra.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
