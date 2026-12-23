; ============================================================================
; Function: sub_FFF3B8FC
; Address:  0xFFF3B8FC - 0xFFF3B93D (size=65 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF53A00 (sub_FFF53958) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF535CF (sub_FFF535CF) [Code_Near_Call]
;   -> 0xFFF53EA4 (sub_FFF53EA4) [Code_Near_Call]
;   -> 0xFFF5406F (sub_FFF5406F) [Code_Near_Call]
;   -> 0xFFF53EC5 (sub_FFF53EC5) [Code_Near_Call]
;   -> 0xFFF2B8AD (sub_FFF2B8AD) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Jump]
; ============================================================================

sub_FFF3B8FC:
  ; XREF IN: 0xFFF86E80(Data_Offset)
  FFF3B8FC  FB4222D90000      mov.l   #byte_D922, r4  ; XREF OUT: 0x0000D922:byte_D922
  FFF3B902  5845              movu.b  [r4], r5
  FFF3B904  6105              cmp     #0, r5
  FFF3B906  210C              bne.b   loc_FFF3B912  ; XREF OUT: 0xFFF3B912:loc_FFF3B912
  FFF3B908  6603              mov.l   #0, r3
  FFF3B90A  EF32              mov.l   r3, r2
  FFF3B90C  EF31              mov.l   r3, r1
  FFF3B90E  05C17C01          bsr.a   sub_FFF535CF  ; XREF OUT: 0xFFF535CF:sub_FFF535CF
loc_FFF3B912:
  ; XREF IN: 0xFFF3B906(Code_Near_Jump), 0xFFF53A00(Code_Near_Call)
  FFF3B912  05928501          bsr.a   sub_FFF53EA4  ; XREF OUT: 0xFFF53EA4:sub_FFF53EA4
  FFF3B916  05598701          bsr.a   sub_FFF5406F  ; XREF OUT: 0xFFF5406F:sub_FFF5406F
  FFF3B91A  FB5228340000      mov.l   #byte_3428, r5  ; XREF OUT: 0x00003428:byte_3428
  FFF3B920  D351              mov.w   r1, [r5]
  FFF3B922  05A38501          bsr.a   sub_FFF53EC5  ; XREF OUT: 0xFFF53EC5:sub_FFF53EC5
  FFF3B926  6101              cmp     #0, r1
  FFF3B928  13                beq.s   loc_FFF3B92B  ; XREF OUT: 0xFFF3B92B:loc_FFF3B92B
  FFF3B929  6011              sub     #1, r1
loc_FFF3B92B:
  ; XREF IN: 0xFFF3B928(Code_Near_Jump)
  FFF3B92B  FB422A340000      mov.l   #byte_342A, r4  ; XREF OUT: 0x0000342A:byte_342A
  FFF3B931  D341              mov.w   r1, [r4]
  FFF3B933  6611              mov.l   #1, r1
  FFF3B935  0578FFFE          bsr.a   sub_FFF2B8AD  ; XREF OUT: 0xFFF2B8AD:sub_FFF2B8AD
  FFF3B939  04AC3AFD          bra.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
