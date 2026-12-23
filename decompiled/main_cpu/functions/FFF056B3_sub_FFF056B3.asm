; ============================================================================
; Function: sub_FFF056B3
; Address:  0xFFF056B3 - 0xFFF056C2 (size=15 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3EE6E (sub_FFF3EDF6) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF054C2 (sub_FFF054C2) [Code_Near_Call]
;   -> 0xFFF05691 (sub_FFF05691) [Code_Near_Call]
; ============================================================================

sub_FFF056B3:
  ; XREF IN: 0xFFF3EE6E(Code_Near_Call)
  FFF056B3  390FFE            bsr.w   sub_FFF054C2  ; XREF OUT: 0xFFF054C2:sub_FFF054C2
  FFF056B6  39DBFF            bsr.w   sub_FFF05691  ; XREF OUT: 0xFFF05691:sub_FFF05691
  FFF056B9  FB52BE890000      mov.l   #byte_89BE, r5  ; XREF OUT: 0x000089BE:byte_89BE
  FFF056BF  C351              mov.b   r1, [r5]
  FFF056C1  02                rts
