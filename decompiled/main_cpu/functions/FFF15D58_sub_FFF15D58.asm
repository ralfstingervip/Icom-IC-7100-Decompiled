; ============================================================================
; Function: sub_FFF15D58
; Address:  0xFFF15D58 - 0xFFF15DD7 (size=127 bytes, chunks=1)
; Callers (9):
;   <- 0xFFF15AEF (sub_FFF158E9) [Code_Near_Call]
;   <- 0xFFF15B32 (sub_FFF158E9) [Code_Near_Call]
;   <- 0xFFF15BAD (sub_FFF158E9) [Code_Near_Call]
;   <- 0xFFF15C28 (sub_FFF15BE8) [Code_Near_Call]
;   <- 0xFFF16714 (sub_FFF166C2) [Code_Near_Call]
;   <- 0xFFF23D93 (sub_FFF23D86) [Code_Near_Call]
;   <- 0xFFF23E95 (sub_FFF23E4F) [Code_Near_Call]
;   <- 0xFFF23F04 (sub_FFF23E4F) [Code_Near_Call]
;   <- 0xFFF23F55 (sub_FFF23F53) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF1B3E2 (sub_FFF1B3E2) [Code_Near_Call]
;   -> 0xFFF1B387 (sub_FFF1B387) [Code_Near_Call]
;   -> 0xFFF14587 (sub_FFF14587) [Code_Near_Call]
; ============================================================================

sub_FFF15D58:
  ; XREF IN: 0xFFF15AEF(Code_Near_Call), 0xFFF15B32(Code_Near_Call), 0xFFF15BAD(Code_Near_Call), 0xFFF15C28(Code_Near_Call), 0xFFF16714(Code_Near_Call), 0xFFF23D93(Code_Near_Call), 0xFFF23E95(Code_Near_Call), 0xFFF23F04(Code_Near_Call), ... (+1)
  FFF15D58  6E69              pushm   r6-r9
  FFF15D5A  FB92E0050000      mov.l   #byte_5E0, r9  ; XREF OUT: 0x000005E0:byte_5E0
  FFF15D60  5B11              movu.b  r1, r1
  FFF15D62  599604            movu.b  4[r9], r6
  FFF15D65  6101              cmp     #0, r1
  FFF15D67  200F              beq.b   loc_FFF15D76  ; XREF OUT: 0xFFF15D76:loc_FFF15D76
  FFF15D69  FB4240050000      mov.l   #byte_540, r4  ; XREF OUT: 0x00000540:byte_540
  FFF15D6F  5845              movu.b  [r4], r5
  FFF15D71  6175              cmp     #7, r5
  FFF15D73  1B                bne.s   loc_FFF15D76  ; XREF OUT: 0xFFF15D76:loc_FFF15D76
  FFF15D74  6016              sub     #1, r6
loc_FFF15D76:
  ; XREF IN: 0xFFF15D67(Code_Near_Jump), 0xFFF15D73(Code_Near_Jump)
  FFF15D76  EC91              mov.l   [r9], r1
  FFF15D78  5B66              movu.b  r6, r6
  FFF15D7A  499105            add     5[r9], r1
  FFF15D7D  05655600          bsr.a   sub_FFF1B3E2  ; XREF OUT: 0xFFF1B3E2:sub_FFF1B3E2
  FFF15D81  EF13              mov.l   r1, r3
  FFF15D83  599705            movu.b  5[r9], r7
  FFF15D86  6614              mov.l   #1, r4
  FFF15D88  6101              cmp     #0, r1
  FFF15D8A  2120              bne.b   loc_FFF15DAA  ; XREF OUT: 0xFFF15DAA:loc_FFF15DAA
  FFF15D8C  717801            add     #1, r7, r8
  FFF15D8F  4768              cmp     r6, r8
  FFF15D91  2827              bge.b   loc_FFF15DB8  ; XREF OUT: 0xFFF15DB8:loc_FFF15DB8
  FFF15D93  599507            movu.b  7[r9], r5
  FFF15D96  6165              cmp     #6, r5
  FFF15D98  210F              bne.b   loc_FFF15DA7  ; XREF OUT: 0xFFF15DA7:loc_FFF15DA7
  FFF15D9A  599204            movu.b  4[r9], r2
  FFF15D9D  EC91              mov.l   [r9], r1
  FFF15D9F  05E85500          bsr.a   sub_FFF1B387  ; XREF OUT: 0xFFF1B387:sub_FFF1B387
  FFF15DA3  4718              cmp     r1, r8
  FFF15DA5  2A11              bgt.b   loc_FFF15DB6  ; XREF OUT: 0xFFF15DB6:loc_FFF15DB6
loc_FFF15DA7:
  ; XREF IN: 0xFFF15D98(Code_Near_Jump)
  FFF15DA7  6217              add     #1, r7
  FFF15DA9  0A                bra.s   loc_FFF15DB3  ; XREF OUT: 0xFFF15DB3:loc_FFF15DB3
loc_FFF15DAA:
  ; XREF IN: 0xFFF15D8A(Code_Near_Jump)
  FFF15DAA  717502            add     #2, r7, r5
  FFF15DAD  4765              cmp     r6, r5
  FFF15DAF  2809              bge.b   loc_FFF15DB8  ; XREF OUT: 0xFFF15DB8:loc_FFF15DB8
  FFF15DB1  6227              add     #2, r7
loc_FFF15DB3:
  ; XREF IN: 0xFFF15DA9(Code_Near_Jump)
  FFF15DB3  C79705            mov.b   r7, 5[r9]
loc_FFF15DB6:
  ; XREF IN: 0xFFF15DA5(Code_Near_Jump)
  FFF15DB6  6604              mov.l   #0, r4
loc_FFF15DB8:
  ; XREF IN: 0xFFF15D91(Code_Near_Jump), 0xFFF15DAF(Code_Near_Jump)
  FFF15DB8  599506            movu.b  6[r9], r5
  FFF15DBB  6115              cmp     #1, r5
  FFF15DBD  2115              bne.b   loc_FFF15DD2  ; XREF OUT: 0xFFF15DD2:loc_FFF15DD2
  FFF15DBF  6601              mov.l   #0, r1
  FFF15DC1  39C6E7            bsr.w   sub_FFF14587  ; XREF OUT: 0xFFF14587:sub_FFF14587
  FFF15DC4  6604              mov.l   #0, r4
  FFF15DC6  C79406            mov.b   r4, 6[r9]
  FFF15DC9  C79408            mov.b   r4, 8[r9]
  FFF15DCC  C79416            mov.b   r4, 16h[r9]
  FFF15DCF  C79415            mov.b   r4, 15h[r9]
loc_FFF15DD2:
  ; XREF IN: 0xFFF15DBD(Code_Near_Jump)
  FFF15DD2  EF41              mov.l   r4, r1
  FFF15DD4  3F6904            rtsd    #10h, r6-r9
