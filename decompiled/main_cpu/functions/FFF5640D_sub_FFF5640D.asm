; ============================================================================
; Function: sub_FFF5640D
; Address:  0xFFF5640D - 0xFFF56456 (size=73 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2CB64 (sub_FFF2CACF) [Code_Near_Call]
;   <- 0xFFF2DBCD (sub_FFF2DAAE) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5637B (sub_FFF5637B) [Code_Near_Call]
; ============================================================================

sub_FFF5640D:
  ; XREF IN: 0xFFF2CB64(Code_Near_Call), 0xFFF2DBCD(Code_Near_Call)
  FFF5640D  6E67              pushm   r6-r7
  FFF5640F  5B33              movu.b  r3, r3
  FFF56411  EF27              mov.l   r2, r7
  FFF56413  EF16              mov.l   r1, r6
  FFF56415  6103              cmp     #0, r3
  FFF56417  2010              beq.b   loc_FFF56427  ; XREF OUT: 0xFFF56427:loc_FFF56427
  FFF56419  6123              cmp     #2, r3
  FFF5641B  200F              beq.b   loc_FFF5642A  ; XREF OUT: 0xFFF5642A:loc_FFF5642A
  FFF5641D  6113              cmp     #1, r3
  FFF5641F  2017              beq.b   loc_FFF56436  ; XREF OUT: 0xFFF56436:loc_FFF56436
  FFF56421  6133              cmp     #3, r3
  FFF56423  201F              beq.b   loc_FFF56442  ; XREF OUT: 0xFFF56442:loc_FFF56442
  FFF56425  2E2E              bra.b   loc_FFF56453  ; XREF OUT: 0xFFF56453:loc_FFF56453
loc_FFF56427:
  ; XREF IN: 0xFFF56417(Code_Near_Jump)
  FFF56427  6603              mov.l   #0, r3
  FFF56429  0B                bra.s   loc_FFF5642C  ; XREF OUT: 0xFFF5642C:loc_FFF5642C
loc_FFF5642A:
  ; XREF IN: 0xFFF5641B(Code_Near_Jump)
  FFF5642A  6613              mov.l   #1, r3
loc_FFF5642C:
  ; XREF IN: 0xFFF56429(Code_Near_Jump)
  FFF5642C  EF61              mov.l   r6, r1
  FFF5642E  EF72              mov.l   r7, r2
  FFF56430  394BFF            bsr.w   sub_FFF5637B  ; XREF OUT: 0xFFF5637B:sub_FFF5637B
  FFF56433  3F6702            rtsd    #8, r6-r7
loc_FFF56436:
  ; XREF IN: 0xFFF5641F(Code_Near_Jump)
  FFF56436  C076              mov.b   [r7], [r6]
  FFF56438  717201            add     #1, r7, r2
  FFF5643B  716101            add     #1, r6, r1
  FFF5643E  6603              mov.l   #0, r3
  FFF56440  2E0C              bra.b   loc_FFF5644C  ; XREF OUT: 0xFFF5644C:loc_FFF5644C
loc_FFF56442:
  ; XREF IN: 0xFFF56423(Code_Near_Jump)
  FFF56442  C076              mov.b   [r7], [r6]
  FFF56444  717201            add     #1, r7, r2
  FFF56447  716101            add     #1, r6, r1
  FFF5644A  6613              mov.l   #1, r3
loc_FFF5644C:
  ; XREF IN: 0xFFF56440(Code_Near_Jump)
  FFF5644C  392FFF            bsr.w   sub_FFF5637B  ; XREF OUT: 0xFFF5637B:sub_FFF5637B
  FFF5644F  C5760303          mov.b   3[r7], 3[r6]
loc_FFF56453:
  ; XREF IN: 0xFFF56425(Code_Near_Jump)
  FFF56453  3F6702            rtsd    #8, r6-r7
