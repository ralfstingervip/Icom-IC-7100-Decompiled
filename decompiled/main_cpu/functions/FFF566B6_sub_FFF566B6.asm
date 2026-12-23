; ============================================================================
; Function: sub_FFF566B6
; Address:  0xFFF566B6 - 0xFFF566CA (size=20 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF371CA (sub_FFF37194) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF566CA (sub_FFF566CA) [Code_Near_Call]
; ============================================================================

sub_FFF566B6:
  ; XREF IN: 0xFFF371CA(Code_Near_Call)
  FFF566B6  7EA6              push.l  r6
  FFF566B8  754151            mov.l   #51h, r1 ; 'Q'
  FFF566BB  390F00            bsr.w   sub_FFF566CA  ; XREF OUT: 0xFFF566CA:sub_FFF566CA
  FFF566BE  6606              mov.l   #0, r6
  FFF566C0  6101              cmp     #0, r1
  FFF566C2  1B                bne.s   loc_FFF566C5  ; XREF OUT: 0xFFF566C5:loc_FFF566C5
  FFF566C3  6696              mov.l   #9, r6
loc_FFF566C5:
  ; XREF IN: 0xFFF566C2(Code_Near_Jump)
  FFF566C5  EF61              mov.l   r6, r1
  FFF566C7  3F6601            rtsd    #4, r6-r6
