; ============================================================================
; Function: sub_FFF72066
; Address:  0xFFF72066 - 0xFFF720B5 (size=79 bytes, chunks=1)
; Callers (20):
;   <- 0xFFF720D2 (sub_FFF720B5) [Code_Near_Call]
;   <- 0xFFF723D5 (sub_FFF72370) [Code_Near_Call]
;   <- 0xFFF72488 (sub_FFF723E2) [Code_Near_Call]
;   <- 0xFFF72E34 (sub_FFF72CBC) [Code_Near_Call]
;   <- 0xFFF730A3 (sub_FFF7302B) [Code_Near_Call]
;   <- 0xFFF73A9A (sub_FFF738C0) [Code_Near_Call]
;   <- 0xFFF73AD8 (sub_FFF738C0) [Code_Near_Call]
;   <- 0xFFF74426 (sub_FFF7420A) [Code_Near_Call]
;   <- 0xFFF74438 (sub_FFF7420A) [Code_Near_Call]
;   <- 0xFFF74595 (sub_FFF7420A) [Code_Near_Call]
;   <- 0xFFF74682 (sub_FFF745AD) [Code_Near_Call]
;   <- 0xFFF74696 (sub_FFF745AD) [Code_Near_Call]
;   <- 0xFFF74830 (sub_FFF747FB) [Code_Near_Call]
;   <- 0xFFF74994 (sub_FFF748B9) [Code_Near_Call]
;   <- 0xFFF749BF (sub_FFF748B9) [Code_Near_Call]
;   <- 0xFFF74B23 (sub_FFF74A9C) [Code_Near_Call]
;   <- 0xFFF74B88 (sub_FFF74B29) [Code_Near_Call]
;   <- 0xFFF74B97 (sub_FFF74B29) [Code_Near_Call]
;   <- 0xFFF7530D (sub_FFF752B1) [Code_Near_Call]
;   <- 0xFFF758AE (sub_FFF7572D) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF77A28 (sub_FFF77A28) [Code_Near_Call]
;   -> 0xFFF7A5CA (sub_FFF7A5CA) [Code_Near_Call]
;   -> 0xFFF772ED (sub_FFF772ED) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9F652: 'FAT: write failed on block 0x%x(dev 0x%x)\n'
; ============================================================================

sub_FFF72066:
  ; XREF IN: 0xFFF720D2(Code_Near_Call), 0xFFF723D5(Code_Near_Call), 0xFFF72488(Code_Near_Call), 0xFFF72E34(Code_Near_Call), 0xFFF730A3(Code_Near_Call), 0xFFF73A9A(Code_Near_Call), 0xFFF73AD8(Code_Near_Call), 0xFFF74426(Code_Near_Call), ... (+12)
  FFF72066  6E67              pushm   r6-r7
  FFF72068  EC14              mov.l   [r1], r4
  FFF7206A  EF17              mov.l   r1, r7
  FFF7206C  6606              mov.l   #0, r6
  FFF7206E  6104              cmp     #0, r4
  FFF72070  2040              beq.b   loc_FFF720B0  ; XREF OUT: 0xFFF720B0:loc_FFF720B0
  FFF72072  B945              movu.w  8[r4], r5
  FFF72074  76253004          and     #430h, r5
  FFF72078  76051004          cmp     #410h, r5
  FFF7207C  17                beq.s   loc_FFF72083  ; XREF OUT: 0xFFF72083:loc_FFF72083
  FFF7207D  76052004          cmp     #420h, r5
  FFF72081  2129              bne.b   loc_FFF720AA  ; XREF OUT: 0xFFF720AA:loc_FFF720AA
loc_FFF72083:
  ; XREF IN: 0xFFF7207C(Code_Near_Jump)
  FFF72083  EF71              mov.l   r7, r1
  FFF72085  05A35900          bsr.a   sub_FFF77A28  ; XREF OUT: 0xFFF77A28:sub_FFF77A28
  FFF72089  6606              mov.l   #0, r6
  FFF7208B  06857102          cmp     8[r7].l, r1
  FFF7208F  201B              beq.b   loc_FFF720AA  ; XREF OUT: 0xFFF720AA:loc_FFF720AA
  FFF72091  EC75              mov.l   [r7], r5
  FFF72093  F45A              push.l  [r5]
  FFF72095  F57A03            push.l  0Ch[r7]
  FFF72098  FB5252F6F9FF      mov.l   #aFatWriteFailed, r5; "FAT: write failed on block 0x%x(dev 0x%"...  ; XREF OUT: 0xFFF9F652:aFatWriteFailed
  FFF7209E  7EA5              push.l  r5
  FFF720A0  052A8500          bsr.a   sub_FFF7A5CA  ; XREF OUT: 0xFFF7A5CA:sub_FFF7A5CA
  FFF720A4  62C0              add     #0Ch, sp
  FFF720A6  FB6AFFB9          mov.l   #-4601h, r6
loc_FFF720AA:
  ; XREF IN: 0xFFF72081(Code_Near_Jump), 0xFFF7208F(Code_Near_Jump)
  FFF720AA  EF71              mov.l   r7, r1
  FFF720AC  05415200          bsr.a   sub_FFF772ED  ; XREF OUT: 0xFFF772ED:sub_FFF772ED
loc_FFF720B0:
  ; XREF IN: 0xFFF72070(Code_Near_Jump)
  FFF720B0  EF61              mov.l   r6, r1
  FFF720B2  3F6702            rtsd    #8, r6-r7
