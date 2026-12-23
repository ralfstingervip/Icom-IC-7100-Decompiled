; ============================================================================
; Function: sub_FFF25044
; Address:  0xFFF25044 - 0xFFF2507E (size=58 bytes, chunks=1)
; Callers (25):
;   <- 0xFFF250DE (sub_FFF2509E) [Code_Near_Call]
;   <- 0xFFF250FD (sub_FFF2509E) [Code_Near_Call]
;   <- 0xFFF2511A (sub_FFF2509E) [Code_Near_Call]
;   <- 0xFFF2517C (sub_FFF2513C) [Code_Near_Call]
;   <- 0xFFF2519B (sub_FFF2513C) [Code_Near_Call]
;   <- 0xFFF251B8 (sub_FFF2513C) [Code_Near_Call]
;   <- 0xFFF25238 (sub_FFF251F8) [Code_Near_Call]
;   <- 0xFFF25257 (sub_FFF251F8) [Code_Near_Call]
;   <- 0xFFF25274 (sub_FFF251F8) [Code_Near_Call]
;   <- 0xFFF25389 (sub_FFF25349) [Code_Near_Call]
;   <- 0xFFF264F3 (sub_FFF2649D) [Code_Near_Call]
;   <- 0xFFF267F2 (sub_FFF2677D) [Code_Near_Call]
;   <- 0xFFF26B9B (sub_FFF26A6F) [Code_Near_Call]
;   <- 0xFFF26CBC (sub_FFF26C8B) [Code_Near_Call]
;   <- 0xFFF26D19 (sub_FFF26CE8) [Code_Near_Call]
;   <- 0xFFF26F47 (sub_FFF26F21) [Code_Near_Call]
;   <- 0xFFF27CF5 (sub_FFF27CCA) [Code_Near_Call]
;   <- 0xFFF31E61 (sub_FFF31E34) [Code_Near_Call]
;   <- 0xFFF31F1E (sub_FFF31EE6) [Code_Near_Call]
;   <- 0xFFF31FB1 (sub_FFF31F25) [Code_Near_Call]
;   <- 0xFFF3218B (sub_FFF32128) [Code_Near_Call]
;   <- 0xFFF32444 (sub_FFF32403) [Code_Near_Call]
;   <- 0xFFF32B88 (sub_FFF32B4F) [Code_Near_Call]
;   <- 0xFFF32BD6 (sub_FFF32B9E) [Code_Near_Call]
;   <- 0xFFF521D4 (sub_FFF52032) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1B276 (sub_FFF1B276) [Code_Near_Call]
; ============================================================================

sub_FFF25044:
  ; XREF IN: 0xFFF250DE(Code_Near_Call), 0xFFF250FD(Code_Near_Call), 0xFFF2511A(Code_Near_Call), 0xFFF2517C(Code_Near_Call), 0xFFF2519B(Code_Near_Call), 0xFFF251B8(Code_Near_Call), 0xFFF25238(Code_Near_Call), 0xFFF25257(Code_Near_Call), ... (+17)
  FFF25044  6E67              pushm   r6-r7
  FFF25046  60C0              sub     #0Ch, sp
  FFF25048  B685              movu.b  0Ch+arg_2[sp], r5
  FFF2504A  B607              movu.b  0Ch+arg_0[sp], r7
  FFF2504C  E301              mov.l   r1, 0Ch+var_C[sp]
  FFF2504E  A00A              mov.l   r2, 0Ch+var_8[sp]
  FFF25050  8203              mov.b   r3, 0Ch+var_4[sp]
  FFF25052  3C0900            mov.b   #0, 0Ch+var_3[sp]
  FFF25055  8285              mov.b   r5, 0Ch+var_2[sp]
  FFF25057  EF01              mov.l   sp, r1
  FFF25059  5B42              movu.b  r4, r2
  FFF2505B  B60E              movu.b  0Ch+arg_1[sp], r6
  FFF2505D  051962FF          bsr.a   sub_FFF1B276  ; XREF OUT: 0xFFF1B276:sub_FFF1B276
  FFF25061  6107              cmp     #0, r7
  FFF25063  2018              beq.b   loc_FFF2507B  ; XREF OUT: 0xFFF2507B:loc_FFF2507B
  FFF25065  6106              cmp     #0, r6
  FFF25067  200C              beq.b   loc_FFF25073  ; XREF OUT: 0xFFF25073:loc_FFF25073
  FFF25069  A80D              mov.l   0Ch+var_8[sp], r5
  FFF2506B  715401            add     #1, r5, r4
  FFF2506E  A00C              mov.l   r4, 0Ch+var_8[sp]
  FFF25070  F8542E            mov.b   #2Eh, [r5] ; '.'
loc_FFF25073:
  ; XREF IN: 0xFFF25067(Code_Near_Jump)
  FFF25073  EF01              mov.l   sp, r1
  FFF25075  EF72              mov.l   r7, r2
  FFF25077  05FF61FF          bsr.a   sub_FFF1B276  ; XREF OUT: 0xFFF1B276:sub_FFF1B276
loc_FFF2507B:
  ; XREF IN: 0xFFF25063(Code_Near_Jump)
  FFF2507B  3F6705            rtsd    #14h, r6-r7
