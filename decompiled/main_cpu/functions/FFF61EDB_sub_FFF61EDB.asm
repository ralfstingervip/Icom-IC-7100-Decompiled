; ============================================================================
; Function: sub_FFF61EDB
; Address:  0xFFF61EDB - 0xFFF61F0F (size=52 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF622AA (sub_FFF62277) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1AD00 (sub_FFF1AD00) [Code_Near_Call]
;   -> 0xFFF1AD00 (sub_FFF1AD00) [Code_Near_Jump]
; Strings referenced (1):
;   0xFFF9F097: '  :  :  '
; ============================================================================

sub_FFF61EDB:
  ; XREF IN: 0xFFF622AA(Code_Near_Call)
  FFF61EDB  6E67              pushm   r6-r7
  FFF61EDD  EF27              mov.l   r2, r7
  FFF61EDF  FB2297F0F9FF      mov.l   #asc_FFF9F097, r2; "  :  :  "  ; XREF OUT: 0xFFF9F097:asc_FFF9F097
  FFF61EE5  6683              mov.l   #8, r3
  FFF61EE7  EF16              mov.l   r1, r6
  FFF61EE9  7F8F              smovf
  FFF61EEB  EF72              mov.l   r7, r2
  FFF61EED  EF61              mov.l   r6, r1
  FFF61EEF  6613              mov.l   #1, r3
  FFF61EF1  050F8EFB          bsr.a   sub_FFF1AD00  ; XREF OUT: 0xFFF1AD00:sub_FFF1AD00
  FFF61EF5  717201            add     #1, r7, r2
  FFF61EF8  716103            add     #3, r6, r1
  FFF61EFB  6613              mov.l   #1, r3
  FFF61EFD  05038EFB          bsr.a   sub_FFF1AD00  ; XREF OUT: 0xFFF1AD00:sub_FFF1AD00
  FFF61F01  717202            add     #2, r7, r2
  FFF61F04  716106            add     #6, r6, r1
  FFF61F07  6613              mov.l   #1, r3
  FFF61F09  6F67              popm    r6-r7
  FFF61F0B  04F58DFB          bra.a   sub_FFF1AD00  ; XREF OUT: 0xFFF1AD00:sub_FFF1AD00
