; ============================================================================
; Function: sub_FFF282F3
; Address:  0xFFF282F3 - 0xFFF28311 (size=30 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2853B (sub_FFF284F7) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF1AB07 (sub_FFF1AB07) [Code_Near_Call]
;   -> 0xFFF1D6C8 (sub_FFF1D6C8) [Code_Near_Call]
;   -> 0xFFF28217 (sub_FFF28217) [Code_Near_Jump]
; Strings referenced (1):
;   0xFFF9E93F: 'ADJ  AREA:'
; ============================================================================

sub_FFF282F3:
  ; XREF IN: 0xFFF2853B(Code_Near_Call)
  FFF282F3  7EA6              push.l  r6
  FFF282F5  FB223FE9F9FF      mov.l   #aAdjArea, r2; "ADJ  AREA:"  ; XREF OUT: 0xFFF9E93F:aAdjArea
  FFF282FB  EF16              mov.l   r1, r6
  FFF282FD  050A28FF          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF28301  05C753FF          bsr.a   sub_FFF1D6C8  ; XREF OUT: 0xFFF1D6C8:sub_FFF1D6C8
  FFF28305  EF12              mov.l   r1, r2
  FFF28307  71610A            add     #0Ah, r6, r1
  FFF2830A  6683              mov.l   #8, r3
  FFF2830C  7EB6              pop     r6
  FFF2830E  3809FF            bra.w   sub_FFF28217  ; XREF OUT: 0xFFF28217:sub_FFF28217
