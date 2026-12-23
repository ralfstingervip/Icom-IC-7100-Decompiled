; ============================================================================
; Function: sub_FFF5AC75
; Address:  0xFFF5AC75 - 0xFFF5ACDF (size=106 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF57DBA (sub_FFF57D52) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF5ABCC (sub_FFF5ABCC) [Code_Near_Call]
; Strings referenced (2):
;   0xFFF9EF54: 'CQCQCQ  '
;   0xFFF9EF5D: '        '
; ============================================================================

sub_FFF5AC75:
  ; XREF IN: 0xFFF57DBA(Code_Near_Call)
  FFF5AC75  6E68              pushm   r6-r8
  FFF5AC77  EF27              mov.l   r2, r7
  FFF5AC79  5B38              movu.b  r3, r8
  FFF5AC7B  FB2254EFF9FF      mov.l   #aCqcqcq_2, r2; "CQCQCQ  "  ; XREF OUT: 0xFFF9EF54:aCqcqcq_2
  FFF5AC81  6683              mov.l   #8, r3
  FFF5AC83  EF16              mov.l   r1, r6
  FFF5AC85  05760902          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF5AC89  6101              cmp     #0, r1
  FFF5AC8B  2026              beq.b   loc_FFF5ACB1  ; XREF OUT: 0xFFF5ACB1:loc_FFF5ACB1
  FFF5AC8D  FB225DEFF9FF      mov.l   #asc_FFF9EF5D, r2; "        "  ; XREF OUT: 0xFFF9EF5D:asc_FFF9EF5D
  FFF5AC93  EF61              mov.l   r6, r1
  FFF5AC95  6683              mov.l   #8, r3
  FFF5AC97  05640902          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF5AC9B  6101              cmp     #0, r1
  FFF5AC9D  2014              beq.b   loc_FFF5ACB1  ; XREF OUT: 0xFFF5ACB1:loc_FFF5ACB1
  FFF5AC9F  6613              mov.l   #1, r3
  FFF5ACA1  EF61              mov.l   r6, r1
  FFF5ACA3  EF82              mov.l   r8, r2
  FFF5ACA5  3927FF            bsr.w   sub_FFF5ABCC  ; XREF OUT: 0xFFF5ABCC:sub_FFF5ABCC
  FFF5ACA8  FB42A1FB0000      mov.l   #byte_FBA1, r4  ; XREF OUT: 0x0000FBA1:byte_FBA1
  FFF5ACAE  F84401            mov.b   #1, [r4]
loc_FFF5ACB1:
  ; XREF IN: 0xFFF5AC8B(Code_Near_Jump), 0xFFF5AC9D(Code_Near_Jump)
  FFF5ACB1  5B77              movu.b  r7, r7
  FFF5ACB3  6107              cmp     #0, r7
  FFF5ACB5  2027              beq.b   loc_FFF5ACDC  ; XREF OUT: 0xFFF5ACDC:loc_FFF5ACDC
  FFF5ACB7  FB225DEFF9FF      mov.l   #asc_FFF9EF5D, r2; "        "  ; XREF OUT: 0xFFF9EF5D:asc_FFF9EF5D
  FFF5ACBD  716108            add     #8, r6, r1
  FFF5ACC0  6683              mov.l   #8, r3
  FFF5ACC2  05390902          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF5ACC6  6101              cmp     #0, r1
  FFF5ACC8  2014              beq.b   loc_FFF5ACDC  ; XREF OUT: 0xFFF5ACDC:loc_FFF5ACDC
  FFF5ACCA  6603              mov.l   #0, r3
  FFF5ACCC  EF61              mov.l   r6, r1
  FFF5ACCE  EF82              mov.l   r8, r2
  FFF5ACD0  39FCFE            bsr.w   sub_FFF5ABCC  ; XREF OUT: 0xFFF5ABCC:sub_FFF5ABCC
  FFF5ACD3  FB42A1FB0000      mov.l   #byte_FBA1, r4  ; XREF OUT: 0x0000FBA1:byte_FBA1
  FFF5ACD9  3C4101            mov.b   #1, 1[r4]
loc_FFF5ACDC:
  ; XREF IN: 0xFFF5ACB5(Code_Near_Jump), 0xFFF5ACC8(Code_Near_Jump)
  FFF5ACDC  3F6803            rtsd    #0Ch, r6-r8
