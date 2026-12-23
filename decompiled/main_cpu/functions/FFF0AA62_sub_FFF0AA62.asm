; ============================================================================
; Function: sub_FFF0AA62
; Address:  0xFFF0AA62 - 0xFFF0AA8C (size=42 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF0AB5D (sub_FFF0AB3C) [Code_Near_Call]
;   <- 0xFFF0AB62 (sub_FFF0AB3C) [Code_Near_Call]
;   <- 0xFFF0B667 (sub_FFF0B65F) [Code_Near_Jump]
;   <- 0xFFF0B672 (sub_FFF0B66A) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF1A9E2 (sub_FFF1A9E2) [Code_Near_Call]
; ============================================================================

sub_FFF0AA62:
  ; XREF IN: 0xFFF0AB5D(Code_Near_Call), 0xFFF0AB62(Code_Near_Call), 0xFFF0B667(Code_Near_Jump), 0xFFF0B672(Code_Near_Jump)
  FFF0AA62  7EA6              push.l  r6
  FFF0AA64  6040              sub     #4, sp
  FFF0AA66  FB42F685F8FF      mov.l   #unk_FFF885F6, r4  ; XREF OUT: 0xFFF885F6:unk_FFF885F6
  FFF0AA6C  5B25              movu.b  r2, r5
  FFF0AA6E  FED542            movu.w  [r5, r4], r2
  FFF0AA71  EF16              mov.l   r1, r6
  FFF0AA73  EF01              mov.l   sp, r1
  FFF0AA75  056DFF00          bsr.a   sub_FFF1A9E2  ; XREF OUT: 0xFFF1A9E2:sub_FFF1A9E2
  FFF0AA79  6605              mov.l   #0, r5
  FFF0AA7B  FD2065            mov.b   r5, [r6+]
  FFF0AA7E  5805              movu.b  4+var_4[sp], r5
  FFF0AA80  FD2065            mov.b   r5, [r6+]
  FFF0AA83  C10601            mov.b   4+var_3[sp], [r6]
  FFF0AA86  716101            add     #1, r6, r1
  FFF0AA89  3F6602            rtsd    #8, r6-r6
