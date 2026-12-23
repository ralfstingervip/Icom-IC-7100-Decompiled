; ============================================================================
; Function: sub_FFF4B324
; Address:  0xFFF4B324 - 0xFFF4B341 (size=29 bytes, chunks=1)
; Callers (9):
;   <- 0xFFF0F5F3 (sub_FFF0F487) [Code_Near_Call]
;   <- 0xFFF1E626 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E63E (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E87B (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF385F6 (sub_FFF385EF) [Code_Near_Call]
;   <- 0xFFF38655 (sub_FFF3864E) [Code_Near_Call]
;   <- 0xFFF3C7D4 (sub_FFF3C7D0) [Code_Near_Call]
;   <- 0xFFF3C856 (sub_FFF3C852) [Code_Near_Call]
;   <- 0xFFF3C8BB (sub_FFF3C8B7) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF57C7C (sub_FFF57C7C) [Code_Near_Call]
; ============================================================================

sub_FFF4B324:
  ; XREF IN: 0xFFF0F5F3(Code_Near_Call), 0xFFF1E626(Code_Near_Call), 0xFFF1E63E(Code_Near_Call), 0xFFF1E87B(Code_Near_Call), 0xFFF385F6(Code_Near_Call), 0xFFF38655(Code_Near_Call), 0xFFF3C7D4(Code_Near_Call), 0xFFF3C856(Code_Near_Call), ... (+1)
  FFF4B324  7EA6              push.l  r6
  FFF4B326  6606              mov.l   #0, r6
  FFF4B328  EF61              mov.l   r6, r1
  FFF4B32A  0552C900          bsr.a   sub_FFF57C7C  ; XREF OUT: 0xFFF57C7C:sub_FFF57C7C
  FFF4B32E  6101              cmp     #0, r1
  FFF4B330  1A                bne.s   loc_FFF4B33A  ; XREF OUT: 0xFFF4B33A:loc_FFF4B33A
  FFF4B331  6611              mov.l   #1, r1
  FFF4B333  0549C900          bsr.a   sub_FFF57C7C  ; XREF OUT: 0xFFF57C7C:sub_FFF57C7C
  FFF4B337  6101              cmp     #0, r1
  FFF4B339  13                beq.s   loc_FFF4B33C  ; XREF OUT: 0xFFF4B33C:loc_FFF4B33C
loc_FFF4B33A:
  ; XREF IN: 0xFFF4B330(Code_Near_Jump)
  FFF4B33A  6616              mov.l   #1, r6
loc_FFF4B33C:
  ; XREF IN: 0xFFF4B339(Code_Near_Jump)
  FFF4B33C  EF61              mov.l   r6, r1
  FFF4B33E  3F6601            rtsd    #4, r6-r6
