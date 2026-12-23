; ============================================================================
; Function: sub_FFF25BF3
; Address:  0xFFF25BF3 - 0xFFF25C17 (size=36 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF26625 (sub_FFF2652E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF21456 (sub_FFF21456) [Code_Near_Call]
; ============================================================================

sub_FFF25BF3:
  ; XREF IN: 0xFFF26625(Code_Near_Call)
  FFF25BF3  0563B8FF          bsr.a   sub_FFF21456  ; XREF OUT: 0xFFF21456:sub_FFF21456
  FFF25BF7  FB42F1B6F9FF      mov.l   #unk_FFF9B6F1, r4  ; XREF OUT: 0xFFF9B6F1:unk_FFF9B6F1
  FFF25BFD  FEC145            movu.b  [r1, r4], r5
  FFF25C00  FB32F0B10000      mov.l   #byte_B1F0, r3  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF25C06  593431            movu.b  31h[r3], r4
  FFF25C09  6435              and     #3, r5
  FFF25C0B  7624E700          and     #0E7h, r4
  FFF25C0F  6C35              shll    #3, r5
  FFF25C11  5754              or      r5, r4
  FFF25C13  C73431            mov.b   r4, 31h[r3]
  FFF25C16  02                rts
