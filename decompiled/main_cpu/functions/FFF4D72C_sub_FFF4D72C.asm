; ============================================================================
; Function: sub_FFF4D72C
; Address:  0xFFF4D72C - 0xFFF4D765 (size=57 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF2620C (sub_FFF261D8) [Code_Near_Call]
;   <- 0xFFF2A701 (sub_FFF2A690) [Code_Near_Call]
;   <- 0xFFF3DB25 (sub_FFF3DAA5) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF5A82B (sub_FFF5A82B) [Code_Near_Call]
;   -> 0xFFF57629 (sub_FFF57629) [Code_Near_Call]
;   -> 0xFFF57583 (sub_FFF57583) [Code_Near_Call]
;   -> 0xFFF5A820 (sub_FFF5A820) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9CD45: 'CQCQCQ  '
; ============================================================================

sub_FFF4D72C:
  ; XREF IN: 0xFFF2620C(Code_Near_Call), 0xFFF2A701(Code_Near_Call), 0xFFF3DB25(Code_Near_Call)
  FFF4D72C  6E67              pushm   r6-r7
  FFF4D72E  EF16              mov.l   r1, r6
  FFF4D730  5B27              movu.b  r2, r7
  FFF4D732  05F9D000          bsr.a   sub_FFF5A82B  ; XREF OUT: 0xFFF5A82B:sub_FFF5A82B
  FFF4D736  6101              cmp     #0, r1
  FFF4D738  2124              bne.b   loc_FFF4D75C  ; XREF OUT: 0xFFF4D75C:loc_FFF4D75C
  FFF4D73A  05EF9E00          bsr.a   sub_FFF57629  ; XREF OUT: 0xFFF57629:sub_FFF57629
  FFF4D73E  6101              cmp     #0, r1
  FFF4D740  2011              beq.b   loc_FFF4D751  ; XREF OUT: 0xFFF4D751:loc_FFF4D751
  FFF4D742  FB2245CDF9FF      mov.l   #aCqcqcq_0, r2; "CQCQCQ  "  ; XREF OUT: 0xFFF9CD45:aCqcqcq_0
  FFF4D748  EF73              mov.l   r7, r3
  FFF4D74A  EF61              mov.l   r6, r1
  FFF4D74C  7F8F              smovf
  FFF4D74E  3F6702            rtsd    #8, r6-r7
loc_FFF4D751:
  ; XREF IN: 0xFFF4D740(Code_Near_Jump)
  FFF4D751  EF61              mov.l   r6, r1
  FFF4D753  EF72              mov.l   r7, r2
  FFF4D755  052E9E00          bsr.a   sub_FFF57583  ; XREF OUT: 0xFFF57583:sub_FFF57583
  FFF4D759  3F6702            rtsd    #8, r6-r7
loc_FFF4D75C:
  ; XREF IN: 0xFFF4D738(Code_Near_Jump)
  FFF4D75C  EF61              mov.l   r6, r1
  FFF4D75E  05C2D000          bsr.a   sub_FFF5A820  ; XREF OUT: 0xFFF5A820:sub_FFF5A820
  FFF4D762  3F6702            rtsd    #8, r6-r7
