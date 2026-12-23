; ============================================================================
; Function: sub_FFF57661
; Address:  0xFFF57661 - 0xFFF576AD (size=76 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF59058 (sub_FFF59035) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF57435 (sub_FFF57435) [Code_Near_Call]
;   -> 0xFFF58C53 (sub_FFF58C53) [Code_Near_Call]
;   -> 0xFFF57443 (sub_FFF57443) [Code_Near_Call]
;   -> 0xFFF57429 (sub_FFF57429) [Code_Near_Call]
;   -> 0xFFF57405 (sub_FFF57405) [Code_Near_Call]
;   -> 0xFFF57411 (sub_FFF57411) [Code_Near_Call]
;   -> 0xFFF57469 (sub_FFF57469) [Code_Near_Call]
; ============================================================================

sub_FFF57661:
  ; XREF IN: 0xFFF59058(Code_Near_Call)
  FFF57661  6E67              pushm   r6-r7
  FFF57663  EF17              mov.l   r1, r7
  FFF57665  39D0FD            bsr.w   sub_FFF57435  ; XREF OUT: 0xFFF57435:sub_FFF57435
  FFF57668  EF16              mov.l   r1, r6
  FFF5766A  05E91500          bsr.a   sub_FFF58C53  ; XREF OUT: 0xFFF58C53:sub_FFF58C53
  FFF5766E  5F74              movu.w  r7, r4
  FFF57670  4764              cmp     r6, r4
  FFF57672  2019              beq.b   loc_FFF5768B  ; XREF OUT: 0xFFF5768B:loc_FFF5768B
  FFF57674  6101              cmp     #0, r1
  FFF57676  2015              beq.b   loc_FFF5768B  ; XREF OUT: 0xFFF5768B:loc_FFF5768B
  FFF57678  6211              add     #1, r1
  FFF5767A  4716              cmp     r1, r6
  FFF5767C  280F              bge.b   loc_FFF5768B  ; XREF OUT: 0xFFF5768B:loc_FFF5768B
  FFF5767E  4764              cmp     r6, r4
  FFF57680  282A              bge.b   loc_FFF576AA  ; XREF OUT: 0xFFF576AA:loc_FFF576AA
  FFF57682  6016              sub     #1, r6
  FFF57684  5F61              movu.w  r6, r1
  FFF57686  39BDFD            bsr.w   sub_FFF57443  ; XREF OUT: 0xFFF57443:sub_FFF57443
  FFF57689  2E21              bra.b   loc_FFF576AA  ; XREF OUT: 0xFFF576AA:loc_FFF576AA
loc_FFF5768B:
  ; XREF IN: 0xFFF57672(Code_Near_Jump), 0xFFF57676(Code_Near_Jump), 0xFFF5767C(Code_Near_Jump)
  FFF5768B  FB1EFFFF00        mov.l   #byte_FFFF, r1  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF57690  39B3FD            bsr.w   sub_FFF57443  ; XREF OUT: 0xFFF57443:sub_FFF57443
  FFF57693  6601              mov.l   #0, r1
  FFF57695  3994FD            bsr.w   sub_FFF57429  ; XREF OUT: 0xFFF57429:sub_FFF57429
  FFF57698  396DFD            bsr.w   sub_FFF57405  ; XREF OUT: 0xFFF57405:sub_FFF57405
  FFF5769B  6111              cmp     #1, r1
  FFF5769D  210D              bne.b   loc_FFF576AA  ; XREF OUT: 0xFFF576AA:loc_FFF576AA
  FFF5769F  6601              mov.l   #0, r1
  FFF576A1  3970FD            bsr.w   sub_FFF57411  ; XREF OUT: 0xFFF57411:sub_FFF57411
  FFF576A4  39C5FD            bsr.w   sub_FFF57469  ; XREF OUT: 0xFFF57469:sub_FFF57469
  FFF576A7  3F6702            rtsd    #8, r6-r7
loc_FFF576AA:
  ; XREF IN: 0xFFF57680(Code_Near_Jump), 0xFFF57689(Code_Near_Jump), 0xFFF5769D(Code_Near_Jump)
  FFF576AA  3F6702            rtsd    #8, r6-r7
