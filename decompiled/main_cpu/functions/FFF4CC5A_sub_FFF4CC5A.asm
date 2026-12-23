; ============================================================================
; Function: sub_FFF4CC5A
; Address:  0xFFF4CC5A - 0xFFF4CC77 (size=29 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF38449 (sub_FFF38449) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF4D80E (sub_FFF4D80E) [Code_Near_Call]
;   -> 0xFFF4D822 (sub_FFF4D822) [Code_Near_Call]
;   -> 0xFFF58C9A (sub_FFF58C9A) [Code_Near_Call]
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Jump]
; ============================================================================

sub_FFF4CC5A:
  ; XREF IN: 0xFFF38449(Code_Near_Call)
  FFF4CC5A  7EA6              push.l  r6
  FFF4CC5C  39B20B            bsr.w   sub_FFF4D80E  ; XREF OUT: 0xFFF4D80E:sub_FFF4D80E
  FFF4CC5F  6616              mov.l   #1, r6
  FFF4CC61  6101              cmp     #0, r1
  FFF4CC63  13                beq.s   loc_FFF4CC66  ; XREF OUT: 0xFFF4CC66:loc_FFF4CC66
  FFF4CC64  6606              mov.l   #0, r6
loc_FFF4CC66:
  ; XREF IN: 0xFFF4CC63(Code_Near_Jump)
  FFF4CC66  39BC0B            bsr.w   sub_FFF4D822  ; XREF OUT: 0xFFF4D822:sub_FFF4D822
  FFF4CC69  EF12              mov.l   r1, r2
  FFF4CC6B  EF61              mov.l   r6, r1
  FFF4CC6D  052DC000          bsr.a   sub_FFF58C9A  ; XREF OUT: 0xFFF58C9A:sub_FFF58C9A
  FFF4CC71  7EB6              pop     r6
  FFF4CC73  04951100          bra.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
