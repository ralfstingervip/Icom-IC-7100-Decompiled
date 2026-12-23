; ============================================================================
; Function: sub_FFF2A690
; Address:  0xFFF2A690 - 0xFFF2A711 (size=129 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2A870 (sub_FFF2A711) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF4D804 (sub_FFF4D804) [Code_Near_Call]
;   -> 0xFFF2A64F (sub_FFF2A64F) [Code_Near_Call]
;   -> 0xFFF4D7FE (sub_FFF4D7FE) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF2509E (sub_FFF2509E) [Code_Near_Call]
;   -> 0xFFF4D765 (sub_FFF4D765) [Code_Near_Call]
;   -> 0xFFF4D72C (sub_FFF4D72C) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9E9C4: '        '
; ============================================================================

sub_FFF2A690:
  ; XREF IN: 0xFFF2A870(Code_Near_Call)
  FFF2A690  7EA6              push.l  r6
  FFF2A692  7100F0            add     #-10h, sp, sp
  FFF2A695  EF16              mov.l   r1, r6
  FFF2A697  EF01              mov.l   sp, r1
  FFF2A699  754210            mov.l   #10h, r2
  FFF2A69C  05683102          bsr.a   sub_FFF4D804  ; XREF OUT: 0xFFF4D804:sub_FFF4D804
  FFF2A6A0  EF01              mov.l   sp, r1
  FFF2A6A2  6672              mov.l   #7, r2
  FFF2A6A4  39ABFF            bsr.w   sub_FFF2A64F  ; XREF OUT: 0xFFF2A64F:sub_FFF2A64F
  FFF2A6A7  711300            add     #0, r1, r3
  FFF2A6AA  2138              bne.b   loc_FFF2A6E2  ; XREF OUT: 0xFFF2A6E2:loc_FFF2A6E2
  FFF2A6AC  EF01              mov.l   sp, r1
  FFF2A6AE  6682              mov.l   #8, r2
  FFF2A6B0  054E3102          bsr.a   sub_FFF4D7FE  ; XREF OUT: 0xFFF4D7FE:sub_FFF4D7FE
  FFF2A6B4  FB22C4E9F9FF      mov.l   #asc_FFF9E9C4, r2; "        "  ; XREF OUT: 0xFFF9E9C4:asc_FFF9E9C4
  FFF2A6BA  EF01              mov.l   sp, r1
  FFF2A6BC  6683              mov.l   #8, r3
  FFF2A6BE  053D0F05          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF2A6C2  6101              cmp     #0, r1
  FFF2A6C4  211C              bne.b   loc_FFF2A6E0  ; XREF OUT: 0xFFF2A6E0:loc_FFF2A6E0
  FFF2A6C6  6040              sub     #4, sp
  FFF2A6C8  FB52BFD30000      mov.l   #byte_D3BF, r5  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF2A6CE  EC52              mov.l   [r5], r2
  FFF2A6D0  F80401            mov.b   #1, 14h+var_14[sp]
  FFF2A6D3  710104            add     #14h+var_10, sp, r1
  FFF2A6D6  6614              mov.l   #1, r4
  FFF2A6D8  6603              mov.l   #0, r3
  FFF2A6DA  05C4A9FF          bsr.a   sub_FFF2509E  ; XREF OUT: 0xFFF2509E:sub_FFF2509E
  FFF2A6DE  6240              add     #4, sp
loc_FFF2A6E0:
  ; XREF IN: 0xFFF2A6C4(Code_Near_Jump)
  FFF2A6E0  6673              mov.l   #7, r3
loc_FFF2A6E2:
  ; XREF IN: 0xFFF2A6AA(Code_Near_Jump)
  FFF2A6E2  EF02              mov.l   sp, r2
  FFF2A6E4  EF61              mov.l   r6, r1
  FFF2A6E6  7F8F              smovf
  FFF2A6E8  EF01              mov.l   sp, r1
  FFF2A6EA  754210            mov.l   #10h, r2
  FFF2A6ED  05783002          bsr.a   sub_FFF4D765  ; XREF OUT: 0xFFF4D765:sub_FFF4D765
  FFF2A6F1  EF01              mov.l   sp, r1
  FFF2A6F3  6682              mov.l   #8, r2
  FFF2A6F5  395AFF            bsr.w   sub_FFF2A64F  ; XREF OUT: 0xFFF2A64F:sub_FFF2A64F
  FFF2A6F8  711300            add     #0, r1, r3
  FFF2A6FB  210C              bne.b   loc_FFF2A707  ; XREF OUT: 0xFFF2A707:loc_FFF2A707
  FFF2A6FD  EF01              mov.l   sp, r1
  FFF2A6FF  6682              mov.l   #8, r2
  FFF2A701  052B3002          bsr.a   sub_FFF4D72C  ; XREF OUT: 0xFFF4D72C:sub_FFF4D72C
  FFF2A705  6683              mov.l   #8, r3
loc_FFF2A707:
  ; XREF IN: 0xFFF2A6FB(Code_Near_Jump)
  FFF2A707  716108            add     #8, r6, r1
  FFF2A70A  EF02              mov.l   sp, r2
  FFF2A70C  7F8F              smovf
  FFF2A70E  3F6605            rtsd    #14h, r6-r6
