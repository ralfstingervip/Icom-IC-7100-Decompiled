; ============================================================================
; Function: sub_FFF6462B
; Address:  0xFFF6462B - 0xFFF64684 (size=89 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF61CD8 (sub_FFF61CBE) [Code_Near_Call]
;   <- 0xFFF62A40 (sub_FFF628F9) [Code_Near_Call]
;   <- 0xFFF62AB1 (sub_FFF628F9) [Code_Near_Call]
;   <- 0xFFF62CA6 (sub_FFF62B00) [Code_Near_Call]
;   <- 0xFFF62D29 (sub_FFF62B00) [Code_Near_Call]
;   <- 0xFFF63764 (sub_FFF636E1) [Code_Near_Call]
;   <- 0xFFF63C67 (sub_FFF63BCD) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF6276A (sub_FFF6276A) [Code_Near_Call]
;   -> 0xFFF0068C (sub_FFF0068C) [Code_Near_Call]
;   -> 0xFFF643E3 (sub_FFF643E3) [Code_Near_Call]
;   -> 0xFFF62688 (sub_FFF62688) [Code_Near_Call]
;   -> 0xFFF00650 (sub_FFF00650) [Code_Near_Call]
; ============================================================================

sub_FFF6462B:
  ; XREF IN: 0xFFF61CD8(Code_Near_Call), 0xFFF62A40(Code_Near_Call), 0xFFF62AB1(Code_Near_Call), 0xFFF62CA6(Code_Near_Call), 0xFFF62D29(Code_Near_Call), 0xFFF63764(Code_Near_Call), 0xFFF63C67(Code_Near_Call)
  FFF6462B  6E68              pushm   r6-r8
  FFF6462D  6080              sub     #8, sp
  FFF6462F  EF17              mov.l   r1, r7
  FFF64631  6606              mov.l   #0, r6
  FFF64633  EF34              mov.l   r3, r4
  FFF64635  EF28              mov.l   r2, r8
  FFF64637  EF01              mov.l   sp, r1
  FFF64639  EF62              mov.l   r6, r2
  FFF6463B  EF73              mov.l   r7, r3
  FFF6463D  392DE1            bsr.w   sub_FFF6276A  ; XREF OUT: 0xFFF6276A:sub_FFF6276A
  FFF64640  6101              cmp     #0, r1
  FFF64642  203D              beq.b   loc_FFF6467F  ; XREF OUT: 0xFFF6467F:loc_FFF6467F
  FFF64644  A80C              mov.l   8+var_4[sp], r4
  FFF64646  6244              add     #4, r4
  FFF64648  7554EE            cmp     #-12h, r4
  FFF6464B  2505              bleu.b  loc_FFF64650  ; XREF OUT: 0xFFF64650:loc_FFF64650
  FFF6464D  3E01EA            mov.l   #-16h, 8+var_4[sp]
loc_FFF64650:
  ; XREF IN: 0xFFF6464B(Code_Near_Jump)
  FFF64650  66A1              mov.l   #0Ah, r1
  FFF64652  053AC0F9          bsr.a   sub_FFF0068C  ; XREF OUT: 0xFFF0068C:sub_FFF0068C
  FFF64656  A80C              mov.l   8+var_4[sp], r4
  FFF64658  EC03              mov.l   8+var_8[sp], r3
  FFF6465A  6244              add     #4, r4
  FFF6465C  FB221D190100      mov.l   #byte_1191D, r2  ; XREF OUT: 0x0001191D:byte_1191D
  FFF64662  EF71              mov.l   r7, r1
  FFF64664  397FFD            bsr.w   sub_FFF643E3  ; XREF OUT: 0xFFF643E3:sub_FFF643E3
  FFF64667  711600            add     #0, r1, r6
  FFF6466A  210F              bne.b   loc_FFF64679  ; XREF OUT: 0xFFF64679:loc_FFF64679
  FFF6466C  FB221D190100      mov.l   #byte_1191D, r2  ; XREF OUT: 0x0001191D:byte_1191D
  FFF64672  EF81              mov.l   r8, r1
  FFF64674  3914E0            bsr.w   sub_FFF62688  ; XREF OUT: 0xFFF62688:sub_FFF62688
  FFF64677  EF16              mov.l   r1, r6
loc_FFF64679:
  ; XREF IN: 0xFFF6466A(Code_Near_Jump)
  FFF64679  66A1              mov.l   #0Ah, r1
  FFF6467B  05D5BFF9          bsr.a   sub_FFF00650  ; XREF OUT: 0xFFF00650:sub_FFF00650
loc_FFF6467F:
  ; XREF IN: 0xFFF64642(Code_Near_Jump)
  FFF6467F  5B61              movu.b  r6, r1
  FFF64681  3F6805            rtsd    #14h, r6-r8
