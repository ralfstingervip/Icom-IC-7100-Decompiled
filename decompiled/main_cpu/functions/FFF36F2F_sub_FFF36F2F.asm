; ============================================================================
; Function: sub_FFF36F2F
; Address:  0xFFF36F2F - 0xFFF36F7A (size=75 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF370DC (sub_FFF36FF1) [Code_Near_Call]
;   <- 0xFFF37157 (sub_FFF3711F) [Code_Near_Call]
;   <- 0xFFF37306 (sub_FFF372A8) [Code_Near_Call]
;   <- 0xFFF37334 (sub_FFF372A8) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF36EFA (sub_FFF36EFA) [Code_Near_Call]
; ============================================================================

sub_FFF36F2F:
  ; XREF IN: 0xFFF370DC(Code_Near_Call), 0xFFF37157(Code_Near_Call), 0xFFF37306(Code_Near_Call), 0xFFF37334(Code_Near_Call)
  FFF36F2F  6E6A              pushm   r6-r10
  FFF36F31  5B17              movu.b  r1, r7
  FFF36F33  EF71              mov.l   r7, r1
  FFF36F35  39C5FF            bsr.w   sub_FFF36EFA  ; XREF OUT: 0xFFF36EFA:sub_FFF36EFA
  FFF36F38  FD748104          div     #4, r1
  FFF36F3C  EF79              mov.l   r7, r9
  FFF36F3E  5B1A              movu.b  r1, r10
  FFF36F40  FB6218FEF7FF      mov.l   #unk_FFF7FE18, r6  ; XREF OUT: 0xFFF7FE18:unk_FFF7FE18
  FFF36F46  2E2B              bra.b   loc_FFF36F71  ; XREF OUT: 0xFFF36F71:loc_FFF36F71
loc_FFF36F48:
  ; XREF IN: 0xFFF36F73(Code_Near_Jump)
  FFF36F48  FB22AC070000      mov.l   #byte_7AC, r2  ; XREF OUT: 0x000007AC:byte_7AC
  FFF36F4E  5824              movu.b  [r2], r4
  FFF36F50  5B78              movu.b  r7, r8
  FFF36F52  751430            mul     #30h, r4 ; '0'
  FFF36F55  4B64              add     r6, r4
  FFF36F57  EC44              mov.l   [r4], r4
  FFF36F59  EF81              mov.l   r8, r1
  FFF36F5B  7F14              jsr     r4
  FFF36F5D  6101              cmp     #0, r1
  FFF36F5F  2110              bne.b   loc_FFF36F6F  ; XREF OUT: 0xFFF36F6F:loc_FFF36F6F
  FFF36F61  EF81              mov.l   r8, r1
  FFF36F63  3997FF            bsr.w   sub_FFF36EFA  ; XREF OUT: 0xFFF36EFA:sub_FFF36EFA
  FFF36F66  FD748104          div     #4, r1
  FFF36F6A  471A              cmp     r1, r10
  FFF36F6C  19                bne.s   loc_FFF36F75  ; XREF OUT: 0xFFF36F75:loc_FFF36F75
  FFF36F6D  EF79              mov.l   r7, r9
loc_FFF36F6F:
  ; XREF IN: 0xFFF36F5F(Code_Near_Jump)
  FFF36F6F  6017              sub     #1, r7
loc_FFF36F71:
  ; XREF IN: 0xFFF36F46(Code_Near_Jump)
  FFF36F71  6107              cmp     #0, r7
  FFF36F73  28D5              bge.b   loc_FFF36F48  ; XREF OUT: 0xFFF36F48:loc_FFF36F48
loc_FFF36F75:
  ; XREF IN: 0xFFF36F6C(Code_Near_Jump)
  FFF36F75  5B91              movu.b  r9, r1
  FFF36F77  3F6A05            rtsd    #14h, r6-r10
