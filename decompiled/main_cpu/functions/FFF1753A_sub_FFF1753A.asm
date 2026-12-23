; ============================================================================
; Function: sub_FFF1753A
; Address:  0xFFF1753A - 0xFFF1754D (size=19 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1B633 (sub_FFF1B612) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF020A0 (sub_FFF020A0) [Code_Near_Call]
;   -> 0xFFF022D5 (sub_FFF022D5) [Code_Near_Call]
;   -> 0xFFF0213E (sub_FFF0213E) [Code_Near_Jump]
; ============================================================================

sub_FFF1753A:
  ; XREF IN: 0xFFF1B633(Code_Near_Call)
  FFF1753A  0566ABFE          bsr.a   sub_FFF020A0  ; XREF OUT: 0xFFF020A0:sub_FFF020A0
  FFF1753E  7541FF            mov.l   #-1, r1
  FFF17541  0594ADFE          bsr.a   sub_FFF022D5  ; XREF OUT: 0xFFF022D5:sub_FFF022D5
  FFF17545  055BABFE          bsr.a   sub_FFF020A0  ; XREF OUT: 0xFFF020A0:sub_FFF020A0
  FFF17549  04F5ABFE          bra.a   sub_FFF0213E  ; XREF OUT: 0xFFF0213E:sub_FFF0213E
