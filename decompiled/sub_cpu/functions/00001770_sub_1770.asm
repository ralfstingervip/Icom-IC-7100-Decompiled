; ============================================================================
; Function: sub_1770
; Address:  0x00001770 - 0x0000179E (size=46 bytes, chunks=1)
; Callers (1):
;   <- 0x000017D4 (sub_179E) [Code_Near_Call]
; ============================================================================

sub_1770:
  ; XREF IN: 0x000017D4(Code_Near_Call)
  00001770  1800              sub.b   r0h, r0h
  00001772  7A0100FF0663      mov.l   #byte_FF0663, er1  ; XREF OUT: 0x00FF0663:byte_FF0663
  00001778  6818              mov.b   @er1, r0l  ; XREF OUT: 0x00FF0663:byte_FF0663
  0000177A  7758              bld     #5, r0l
  0000177C  440A              bcc     loc_1788:8  ; XREF OUT: 0x00001788:loc_1788
  0000177E  6818              mov.b   @er1, r0l  ; XREF OUT: 0x00FF0663:byte_FF0663
  00001780  7738              bld     #3, r0l
  00001782  4404              bcc     loc_1788:8  ; XREF OUT: 0x00001788:loc_1788
  00001784  F001              mov.b   #1, r0h
  00001786  4012              bra     loc_179A:8  ; XREF OUT: 0x0000179A:loc_179A
loc_1788:
  ; XREF IN: 0x0000177C(Code_Near_Jump), 0x00001782(Code_Near_Jump)
  00001788  6818              mov.b   @er1, r0l
  0000178A  7758              bld     #5, r0l
  0000178C  4404              bcc     loc_1792:8  ; XREF OUT: 0x00001792:loc_1792
  0000178E  F002              mov.b   #2, r0h
  00001790  4008              bra     loc_179A:8  ; XREF OUT: 0x0000179A:loc_179A
loc_1792:
  ; XREF IN: 0x0000178C(Code_Near_Jump)
  00001792  6818              mov.b   @er1, r0l
  00001794  7738              bld     #3, r0l
  00001796  4402              bcc     loc_179A:8  ; XREF OUT: 0x0000179A:loc_179A
  00001798  F003              mov.b   #3, r0h
loc_179A:
  ; XREF IN: 0x00001786(Code_Near_Jump), 0x00001790(Code_Near_Jump), 0x00001796(Code_Near_Jump)
  0000179A  0C08              mov.b   r0h, r0l
  0000179C  5470              rts
