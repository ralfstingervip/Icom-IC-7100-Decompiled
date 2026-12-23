; ============================================================================
; Function: sub_FFF4F197
; Address:  0xFFF4F197 - 0xFFF4F20F (size=120 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF5ABA6 (sub_FFF5AB8E) [Code_Near_Call]
;   <- 0xFFF5ABC6 (sub_FFF5ABAC) [Code_Near_Call]
; ============================================================================

sub_FFF4F197:
  ; XREF IN: 0xFFF5ABA6(Code_Near_Call), 0xFFF5ABC6(Code_Near_Call)
  FFF4F197  7EA6              push.l  r6
  FFF4F199  EF16              mov.l   r1, r6
  FFF4F19B  5815              movu.b  [r1], r5
  FFF4F19D  B111              movu.b  4[r1], r1
  FFF4F19F  6105              cmp     #0, r5
  FFF4F1A1  FCDB20            sceq.l  r2
  FFF4F1A4  B0E5              movu.b  2[r6], r5
  FFF4F1A6  B0EC              movu.b  3[r6], r4
  FFF4F1A8  6105              cmp     #0, r5
  FFF4F1AA  2125              bne.b   loc_FFF4F1CF  ; XREF OUT: 0xFFF4F1CF:loc_FFF4F1CF
  FFF4F1AC  6104              cmp     #0, r4
  FFF4F1AE  17                beq.s   loc_FFF4F1B5  ; XREF OUT: 0xFFF4F1B5:loc_FFF4F1B5
  FFF4F1AF  6114              cmp     #1, r4
  FFF4F1B1  2011              beq.b   loc_FFF4F1C2  ; XREF OUT: 0xFFF4F1C2:loc_FFF4F1C2
  FFF4F1B3  2E57              bra.b   loc_FFF4F20A  ; XREF OUT: 0xFFF4F20A:loc_FFF4F20A
loc_FFF4F1B5:
  ; XREF IN: 0xFFF4F1AE(Code_Near_Jump)
  FFF4F1B5  FB527076F8FF      mov.l   #byte_FFF87670, r5; BE32 fn -> 0xFFF4E5B0  ; XREF OUT: 0xFFF87670:byte_FFF87670
  FFF4F1BB  FE625F            mov.l   [r2, r5], r15
  FFF4F1BE  6603              mov.l   #0, r3
  FFF4F1C0  2E23              bra.b   loc_FFF4F1E3  ; XREF OUT: 0xFFF4F1E3:loc_FFF4F1E3
loc_FFF4F1C2:
  ; XREF IN: 0xFFF4F1B1(Code_Near_Jump)
  FFF4F1C2  FB527076F8FF      mov.l   #byte_FFF87670, r5; BE32 fn -> 0xFFF4E5B0  ; XREF OUT: 0xFFF87670:byte_FFF87670
  FFF4F1C8  FE625F            mov.l   [r2, r5], r15
  FFF4F1CB  6603              mov.l   #0, r3
  FFF4F1CD  2E2C              bra.b   loc_FFF4F1F9  ; XREF OUT: 0xFFF4F1F9:loc_FFF4F1F9
loc_FFF4F1CF:
  ; XREF IN: 0xFFF4F1AA(Code_Near_Jump)
  FFF4F1CF  6104              cmp     #0, r4
  FFF4F1D1  17                beq.s   loc_FFF4F1D8  ; XREF OUT: 0xFFF4F1D8:loc_FFF4F1D8
  FFF4F1D2  6114              cmp     #1, r4
  FFF4F1D4  201A              beq.b   loc_FFF4F1EE  ; XREF OUT: 0xFFF4F1EE:loc_FFF4F1EE
  FFF4F1D6  2E34              bra.b   loc_FFF4F20A  ; XREF OUT: 0xFFF4F20A:loc_FFF4F20A
loc_FFF4F1D8:
  ; XREF IN: 0xFFF4F1D1(Code_Near_Jump)
  FFF4F1D8  FB526876F8FF      mov.l   #byte_FFF87668, r5; BE32 fn -> 0xFFF4E5D2  ; XREF OUT: 0xFFF87668:byte_FFF87668
  FFF4F1DE  FE625F            mov.l   [r2, r5], r15
  FFF4F1E1  6603              mov.l   #0, r3
loc_FFF4F1E3:
  ; XREF IN: 0xFFF4F1C0(Code_Near_Jump)
  FFF4F1E3  A8E2              mov.l   8[r6], r2
  FFF4F1E5  6C31              shll    #3, r1
  FFF4F1E7  7335C9B401        add     #1B4C9h, r3, r5
  FFF4F1EC  2E16              bra.b   loc_FFF4F202  ; XREF OUT: 0xFFF4F202:loc_FFF4F202
loc_FFF4F1EE:
  ; XREF IN: 0xFFF4F1D4(Code_Near_Jump)
  FFF4F1EE  FB526876F8FF      mov.l   #byte_FFF87668, r5; BE32 fn -> 0xFFF4E5D2  ; XREF OUT: 0xFFF87668:byte_FFF87668
  FFF4F1F4  FE625F            mov.l   [r2, r5], r15
  FFF4F1F7  6603              mov.l   #0, r3
loc_FFF4F1F9:
  ; XREF IN: 0xFFF4F1CD(Code_Near_Jump)
  FFF4F1F9  A8E2              mov.l   8[r6], r2
  FFF4F1FB  6C31              shll    #3, r1
  FFF4F1FD  733519B501        add     #1B519h, r3, r5
loc_FFF4F202:
  ; XREF IN: 0xFFF4F1EC(Code_Near_Jump)
  FFF4F202  4B51              add     r5, r1
  FFF4F204  4331              sub     r3, r1
  FFF4F206  6683              mov.l   #8, r3
  FFF4F208  7F1F              jsr     r15
loc_FFF4F20A:
  ; XREF IN: 0xFFF4F1B3(Code_Near_Jump), 0xFFF4F1D6(Code_Near_Jump)
  FFF4F20A  B069              movu.b  1[r6], r1
  FFF4F20C  3F6601            rtsd    #4, r6-r6
