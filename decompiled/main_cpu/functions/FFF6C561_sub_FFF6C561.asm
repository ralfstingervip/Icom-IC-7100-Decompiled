; ============================================================================
; Function: sub_FFF6C561
; Address:  0xFFF6C561 - 0xFFF6C5CE (size=109 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6C7CA (sub_FFF6C663) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6C533 (sub_FFF6C533) [Code_Near_Call]
; ============================================================================

sub_FFF6C561:
  ; XREF IN: 0xFFF6C7CA(Code_Near_Call)
  FFF6C561  6E69              pushm   r6-r9
  FFF6C563  5825              movu.b  [r2], r5
  FFF6C565  EF29              mov.l   r2, r9
  FFF6C567  EF16              mov.l   r1, r6
  FFF6C569  6607              mov.l   #0, r7
  FFF6C56B  7555FF            cmp     #-1, r5
  FFF6C56E  205B              beq.b   loc_FFF6C5C9  ; XREF OUT: 0xFFF6C5C9:loc_FFF6C5C9
  FFF6C570  599501            movu.b  1[r9], r5
  FFF6C573  7555FF            cmp     #-1, r5
  FFF6C576  2053              beq.b   loc_FFF6C5C9  ; XREF OUT: 0xFFF6C5C9:loc_FFF6C5C9
  FFF6C578  EF91              mov.l   r9, r1
  FFF6C57A  39B9FF            bsr.w   sub_FFF6C533  ; XREF OUT: 0xFFF6C533:sub_FFF6C533
  FFF6C57D  711800            add     #0, r1, r8
  FFF6C580  2049              beq.b   loc_FFF6C5C9  ; XREF OUT: 0xFFF6C5C9:loc_FFF6C5C9
  FFF6C582  EF81              mov.l   r8, r1
  FFF6C584  6602              mov.l   #0, r2
  FFF6C586  FB36FF            mov.l   #-1, r3
  FFF6C589  7F80              suntil.b
  FFF6C58B  FB46FE            mov.l   #-2, r4
  FFF6C58E  4334              sub     r3, r4
  FFF6C590  5B47              movu.b  r4, r7
  FFF6C592  6107              cmp     #0, r7
  FFF6C594  210C              bne.b   loc_FFF6C5A0  ; XREF OUT: 0xFFF6C5A0:loc_FFF6C5A0
  FFF6C596  C096              mov.b   [r9], [r6]
  FFF6C598  C5960101          mov.b   1[r9], 1[r6]
  FFF6C59C  6227              add     #2, r7
  FFF6C59E  2E2B              bra.b   loc_FFF6C5C9  ; XREF OUT: 0xFFF6C5C9:loc_FFF6C5C9
loc_FFF6C5A0:
  ; XREF IN: 0xFFF6C594(Code_Near_Jump)
  FFF6C5A0  EF61              mov.l   r6, r1
  FFF6C5A2  EF82              mov.l   r8, r2
  FFF6C5A4  EF73              mov.l   r7, r3
  FFF6C5A6  7F8F              smovf
  FFF6C5A8  5895              movu.b  [r9], r5
  FFF6C5AA  75555C            cmp     #5Ch, r5 ; '\'
  FFF6C5AD  201C              beq.b   loc_FFF6C5C9  ; XREF OUT: 0xFFF6C5C9:loc_FFF6C5C9
  FFF6C5AF  75552F            cmp     #2Fh, r5 ; '/'
  FFF6C5B2  2017              beq.b   loc_FFF6C5C9  ; XREF OUT: 0xFFF6C5C9:loc_FFF6C5C9
  FFF6C5B4  4B76              add     r7, r6
  FFF6C5B6  754520            mov.l   #20h, r5 ; ' '
  FFF6C5B9  FD2065            mov.b   r5, [r6+]
  FFF6C5BC  754528            mov.l   #28h, r5 ; '('
  FFF6C5BF  FD2065            mov.b   r5, [r6+]
  FFF6C5C2  C096              mov.b   [r9], [r6]
  FFF6C5C4  3C6129            mov.b   #29h, 1[r6] ; ')'
  FFF6C5C7  6247              add     #4, r7
loc_FFF6C5C9:
  ; XREF IN: 0xFFF6C56E(Code_Near_Jump), 0xFFF6C576(Code_Near_Jump), 0xFFF6C580(Code_Near_Jump), 0xFFF6C59E(Code_Near_Jump), 0xFFF6C5AD(Code_Near_Jump), 0xFFF6C5B2(Code_Near_Jump)
  FFF6C5C9  5B71              movu.b  r7, r1
  FFF6C5CB  3F6904            rtsd    #10h, r6-r9
