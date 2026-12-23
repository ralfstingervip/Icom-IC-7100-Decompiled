; ============================================================================
; Function: sub_FFF5649F
; Address:  0xFFF5649F - 0xFFF56523 (size=132 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF5C042 (sub_FFF5C02F) [Code_Near_Call]
;   <- 0xFFF5C05C (sub_FFF5C048) [Code_Near_Call]
;   <- 0xFFF5C074 (sub_FFF5C062) [Code_Near_Call]
;   <- 0xFFF5C08C (sub_FFF5C07A) [Code_Near_Call]
;   <- 0xFFF5C0A6 (sub_FFF5BBBF) [Code_Near_Call]
;   <- 0xFFF5C0C0 (sub_FFF5B49D) [Code_Near_Call]
; ============================================================================

sub_FFF5649F:
  ; XREF IN: 0xFFF5C042(Code_Near_Call), 0xFFF5C05C(Code_Near_Call), 0xFFF5C074(Code_Near_Call), 0xFFF5C08C(Code_Near_Call), 0xFFF5C0A6(Code_Near_Call), 0xFFF5C0C0(Code_Near_Call)
  FFF5649F  7EA6              push.l  r6
  FFF564A1  EF16              mov.l   r1, r6
  FFF564A3  5815              movu.b  [r1], r5
  FFF564A5  B211              movu.b  8[r1], r1
  FFF564A7  6105              cmp     #0, r5
  FFF564A9  FCDB20            sceq.l  r2
  FFF564AC  B0E5              movu.b  2[r6], r5
  FFF564AE  B164              movu.b  4[r6], r4
  FFF564B0  6105              cmp     #0, r5
  FFF564B2  2125              bne.b   loc_FFF564D7  ; XREF OUT: 0xFFF564D7:loc_FFF564D7
  FFF564B4  6104              cmp     #0, r4
  FFF564B6  17                beq.s   loc_FFF564BD  ; XREF OUT: 0xFFF564BD:loc_FFF564BD
  FFF564B7  6134              cmp     #3, r4
  FFF564B9  2011              beq.b   loc_FFF564CA  ; XREF OUT: 0xFFF564CA:loc_FFF564CA
  FFF564BB  2E63              bra.b   loc_FFF5651E  ; XREF OUT: 0xFFF5651E:loc_FFF5651E
loc_FFF564BD:
  ; XREF IN: 0xFFF564B6(Code_Near_Jump)
  FFF564BD  FB527076F8FF      mov.l   #byte_FFF87670, r5; BE32 fn -> 0xFFF4E5B0  ; XREF OUT: 0xFFF87670:byte_FFF87670
  FFF564C3  FE625F            mov.l   [r2, r5], r15
  FFF564C6  6603              mov.l   #0, r3
  FFF564C8  2E23              bra.b   loc_FFF564EB  ; XREF OUT: 0xFFF564EB:loc_FFF564EB
loc_FFF564CA:
  ; XREF IN: 0xFFF564B9(Code_Near_Jump)
  FFF564CA  FB527076F8FF      mov.l   #byte_FFF87670, r5; BE32 fn -> 0xFFF4E5B0  ; XREF OUT: 0xFFF87670:byte_FFF87670
  FFF564D0  FE625F            mov.l   [r2, r5], r15
  FFF564D3  6603              mov.l   #0, r3
  FFF564D5  2E37              bra.b   loc_FFF5650C  ; XREF OUT: 0xFFF5650C:loc_FFF5650C
loc_FFF564D7:
  ; XREF IN: 0xFFF564B2(Code_Near_Jump)
  FFF564D7  6104              cmp     #0, r4
  FFF564D9  17                beq.s   loc_FFF564E0  ; XREF OUT: 0xFFF564E0:loc_FFF564E0
  FFF564DA  6134              cmp     #3, r4
  FFF564DC  2025              beq.b   loc_FFF56501  ; XREF OUT: 0xFFF56501:loc_FFF56501
  FFF564DE  2E40              bra.b   loc_FFF5651E  ; XREF OUT: 0xFFF5651E:loc_FFF5651E
loc_FFF564E0:
  ; XREF IN: 0xFFF564D9(Code_Near_Jump)
  FFF564E0  FB526876F8FF      mov.l   #byte_FFF87668, r5; BE32 fn -> 0xFFF4E5D2  ; XREF OUT: 0xFFF87668:byte_FFF87668
  FFF564E6  FE625F            mov.l   [r2, r5], r15
  FFF564E9  6603              mov.l   #0, r3
loc_FFF564EB:
  ; XREF IN: 0xFFF564C8(Code_Near_Jump)
  FFF564EB  EF14              mov.l   r1, r4
  FFF564ED  75141E            mul     #1Eh, r4
  FFF564F0  73351DB601        add     #1B61Dh, r3, r5
  FFF564F5  FF2154            add     r5, r4, r1
  FFF564F8  4331              sub     r3, r1
  FFF564FA  75431E            mov.l   #1Eh, r3
  FFF564FD  A8EA              mov.l   0Ch[r6], r2
  FFF564FF  2E1D              bra.b   loc_FFF5651C  ; XREF OUT: 0xFFF5651C:loc_FFF5651C
loc_FFF56501:
  ; XREF IN: 0xFFF564DC(Code_Near_Jump)
  FFF56501  FB526876F8FF      mov.l   #byte_FFF87668, r5; BE32 fn -> 0xFFF4E5D2  ; XREF OUT: 0xFFF87668:byte_FFF87668
  FFF56507  FE625F            mov.l   [r2, r5], r15
  FFF5650A  6603              mov.l   #0, r3
loc_FFF5650C:
  ; XREF IN: 0xFFF564D5(Code_Near_Jump)
  FFF5650C  6C41              shll    #4, r1
  FFF5650E  7335D5C101        add     #1C1D5h, r3, r5
  FFF56513  4B51              add     r5, r1
  FFF56515  4331              sub     r3, r1
  FFF56517  754310            mov.l   #10h, r3
  FFF5651A  A8EA              mov.l   0Ch[r6], r2
loc_FFF5651C:
  ; XREF IN: 0xFFF564FF(Code_Near_Jump)
  FFF5651C  7F1F              jsr     r15
loc_FFF5651E:
  ; XREF IN: 0xFFF564BB(Code_Near_Jump), 0xFFF564DE(Code_Near_Jump)
  FFF5651E  B069              movu.b  1[r6], r1
  FFF56520  3F6601            rtsd    #4, r6-r6
