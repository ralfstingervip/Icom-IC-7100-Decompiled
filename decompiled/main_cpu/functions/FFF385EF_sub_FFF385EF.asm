; ============================================================================
; Function: sub_FFF385EF
; Address:  0xFFF385EF - 0xFFF3860D (size=30 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF4B324 (sub_FFF4B324) [Code_Near_Call]
;   -> 0xFFF4B6D7 (sub_FFF4B6D7) [Code_Near_Call]
; ============================================================================

sub_FFF385EF:
  ; XREF IN: 0xFFF38612(Data_Offset)
  FFF385EF  6E67              pushm   r6-r7
  FFF385F1  F81400            mov.b   #0, [r1]
  FFF385F4  EF17              mov.l   r1, r7
  FFF385F6  052E2D01          bsr.a   sub_FFF4B324  ; XREF OUT: 0xFFF4B324:sub_FFF4B324
  FFF385FA  6606              mov.l   #0, r6
  FFF385FC  6101              cmp     #0, r1
  FFF385FE  1A                bne.s   loc_FFF38608  ; XREF OUT: 0xFFF38608:loc_FFF38608
  FFF385FF  05D83001          bsr.a   sub_FFF4B6D7  ; XREF OUT: 0xFFF4B6D7:sub_FFF4B6D7
  FFF38603  F87403            mov.b   #3, [r7]
  FFF38606  6626              mov.l   #2, r6
loc_FFF38608:
  ; XREF IN: 0xFFF385FE(Code_Near_Jump)
  FFF38608  EF61              mov.l   r6, r1
  FFF3860A  3F6702            rtsd    #8, r6-r7
