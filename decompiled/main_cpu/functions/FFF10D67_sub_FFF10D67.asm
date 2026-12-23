; ============================================================================
; Function: sub_FFF10D67
; Address:  0xFFF10D67 - 0xFFF10D96 (size=47 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF10D98 (sub_FFF10D96) [Code_Near_Call]
; ============================================================================

sub_FFF10D67:
  ; XREF IN: 0xFFF10D98(Code_Near_Call)
  FFF10D67  6E67              pushm   r6-r7
  FFF10D69  EF17              mov.l   r1, r7
  FFF10D6B  EC16              mov.l   [r1], r6
  FFF10D6D  5B21              movu.b  r2, r1
  FFF10D6F  FB5218DEF7FF      mov.l   #unk_FFF7DE18, r5  ; XREF OUT: 0xFFF7DE18:unk_FFF7DE18
  FFF10D75  6C31              shll    #3, r1
  FFF10D77  4B15              add     r1, r5
  FFF10D79  EC54              mov.l   [r5], r4
  FFF10D7B  EF65              mov.l   r6, r5
  FFF10D7D  FC2745            divu    r4, r5
  FFF10D80  4F45              mul     r4, r5
  FFF10D82  FF0256            sub     r5, r6, r2
  FFF10D85  FF0326            sub     r2, r6, r3
  FFF10D88  660F              mov.l   #0, r15
  FFF10D8A  4736              cmp     r3, r6
  FFF10D8C  15                beq.s   loc_FFF10D91  ; XREF OUT: 0xFFF10D91:loc_FFF10D91
  FFF10D8D  E373              mov.l   r3, [r7]
  FFF10D8F  661F              mov.l   #1, r15
loc_FFF10D91:
  ; XREF IN: 0xFFF10D8C(Code_Near_Jump)
  FFF10D91  EFF1              mov.l   r15, r1
  FFF10D93  3F6702            rtsd    #8, r6-r7
