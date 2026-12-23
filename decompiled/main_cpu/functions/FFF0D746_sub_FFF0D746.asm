; ============================================================================
; Function: sub_FFF0D746
; Address:  0xFFF0D746 - 0xFFF0D778 (size=50 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0D043 (sub_FFF0D035) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF175AE (sub_FFF175AE) [Code_Near_Call]
; ============================================================================

sub_FFF0D746:
  ; XREF IN: 0xFFF0D043(Code_Near_Call)
  FFF0D746  7EA6              push.l  r6
  FFF0D748  7100F0            add     #-10h, sp, sp
  FFF0D74B  6605              mov.l   #0, r5
  FFF0D74D  EF16              mov.l   r1, r6
  FFF0D74F  735175C301        add     #1C375h, r5, r1
  FFF0D754  EF02              mov.l   sp, r2
  FFF0D756  4351              sub     r5, r1
  FFF0D758  754310            mov.l   #10h, r3
  FFF0D75B  05539E00          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF0D75F  EF05              mov.l   sp, r5
  FFF0D761  754410            mov.l   #10h, r4
loc_FFF0D764:
  ; XREF IN: 0xFFF0D76A(Code_Near_Jump)
  FFF0D764  F05F              bclr    #7, [r5].b
  FFF0D766  6215              add     #1, r5
  FFF0D768  6014              sub     #1, r4
  FFF0D76A  21FA              bne.b   loc_FFF0D764  ; XREF OUT: 0xFFF0D764:loc_FFF0D764
  FFF0D76C  EF02              mov.l   sp, r2
  FFF0D76E  754310            mov.l   #10h, r3
  FFF0D771  EF61              mov.l   r6, r1
  FFF0D773  7F8F              smovf
  FFF0D775  3F6605            rtsd    #14h, r6-r6
