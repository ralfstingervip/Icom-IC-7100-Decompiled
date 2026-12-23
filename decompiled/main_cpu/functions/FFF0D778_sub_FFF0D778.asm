; ============================================================================
; Function: sub_FFF0D778
; Address:  0xFFF0D778 - 0xFFF0D799 (size=33 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1C798 (sub_FFF1C774) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1754D (sub_FFF1754D) [Code_Near_Call]
; ============================================================================

sub_FFF0D778:
  ; XREF IN: 0xFFF1C798(Code_Near_Call)
  FFF0D778  7100F0            add     #-10h, sp, sp
  FFF0D77B  EF01              mov.l   sp, r1
  FFF0D77D  754310            mov.l   #10h, r3
  FFF0D780  754220            mov.l   #20h, r2 ; ' '
  FFF0D783  7F88              sstr.b
  FFF0D785  6605              mov.l   #0, r5
  FFF0D787  735175C301        add     #1C375h, r5, r1
  FFF0D78C  EF02              mov.l   sp, r2
  FFF0D78E  4351              sub     r5, r1
  FFF0D790  754310            mov.l   #10h, r3
  FFF0D793  05BA9D00          bsr.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
  FFF0D797  6704              rtsd    #4
