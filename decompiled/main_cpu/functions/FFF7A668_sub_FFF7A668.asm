; ============================================================================
; Function: sub_FFF7A668
; Address:  0xFFF7A668 - 0xFFF7A680 (size=24 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF7A6D6 (sub_FFF7A680) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF78653 (sub_FFF78653) [Code_Near_Call]
; ============================================================================

sub_FFF7A668:
  ; XREF IN: 0xFFF7A6D6(Code_Near_Call)
  FFF7A668  7EA6              push.l  r6
  FFF7A66A  6602              mov.l   #0, r2
  FFF7A66C  EF16              mov.l   r1, r6
  FFF7A66E  05E5DFFF          bsr.a   sub_FFF78653  ; XREF OUT: 0xFFF78653:sub_FFF78653
  FFF7A672  6101              cmp     #0, r1
  FFF7A674  11                beq.s   loc_FFF7A67D  ; XREF OUT: 0xFFF7A67D:loc_FFF7A67D
  FFF7A675  6612              mov.l   #1, r2
  FFF7A677  EF61              mov.l   r6, r1
  FFF7A679  05DADFFF          bsr.a   sub_FFF78653  ; XREF OUT: 0xFFF78653:sub_FFF78653
loc_FFF7A67D:
  ; XREF IN: 0xFFF7A674(Code_Near_Jump)
  FFF7A67D  3F6601            rtsd    #4, r6-r6
