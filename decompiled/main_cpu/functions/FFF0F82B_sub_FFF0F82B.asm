; ============================================================================
; Function: sub_FFF0F82B
; Address:  0xFFF0F82B - 0xFFF0F85A (size=47 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF05A80 (sub_FFF05910) [Code_Near_Call]
; ============================================================================

sub_FFF0F82B:
  ; XREF IN: 0xFFF05A80(Code_Near_Call)
  FFF0F82B  6E67              pushm   r6-r7
  FFF0F82D  EF17              mov.l   r1, r7
  FFF0F82F  EC16              mov.l   [r1], r6
  FFF0F831  5B21              movu.b  r2, r1
  FFF0F833  FB5218DEF7FF      mov.l   #unk_FFF7DE18, r5  ; XREF OUT: 0xFFF7DE18:unk_FFF7DE18
  FFF0F839  6C31              shll    #3, r1
  FFF0F83B  4B15              add     r1, r5
  FFF0F83D  EC54              mov.l   [r5], r4
  FFF0F83F  EF65              mov.l   r6, r5
  FFF0F841  FC2745            divu    r4, r5
  FFF0F844  4F45              mul     r4, r5
  FFF0F846  FF0256            sub     r5, r6, r2
  FFF0F849  FF0326            sub     r2, r6, r3
  FFF0F84C  660F              mov.l   #0, r15
  FFF0F84E  4736              cmp     r3, r6
  FFF0F850  15                beq.s   loc_FFF0F855  ; XREF OUT: 0xFFF0F855:loc_FFF0F855
  FFF0F851  E373              mov.l   r3, [r7]
  FFF0F853  661F              mov.l   #1, r15
loc_FFF0F855:
  ; XREF IN: 0xFFF0F850(Code_Near_Jump)
  FFF0F855  EFF1              mov.l   r15, r1
  FFF0F857  3F6702            rtsd    #8, r6-r7
