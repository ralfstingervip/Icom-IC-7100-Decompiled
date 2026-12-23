; ============================================================================
; Function: sub_FFF1B387
; Address:  0xFFF1B387 - 0xFFF1B3E2 (size=91 bytes, chunks=1)
; Callers (36):
;   <- 0xFFF0F20D (sub_FFF0F1D8) [Code_Near_Call]
;   <- 0xFFF0F2C4 (sub_FFF0F289) [Code_Near_Call]
;   <- 0xFFF116B0 (sub_FFF11420) [Code_Near_Call]
;   <- 0xFFF116ED (sub_FFF11420) [Code_Near_Call]
;   <- 0xFFF11706 (sub_FFF11420) [Code_Near_Call]
;   <- 0xFFF1174F (sub_FFF11420) [Code_Near_Call]
;   <- 0xFFF11CF7 (sub_FFF11C5D) [Code_Near_Call]
;   <- 0xFFF12109 (sub_FFF1208F) [Code_Near_Call]
;   <- 0xFFF121B2 (sub_FFF12159) [Code_Near_Call]
;   <- 0xFFF12247 (sub_FFF121E0) [Code_Near_Call]
;   <- 0xFFF15D9F (sub_FFF15D58) [Code_Near_Call]
;   <- 0xFFF15EE7 (sub_FFF15E38) [Code_Near_Call]
;   <- 0xFFF16645 (sub_FFF16635) [Code_Near_Jump]
;   <- 0xFFF26160 (sub_FFF26150) [Code_Near_Call]
;   <- 0xFFF265AA (sub_FFF2652E) [Code_Near_Call]
;   <- 0xFFF2A682 (sub_FFF2A64F) [Code_Near_Call]
;   <- 0xFFF2ED66 (sub_FFF2E6C3) [Code_Near_Call]
;   <- 0xFFF2ED91 (sub_FFF2E6C3) [Code_Near_Call]
;   <- 0xFFF2EDE5 (sub_FFF2E6C3) [Code_Near_Call]
;   <- 0xFFF2EE47 (sub_FFF2E6C3) [Code_Near_Call]
;   <- 0xFFF2EFAE (sub_FFF2E6C3) [Code_Near_Call]
;   <- 0xFFF2F7B4 (sub_FFF2F777) [Code_Near_Call]
;   <- 0xFFF2F7F6 (sub_FFF2F777) [Code_Near_Call]
;   <- 0xFFF2F85E (sub_FFF2F813) [Code_Near_Call]
;   <- 0xFFF2F8E1 (sub_FFF2F87B) [Code_Near_Call]
;   <- 0xFFF2F928 (sub_FFF2F87B) [Code_Near_Call]
;   <- 0xFFF30189 (sub_FFF3006C) [Code_Near_Call]
;   <- 0xFFF30198 (sub_FFF3006C) [Code_Near_Call]
;   <- 0xFFF3024C (sub_FFF3006C) [Code_Near_Call]
;   <- 0xFFF303D4 (sub_FFF30325) [Code_Near_Call]
;   <- 0xFFF303E7 (sub_FFF30325) [Code_Near_Call]
;   <- 0xFFF30713 (sub_FFF306E7) [Code_Near_Call]
;   <- 0xFFF312B9 (sub_FFF31101) [Code_Near_Call]
;   <- 0xFFF31544 (sub_FFF312EB) [Code_Near_Call]
;   <- 0xFFF33BC3 (sub_FFF33A74) [Code_Near_Call]
;   <- 0xFFF4E0F1 (sub_FFF4E0DF) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1B3E2 (sub_FFF1B3E2) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; ============================================================================

