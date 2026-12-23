; ============================================================================
; Function: sub_FFF4B21E
; Address:  0xFFF4B21E - 0xFFF4B230 (size=18 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF2BCDA (sub_FFF2BC7E) [Code_Near_Call]
;   <- 0xFFF2C227 (sub_FFF2C1F5) [Code_Near_Call]
;   <- 0xFFF2C9CF (sub_FFF2C9AD) [Code_Near_Call]
;   <- 0xFFF2C9F1 (sub_FFF2C9ED) [Code_Near_Call]
;   <- 0xFFF2CA09 (sub_FFF2C9FF) [Code_Near_Call]
;   <- 0xFFF2F590 (sub_FFF2F4CF) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4B1E9 (sub_FFF4B1E9) [Code_Near_Call]
; ============================================================================

sub_FFF4B21E:
  ; XREF IN: 0xFFF2BCDA(Code_Near_Call), 0xFFF2C227(Code_Near_Call), 0xFFF2C9CF(Code_Near_Call), 0xFFF2C9F1(Code_Near_Call), 0xFFF2CA09(Code_Near_Call), 0xFFF2F590(Code_Near_Call)
  FFF4B21E  7EA6              push.l  r6
  FFF4B220  39C9FF            bsr.w   sub_FFF4B1E9  ; XREF OUT: 0xFFF4B1E9:sub_FFF4B1E9
  FFF4B223  754640            mov.l   #40h, r6 ; '@'
  FFF4B226  6101              cmp     #0, r1
  FFF4B228  13                beq.s   loc_FFF4B22B  ; XREF OUT: 0xFFF4B22B:loc_FFF4B22B
  FFF4B229  5816              movu.b  [r1], r6
loc_FFF4B22B:
  ; XREF IN: 0xFFF4B228(Code_Near_Jump)
  FFF4B22B  EF61              mov.l   r6, r1
  FFF4B22D  3F6601            rtsd    #4, r6-r6
