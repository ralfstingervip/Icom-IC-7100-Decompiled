; ============================================================================
; Function: sub_FFF0D89D
; Address:  0xFFF0D89D - 0xFFF0D8E7 (size=74 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0E2A8 (sub_FFF0C94B) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF0C2E8 (sub_FFF0C2E8) [Code_Near_Call]
;   -> 0xFFF0CE27 (sub_FFF0CE27) [Code_Near_Call]
;   -> 0xFFF0CEE9 (sub_FFF0CEE9) [Code_Near_Call]
;   -> 0xFFF0D1AF (sub_FFF0D1AF) [Code_Near_Call]
; ============================================================================

sub_FFF0D89D:
  ; XREF IN: 0xFFF0E2A8(Code_Near_Call)
  FFF0D89D  6E68              pushm   r6-r8
  FFF0D89F  F82400            mov.b   #0, [r2]
  FFF0D8A2  FB4274030000      mov.l   #byte_374, r4  ; XREF OUT: 0x00000374:byte_374
  FFF0D8A8  5845              movu.b  [r4], r5
  FFF0D8AA  EF28              mov.l   r2, r8
  FFF0D8AC  EF17              mov.l   r1, r7
  FFF0D8AE  6616              mov.l   #1, r6
  FFF0D8B0  6135              cmp     #3, r5
  FFF0D8B2  12                beq.s   loc_FFF0D8BC  ; XREF OUT: 0xFFF0D8BC:loc_FFF0D8BC
  FFF0D8B3  6601              mov.l   #0, r1
  FFF0D8B5  3933EA            bsr.w   sub_FFF0C2E8  ; XREF OUT: 0xFFF0C2E8:sub_FFF0C2E8
  FFF0D8B8  396FF5            bsr.w   sub_FFF0CE27  ; XREF OUT: 0xFFF0CE27:sub_FFF0CE27
  FFF0D8BB  0C                bra.s   loc_FFF0D8BF  ; XREF OUT: 0xFFF0D8BF:loc_FFF0D8BF
loc_FFF0D8BC:
  ; XREF IN: 0xFFF0D8B2(Code_Near_Jump)
  FFF0D8BC  392DF6            bsr.w   sub_FFF0CEE9  ; XREF OUT: 0xFFF0CEE9:sub_FFF0CEE9
loc_FFF0D8BF:
  ; XREF IN: 0xFFF0D8BB(Code_Near_Jump)
  FFF0D8BF  FB4274030000      mov.l   #byte_374, r4  ; XREF OUT: 0x00000374:byte_374
  FFF0D8C5  B3C5              movu.b  0Eh[r4], r5
  FFF0D8C7  7555E5            cmp     #-1Bh, r5
  FFF0D8CA  1D                bne.s   loc_FFF0D8CF  ; XREF OUT: 0xFFF0D8CF:loc_FFF0D8CF
  FFF0D8CB  6606              mov.l   #0, r6
  FFF0D8CD  2E15              bra.b   loc_FFF0D8E2  ; XREF OUT: 0xFFF0D8E2:loc_FFF0D8E2
loc_FFF0D8CF:
  ; XREF IN: 0xFFF0D8CA(Code_Near_Jump)
  FFF0D8CF  EF71              mov.l   r7, r1
  FFF0D8D1  39DEF8            bsr.w   sub_FFF0D1AF  ; XREF OUT: 0xFFF0D1AF:sub_FFF0D1AF
  FFF0D8D4  F8140D            mov.b   #0Dh, [r1]
  FFF0D8D7  6211              add     #1, r1
  FFF0D8D9  66A5              mov.l   #0Ah, r5
  FFF0D8DB  FD2015            mov.b   r5, [r1+]
  FFF0D8DE  4371              sub     r7, r1
  FFF0D8E0  C381              mov.b   r1, [r8]
loc_FFF0D8E2:
  ; XREF IN: 0xFFF0D8CD(Code_Near_Jump)
  FFF0D8E2  EF61              mov.l   r6, r1
  FFF0D8E4  3F6803            rtsd    #0Ch, r6-r8
