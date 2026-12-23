; ============================================================================
; Function: sub_FFF2C9FF
; Address:  0xFFF2C9FF - 0xFFF2CA1E (size=31 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1FAD1 (sub_FFF1FA91) [Code_Near_Call]
;   <- 0xFFF2BFF6 (sub_FFF2BEFF) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF4B21E (sub_FFF4B21E) [Code_Near_Call]
;   -> 0xFFF2C9ED (sub_FFF2C9ED) [Code_Near_Call]
; ============================================================================

sub_FFF2C9FF:
  ; XREF IN: 0xFFF1FAD1(Code_Near_Call), 0xFFF2BFF6(Code_Near_Call)
  FFF2C9FF  7EA6              push.l  r6
  FFF2CA01  EF16              mov.l   r1, r6
  FFF2CA03  FB1254B10000      mov.l   #byte_B154, r1  ; XREF OUT: 0x0000B154:byte_B154
  FFF2CA09  0515E801          bsr.a   sub_FFF4B21E  ; XREF OUT: 0xFFF4B21E:sub_FFF4B21E
  FFF2CA0D  5B65              movu.b  r6, r5
  FFF2CA0F  4715              cmp     r1, r5
  FFF2CA11  12                beq.s   loc_FFF2CA1B  ; XREF OUT: 0xFFF2CA1B:loc_FFF2CA1B
  FFF2CA12  FB1254B10000      mov.l   #byte_B154, r1  ; XREF OUT: 0x0000B154:byte_B154
  FFF2CA18  39D5FF            bsr.w   sub_FFF2C9ED  ; XREF OUT: 0xFFF2C9ED:sub_FFF2C9ED
loc_FFF2CA1B:
  ; XREF IN: 0xFFF2CA11(Code_Near_Jump)
  FFF2CA1B  3F6601            rtsd    #4, r6-r6