sub_FFF1B387:
  ; XREF IN: 0xFFF0F20D(Code_Near_Call), 0xFFF0F2C4(Code_Near_Call), 0xFFF116B0(Code_Near_Call), 0xFFF116ED(Code_Near_Call), 0xFFF11706(Code_Near_Call), 0xFFF1174F(Code_Near_Call), 0xFFF11CF7(Code_Near_Call), 0xFFF12109(Code_Near_Call), ... (+28)
  FFF1B387  6E6D              pushm   r6-r13
  FFF1B389  6040              sub     #4, sp
  FFF1B38B  5B2C              movu.b  r2, r12
  FFF1B38D  6609              mov.l   #0, r9
  FFF1B38F  EF97              mov.l   r9, r7
  FFF1B391  E30C              mov.l   r12, 4+var_4[sp]
  FFF1B393  EF1B              mov.l   r1, r11
  FFF1B395  5B3D              movu.b  r3, r13
  FFF1B397  FB62F8E2F9FF      mov.l   #unk_FFF9E2F8, r6  ; XREF OUT: 0xFFF9E2F8:unk_FFF9E2F8
  FFF1B39D  2E34              bra.b   loc_FFF1B3D1  ; XREF OUT: 0xFFF1B3D1:loc_FFF1B3D1
loc_FFF1B39F:
  ; XREF IN: 0xFFF1B3D6(Code_Near_Jump)
  FFF1B39F  FF2AB7            add     r11, r7, r10
  FFF1B3A2  EFA1              mov.l   r10, r1
  FFF1B3A4  393E00            bsr.w   sub_FFF1B3E2  ; XREF OUT: 0xFFF1B3E2:sub_FFF1B3E2
  FFF1B3A7  717801            add     #1, r7, r8
  FFF1B3AA  6101              cmp     #0, r1
  FFF1B3AC  210D              bne.b   loc_FFF1B3B9  ; XREF OUT: 0xFFF1B3B9:loc_FFF1B3B9
  FFF1B3AE  58A5              movu.b  [r10], r5
  FFF1B3B0  755520            cmp     #20h, r5 ; ' '
  FFF1B3B3  201C              beq.b   loc_FFF1B3CF  ; XREF OUT: 0xFFF1B3CF:loc_FFF1B3CF
  FFF1B3B5  EF89              mov.l   r8, r9
  FFF1B3B7  2E18              bra.b   loc_FFF1B3CF  ; XREF OUT: 0xFFF1B3CF:loc_FFF1B3CF
loc_FFF1B3B9:
  ; XREF IN: 0xFFF1B3AC(Code_Near_Jump)
  FFF1B3B9  611D              cmp     #1, r13
  FFF1B3BB  210F              bne.b   loc_FFF1B3CA  ; XREF OUT: 0xFFF1B3CA:loc_FFF1B3CA
  FFF1B3BD  EFA1              mov.l   r10, r1
  FFF1B3BF  6623              mov.l   #2, r3
  FFF1B3C1  EF62              mov.l   r6, r2
  FFF1B3C3  05380206          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF1B3C7  6101              cmp     #0, r1
  FFF1B3C9  14                beq.s   loc_FFF1B3CD  ; XREF OUT: 0xFFF1B3CD:loc_FFF1B3CD
loc_FFF1B3CA:
  ; XREF IN: 0xFFF1B3BB(Code_Near_Jump)
  FFF1B3CA  717902            add     #2, r7, r9
loc_FFF1B3CD:
  ; XREF IN: 0xFFF1B3C9(Code_Near_Jump)
  FFF1B3CD  6218              add     #1, r8
loc_FFF1B3CF:
  ; XREF IN: 0xFFF1B3B3(Code_Near_Jump), 0xFFF1B3B7(Code_Near_Jump)
  FFF1B3CF  EF87              mov.l   r8, r7
loc_FFF1B3D1:
  ; XREF IN: 0xFFF1B39D(Code_Near_Jump)
  FFF1B3D1  5B77              movu.b  r7, r7
  FFF1B3D3  068407            cmp     [sp].l, r7
  FFF1B3D6  29C9              blt.b   loc_FFF1B39F  ; XREF OUT: 0xFFF1B39F:loc_FFF1B39F
  FFF1B3D8  5B99              movu.b  r9, r9
  FFF1B3DA  FC179C            min     r9, r12
  FFF1B3DD  5BC1              movu.b  r12, r1
  FFF1B3DF  3F6D09            rtsd    #24h, r6-r13
