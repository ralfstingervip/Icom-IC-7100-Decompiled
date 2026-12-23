; ============================================================================
; Function: sub_FFF2507E
; Address:  0xFFF2507E - 0xFFF2509E (size=32 bytes, chunks=1)
; Callers (31):
;   <- 0xFFF25136 (sub_FFF2509E) [Code_Near_Call]
;   <- 0xFFF251D4 (sub_FFF2513C) [Code_Near_Call]
;   <- 0xFFF25290 (sub_FFF251F8) [Code_Near_Call]
;   <- 0xFFF254AC (sub_FFF253DE) [Code_Near_Call]
;   <- 0xFFF2576E (sub_FFF2571E) [Code_Near_Call]
;   <- 0xFFF267C2 (sub_FFF2677D) [Code_Near_Call]
;   <- 0xFFF26804 (sub_FFF2677D) [Code_Near_Call]
;   <- 0xFFF26BF9 (sub_FFF26BD2) [Code_Near_Call]
;   <- 0xFFF26C54 (sub_FFF26C28) [Code_Near_Call]
;   <- 0xFFF26D5D (sub_FFF26D29) [Code_Near_Call]
;   <- 0xFFF26DA6 (sub_FFF26D6A) [Code_Near_Call]
;   <- 0xFFF27048 (sub_FFF26FF4) [Code_Near_Call]
;   <- 0xFFF2716F (sub_FFF27052) [Code_Near_Call]
;   <- 0xFFF272BC (sub_FFF27237) [Code_Near_Call]
;   <- 0xFFF27465 (sub_FFF2739D) [Code_Near_Call]
;   <- 0xFFF27D47 (sub_FFF27D12) [Code_Near_Call]
;   <- 0xFFF27E7C (sub_FFF27E22) [Code_Near_Call]
;   <- 0xFFF27ECA (sub_FFF27E81) [Code_Near_Call]
;   <- 0xFFF27F1E (sub_FFF27E81) [Code_Near_Call]
;   <- 0xFFF27F90 (sub_FFF27F2F) [Code_Near_Call]
;   <- 0xFFF27FE2 (sub_FFF27F2F) [Code_Near_Call]
;   <- 0xFFF284E2 (sub_FFF2842B) [Code_Near_Call]
;   <- 0xFFF2857E (sub_FFF284F7) [Code_Near_Call]
;   <- 0xFFF31EA9 (sub_FFF31E7F) [Code_Near_Call]
;   <- 0xFFF31FED (sub_FFF31FD3) [Code_Near_Call]
;   <- 0xFFF320D2 (sub_FFF3207C) [Code_Near_Call]
;   <- 0xFFF32455 (sub_FFF32403) [Code_Near_Call]
;   <- 0xFFF32632 (sub_FFF325E7) [Code_Near_Call]
;   <- 0xFFF32643 (sub_FFF325E7) [Code_Near_Call]
;   <- 0xFFF32654 (sub_FFF325E7) [Code_Near_Call]
;   <- 0xFFF62200 (sub_FFF621BF) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1B276 (sub_FFF1B276) [Code_Near_Call]
; ============================================================================

sub_FFF2507E:
  ; XREF IN: 0xFFF25136(Code_Near_Call), 0xFFF251D4(Code_Near_Call), 0xFFF25290(Code_Near_Call), 0xFFF254AC(Code_Near_Call), 0xFFF2576E(Code_Near_Call), 0xFFF267C2(Code_Near_Call), 0xFFF26804(Code_Near_Call), 0xFFF26BF9(Code_Near_Call), ... (+23)
  FFF2507E  60C0              sub     #0Ch, sp
  FFF25080  EF4F              mov.l   r4, r15
  FFF25082  B405              movu.b  0Ch+arg_0[sp], r5
  FFF25084  B40C              movu.b  0Ch+arg_1[sp], r4
  FFF25086  E301              mov.l   r1, 0Ch+var_C[sp]
  FFF25088  A00A              mov.l   r2, 0Ch+var_8[sp]
  FFF2508A  8203              mov.b   r3, 0Ch+var_4[sp]
  FFF2508C  6105              cmp     #0, r5
  FFF2508E  FCD10009          sceq.b  0Ch+var_3[sp]
  FFF25092  8284              mov.b   r4, 0Ch+var_2[sp]
  FFF25094  EF01              mov.l   sp, r1
  FFF25096  5BF2              movu.b  r15, r2
  FFF25098  05DE61FF          bsr.a   sub_FFF1B276  ; XREF OUT: 0xFFF1B276:sub_FFF1B276
  FFF2509C  6703              rtsd    #3
