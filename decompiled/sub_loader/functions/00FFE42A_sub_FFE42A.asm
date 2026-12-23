; ============================================================================
; Function: sub_FFE42A
; Address:  0x00FFE42A - 0x00FFE458 (size=46 bytes, chunks=1)
; Callers (1):
;   <- 0x00FFE480 (sub_FFE458) [Code_Near_Call]
; ============================================================================

sub_FFE42A:
  ; XREF IN: 0x00FFE480(Code_Near_Call)
  00FFE42A  1800              sub.b   r0h, r0h
  00FFE42C  7A0100FF0663      mov.l   #byte_FF0663, er1  ; XREF OUT: 0x00FF0663:byte_FF0663
  00FFE432  6818              mov.b   @er1, r0l  ; XREF OUT: 0x00FF0663:byte_FF0663
  00FFE434  7758              bld     #5, r0l
  00FFE436  440A              bcc     loc_FFE442:8  ; XREF OUT: 0x00FFE442:loc_FFE442
  00FFE438  6818              mov.b   @er1, r0l  ; XREF OUT: 0x00FF0663:byte_FF0663
  00FFE43A  7738              bld     #3, r0l
  00FFE43C  4404              bcc     loc_FFE442:8  ; XREF OUT: 0x00FFE442:loc_FFE442
  00FFE43E  F001              mov.b   #1, r0h
  00FFE440  4012              bra     loc_FFE454:8  ; XREF OUT: 0x00FFE454:loc_FFE454
loc_FFE442:
  ; XREF IN: 0x00FFE436(Code_Near_Jump), 0x00FFE43C(Code_Near_Jump)
  00FFE442  6818              mov.b   @er1, r0l
  00FFE444  7758              bld     #5, r0l
  00FFE446  4404              bcc     loc_FFE44C:8  ; XREF OUT: 0x00FFE44C:loc_FFE44C
  00FFE448  F002              mov.b   #2, r0h
  00FFE44A  4008              bra     loc_FFE454:8  ; XREF OUT: 0x00FFE454:loc_FFE454
loc_FFE44C:
  ; XREF IN: 0x00FFE446(Code_Near_Jump)
  00FFE44C  6818              mov.b   @er1, r0l
  00FFE44E  7738              bld     #3, r0l
  00FFE450  4402              bcc     loc_FFE454:8  ; XREF OUT: 0x00FFE454:loc_FFE454
  00FFE452  F003              mov.b   #3, r0h
loc_FFE454:
  ; XREF IN: 0x00FFE440(Code_Near_Jump), 0x00FFE44A(Code_Near_Jump), 0x00FFE450(Code_Near_Jump)
  00FFE454  0C08              mov.b   r0h, r0l
  00FFE456  5470              rts
