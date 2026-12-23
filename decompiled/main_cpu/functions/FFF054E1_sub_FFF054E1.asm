; ============================================================================
; Function: sub_FFF054E1
; Address:  0xFFF054E1 - 0xFFF0551D (size=60 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF05589 (sub_FFF0551D) [Code_Near_Call]
;   <- 0xFFF0564C (sub_FFF05600) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF0E540 (sub_FFF0E540) [Code_Near_Call]
;   -> 0xFFF054C2 (sub_FFF054C2) [Code_Near_Call]
; ============================================================================

sub_FFF054E1:
  ; XREF IN: 0xFFF05589(Code_Near_Call), 0xFFF0564C(Code_Near_Call)
  FFF054E1  6E69              pushm   r6-r9
  FFF054E3  EF16              mov.l   r1, r6
  FFF054E5  EF21              mov.l   r2, r1
  FFF054E7  EF38              mov.l   r3, r8
  FFF054E9  EF29              mov.l   r2, r9
  FFF054EB  05559000          bsr.a   sub_FFF0E540  ; XREF OUT: 0xFFF0E540:sub_FFF0E540
  FFF054EF  6607              mov.l   #0, r7
  FFF054F1  7C71              btst    #7, r1
  FFF054F3  2123              bne.b   loc_FFF05516  ; XREF OUT: 0xFFF05516:loc_FFF05516
  FFF054F5  EF91              mov.l   r9, r1
  FFF054F7  39CBFF            bsr.w   sub_FFF054C2  ; XREF OUT: 0xFFF054C2:sub_FFF054C2
  FFF054FA  5B66              movu.b  r6, r6
  FFF054FC  4716              cmp     r1, r6
  FFF054FE  2118              bne.b   loc_FFF05516  ; XREF OUT: 0xFFF05516:loc_FFF05516
  FFF05500  EF81              mov.l   r8, r1
  FFF05502  053E9000          bsr.a   sub_FFF0E540  ; XREF OUT: 0xFFF0E540:sub_FFF0E540
  FFF05506  7C71              btst    #7, r1
  FFF05508  210E              bne.b   loc_FFF05516  ; XREF OUT: 0xFFF05516:loc_FFF05516
  FFF0550A  EF81              mov.l   r8, r1
  FFF0550C  39B6FF            bsr.w   sub_FFF054C2  ; XREF OUT: 0xFFF054C2:sub_FFF054C2
  FFF0550F  4716              cmp     r1, r6
  FFF05511  1D                bne.s   loc_FFF05516  ; XREF OUT: 0xFFF05516:loc_FFF05516
  FFF05512  4789              cmp     r8, r9
  FFF05514  2504              bleu.b  loc_FFF05518  ; XREF OUT: 0xFFF05518:loc_FFF05518
loc_FFF05516:
  ; XREF IN: 0xFFF054F3(Code_Near_Jump), 0xFFF054FE(Code_Near_Jump), 0xFFF05508(Code_Near_Jump), 0xFFF05511(Code_Near_Jump)
  FFF05516  6617              mov.l   #1, r7
loc_FFF05518:
  ; XREF IN: 0xFFF05514(Code_Near_Jump)
  FFF05518  EF71              mov.l   r7, r1
  FFF0551A  3F6904            rtsd    #10h, r6-r9
