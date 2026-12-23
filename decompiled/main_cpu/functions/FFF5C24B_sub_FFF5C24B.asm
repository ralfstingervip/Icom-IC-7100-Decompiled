; ============================================================================
; Function: sub_FFF5C24B
; Address:  0xFFF5C24B - 0xFFF5C271 (size=38 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5B676 (sub_FFF5B651) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF56576 (sub_FFF56576) [Code_Near_Call]
;   -> 0xFFF56582 (sub_FFF56582) [Code_Near_Call]
; ============================================================================

sub_FFF5C24B:
  ; XREF IN: 0xFFF5B676(Code_Near_Call)
  FFF5C24B  7EA6              push.l  r6
  FFF5C24D  6080              sub     #8, sp
  FFF5C24F  EF16              mov.l   r1, r6
  FFF5C251  EF02              mov.l   sp, r2
  FFF5C253  710104            add     #8+var_4, sp, r1
  FFF5C256  0520A3FF          bsr.a   sub_FFF56576  ; XREF OUT: 0xFFF56576:sub_FFF56576
  FFF5C25A  B101              movu.b  8+var_4[sp], r1
  FFF5C25C  5B65              movu.b  r6, r5
  FFF5C25E  4751              cmp     r5, r1
  FFF5C260  18                bne.s   loc_FFF5C268  ; XREF OUT: 0xFFF5C268:loc_FFF5C268
  FFF5C261  7541FF            mov.l   #-1, r1
  FFF5C264  8101              mov.b   r1, 8+var_4[sp]
  FFF5C266  C301              mov.b   r1, 8+var_8[sp]
loc_FFF5C268:
  ; XREF IN: 0xFFF5C260(Code_Near_Jump)
  FFF5C268  5802              movu.b  8+var_8[sp], r2
  FFF5C26A  0518A3FF          bsr.a   sub_FFF56582  ; XREF OUT: 0xFFF56582:sub_FFF56582
  FFF5C26E  3F6603            rtsd    #0Ch, r6-r6
