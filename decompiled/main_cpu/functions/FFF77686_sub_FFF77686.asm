; ============================================================================
; Function: sub_FFF77686
; Address:  0xFFF77686 - 0xFFF77733 (size=173 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF786AF (sub_FFF78653) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF773E7 (sub_FFF773E7) [Code_Near_Call]
;   -> 0xFFF7741B (sub_FFF7741B) [Code_Near_Call]
; ============================================================================

sub_FFF77686:
  ; XREF IN: 0xFFF786AF(Code_Near_Call)
  FFF77686  6E69              pushm   r6-r9
  FFF77688  FB52EC2B0000      mov.l   #byte_2BEC, r5  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF7768E  EC56              mov.l   [r5], r6
  FFF77690  EF19              mov.l   r1, r9
  FFF77692  ED6806            mov.l   18h[r6], r8
  FFF77695  A96F              mov.l   14h[r6], r7
  FFF77697  389200            bra.w   loc_FFF77729  ; XREF OUT: 0xFFF77729:loc_FFF77729
loc_FFF7769A:
  ; XREF IN: 0xFFF7772B(Code_Near_Jump)
  FFF7769A  ABFB              mov.l   3Ch[r7], r3
  FFF7769C  06857903          cmp     0Ch[r7].l, r9
  FFF776A0  3B8400            bne.w   loc_FFF77724  ; XREF OUT: 0xFFF77724:loc_FFF77724
  FFF776A3  A8F5              mov.l   8[r7], r5
  FFF776A5  FB1AF5B9          mov.l   #-460Bh, r1
  FFF776A9  6105              cmp     #0, r5
  FFF776AB  2B05              ble.b   loc_FFF776B0  ; XREF OUT: 0xFFF776B0:loc_FFF776B0
  FFF776AD  388300            bra.w   loc_FFF77730  ; XREF OUT: 0xFFF77730:loc_FFF77730
loc_FFF776B0:
  ; XREF IN: 0xFFF776AB(Code_Near_Jump)
  FFF776B0  EF71              mov.l   r7, r1
  FFF776B2  3935FD            bsr.w   sub_FFF773E7  ; XREF OUT: 0xFFF773E7:sub_FFF773E7
  FFF776B5  AB7D              mov.l   34h[r7], r5
  FFF776B7  6603              mov.l   #0, r3
  FFF776B9  A954              mov.l   10h[r5], r4
  FFF776BB  EF32              mov.l   r3, r2
  FFF776BD  A945              mov.l   10h[r4], r5
  FFF776BF  EF71              mov.l   r7, r1
  FFF776C1  7F15              jsr     r5
  FFF776C3  EF71              mov.l   r7, r1
  FFF776C5  3956FD            bsr.w   sub_FFF7741B  ; XREF OUT: 0xFFF7741B:sub_FFF7741B
  FFF776C8  ABFB              mov.l   3Ch[r7], r3
  FFF776CA  F97603FF          mov.l   #-1, 0Ch[r7]
  FFF776CE  ACFD              mov.l   4Ch[r7], r5
  FFF776D0  6105              cmp     #0, r5
  FFF776D2  201F              beq.b   loc_FFF776F1  ; XREF OUT: 0xFFF776F1:loc_FFF776F1
  FFF776D4  AC7C              mov.l   44h[r7], r4
  FFF776D6  ACF5              mov.l   48h[r7], r5
  FFF776D8  6104              cmp     #0, r4
  FFF776DA  17                beq.s   loc_FFF776E1  ; XREF OUT: 0xFFF776E1:loc_FFF776E1
  FFF776DB  A4C5              mov.l   r5, 48h[r4]
  FFF776DD  AC7C              mov.l   44h[r7], r4
  FFF776DF  ACF5              mov.l   48h[r7], r5
loc_FFF776E1:
  ; XREF IN: 0xFFF776DA(Code_Near_Jump)
  FFF776E1  6105              cmp     #0, r5
  FFF776E3  14                beq.s   loc_FFF776E7  ; XREF OUT: 0xFFF776E7:loc_FFF776E7
  FFF776E4  A45C              mov.l   r4, 44h[r5]
  FFF776E6  0D                bra.s   loc_FFF776EB  ; XREF OUT: 0xFFF776EB:loc_FFF776EB
loc_FFF776E7:
  ; XREF IN: 0xFFF776E3(Code_Near_Jump)
  FFF776E7  ACFD              mov.l   4Ch[r7], r5
  FFF776E9  E354              mov.l   r4, [r5]
loc_FFF776EB:
  ; XREF IN: 0xFFF776E6(Code_Near_Jump)
  FFF776EB  3EF100            mov.l   #0, 44h[r7]
  FFF776EE  3EF200            mov.l   #0, 48h[r7]
loc_FFF776F1:
  ; XREF IN: 0xFFF776D2(Code_Near_Jump)
  FFF776F1  3EF300            mov.l   #0, 4Ch[r7]
  FFF776F4  ABFD              mov.l   3Ch[r7], r5
  FFF776F6  AC74              mov.l   40h[r7], r4
  FFF776F8  6105              cmp     #0, r5
  FFF776FA  14                beq.s   loc_FFF776FE  ; XREF OUT: 0xFFF776FE:loc_FFF776FE
  FFF776FB  A454              mov.l   r4, 40h[r5]
  FFF776FD  0B                bra.s   loc_FFF77700  ; XREF OUT: 0xFFF77700:loc_FFF77700
loc_FFF776FE:
  ; XREF IN: 0xFFF776FA(Code_Near_Jump)
  FFF776FE  A1E4              mov.l   r4, 18h[r6]
loc_FFF77700:
  ; XREF IN: 0xFFF776FD(Code_Near_Jump)
  FFF77700  AC75              mov.l   40h[r7], r5
  FFF77702  ABFC              mov.l   3Ch[r7], r4
  FFF77704  6105              cmp     #0, r5
  FFF77706  14                beq.s   loc_FFF7770A  ; XREF OUT: 0xFFF7770A:loc_FFF7770A
  FFF77707  A3DC              mov.l   r4, 3Ch[r5]
  FFF77709  0B                bra.s   loc_FFF7770C  ; XREF OUT: 0xFFF7770C:loc_FFF7770C
loc_FFF7770A:
  ; XREF IN: 0xFFF77706(Code_Near_Jump)
  FFF7770A  A16C              mov.l   r4, 14h[r6]
loc_FFF7770C:
  ; XREF IN: 0xFFF77709(Code_Near_Jump)
  FFF7770C  660F              mov.l   #0, r15
  FFF7770E  E77F10            mov.l   r15, 40h[r7]
  FFF77711  E77F0F            mov.l   r15, 3Ch[r7]
  FFF77714  E5670610          mov.l   18h[r6], 40h[r7]
  FFF77718  A1E7              mov.l   r7, 18h[r6]
  FFF7771A  AC75              mov.l   40h[r7], r5
  FFF7771C  6105              cmp     #0, r5
  FFF7771E  14                beq.s   loc_FFF77722  ; XREF OUT: 0xFFF77722:loc_FFF77722
  FFF7771F  A3DF              mov.l   r7, 3Ch[r5]
  FFF77721  0B                bra.s   loc_FFF77724  ; XREF OUT: 0xFFF77724:loc_FFF77724
loc_FFF77722:
  ; XREF IN: 0xFFF7771E(Code_Near_Jump)
  FFF77722  A16F              mov.l   r7, 14h[r6]
loc_FFF77724:
  ; XREF IN: 0xFFF776A0(Code_Near_Jump), 0xFFF77721(Code_Near_Jump)
  FFF77724  4787              cmp     r8, r7
  FFF77726  10                beq.s   loc_FFF7772E  ; XREF OUT: 0xFFF7772E:loc_FFF7772E
  FFF77727  EF37              mov.l   r3, r7
loc_FFF77729:
  ; XREF IN: 0xFFF77697(Code_Near_Jump)
  FFF77729  6107              cmp     #0, r7
  FFF7772B  3B6FFF            bne.w   loc_FFF7769A  ; XREF OUT: 0xFFF7769A:loc_FFF7769A
loc_FFF7772E:
  ; XREF IN: 0xFFF77726(Code_Near_Jump)
  FFF7772E  6601              mov.l   #0, r1
loc_FFF77730:
  ; XREF IN: 0xFFF776AD(Code_Near_Jump)
  FFF77730  3F6904            rtsd    #10h, r6-r9
