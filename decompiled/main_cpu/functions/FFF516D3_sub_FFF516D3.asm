; ============================================================================
; Function: sub_FFF516D3
; Address:  0xFFF516D3 - 0xFFF51715 (size=66 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3B9EE (sub_FFF3B9EE) [Code_Near_Jump]
; Callees (2):
;   -> 0xFFF2DC36 (sub_FFF2DC36) [Code_Near_Call]
;   -> 0xFFF1565A (sub_FFF1565A) [Code_Near_Call]
; ============================================================================

sub_FFF516D3:
  ; XREF IN: 0xFFF3B9EE(Code_Near_Jump)
  FFF516D3  6080              sub     #8, sp
  FFF516D5  EF02              mov.l   sp, r2
  FFF516D7  FB12740D0000      mov.l   #byte_D74, r1  ; XREF OUT: 0x00000D74:byte_D74
  FFF516DD  6603              mov.l   #0, r3
  FFF516DF  0557C5FD          bsr.a   sub_FFF2DC36  ; XREF OUT: 0xFFF2DC36:sub_FFF2DC36
  FFF516E3  5805              movu.b  8+var_8[sp], r5
  FFF516E5  6105              cmp     #0, r5
  FFF516E7  1C                bne.s   loc_FFF516EB  ; XREF OUT: 0xFFF516EB:loc_FFF516EB
  FFF516E8  F80420            mov.b   #20h, 8+var_8[sp] ; ' '
loc_FFF516EB:
  ; XREF IN: 0xFFF516E7(Code_Near_Jump)
  FFF516EB  6040              sub     #4, sp
  FFF516ED  FB52BA16F5FF      mov.l   #sub_FFF516BA, r5  ; XREF OUT: 0xFFF516BA:sub_FFF516BA
  FFF516F3  F80400            mov.b   #0, 0Ch+var_C[sp]
  FFF516F6  7EA5              push.l  r5
  FFF516F8  FB528016F5FF      mov.l   #sub_FFF51680, r5  ; XREF OUT: 0xFFF51680:sub_FFF51680
  FFF516FE  7EA5              push.l  r5
  FFF51700  6040              sub     #4, sp
  FFF51702  6604              mov.l   #0, r4
  FFF51704  F8090506          mov.w   #605h, 18h+var_18[sp]
  FFF51708  710310            add     #18h+var_8, sp, r3
  FFF5170B  EF42              mov.l   r4, r2
  FFF5170D  6691              mov.l   #9, r1
  FFF5170F  054B3FFC          bsr.a   sub_FFF1565A  ; XREF OUT: 0xFFF1565A:sub_FFF1565A
  FFF51713  6706              rtsd    #6
