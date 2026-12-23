; ============================================================================
; Function: sub_FFF37B45
; Address:  0xFFF37B45 - 0xFFF37B54 (size=15 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF566CA (sub_FFF566CA) [Code_Near_Jump]
; ============================================================================

sub_FFF37B45:
  ; XREF IN: 0xFFF7FFC8(Data_Offset)
  FFF37B45  FB4254B6F9FF      mov.l   #unk_FFF9B654, r4  ; XREF OUT: 0xFFF9B654:unk_FFF9B654
  FFF37B4B  5B15              movu.b  r1, r5
  FFF37B4D  FEC541            movu.b  [r5, r4], r1
  FFF37B50  047AEB01          bra.a   sub_FFF566CA  ; XREF OUT: 0xFFF566CA:sub_FFF566CA
