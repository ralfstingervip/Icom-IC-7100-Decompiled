; ============================================================================
; Function: sub_FFF0093C
; Address:  0xFFF0093C - 0xFFF0097A (size=62 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF009B6 (sub_FFF0097A) [Code_Near_Call]
;   <- 0xFFF00DEE (sub_FFF00DCC) [Code_Near_Call]
;   <- 0xFFF00E7D (sub_FFF00E04) [Code_Near_Call]
;   <- 0xFFF0123E (sub_FFF01224) [Code_Near_Call]
;   <- 0xFFF0133A (sub_FFF012C8) [Code_Near_Call]
;   <- 0xFFF0152E (sub_FFF014EC) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF008F4 (sub_FFF008F4) [Code_Near_Call]
; ============================================================================

sub_FFF0093C:
  ; XREF IN: 0xFFF009B6(Code_Near_Call), 0xFFF00DEE(Code_Near_Call), 0xFFF00E7D(Code_Near_Call), 0xFFF0123E(Code_Near_Call), 0xFFF0133A(Code_Near_Call), 0xFFF0152E(Code_Near_Call)
  FFF0093C  6E67              pushm   r6-r7
  FFF0093E  5B17              movu.b  r1, r7
  FFF00940  FB62B1350100      mov.l   #byte_135B1, r6  ; XREF OUT: 0x000135B1:byte_135B1
  FFF00946  4B76              add     r7, r6
  FFF00948  7165FF            add     #-1, r6, r5
  FFF0094B  5853              movu.b  [r5], r3
  FFF0094D  5B22              movu.b  r2, r2
  FFF0094F  FF4432            and     r3, r2, r4
  FFF00952  2025              beq.b   loc_FFF00977  ; XREF OUT: 0xFFF00977:loc_FFF00977
  FFF00954  7E02              not     r2
  FFF00956  5323              and     r2, r3
  FFF00958  7165FF            add     #-1, r6, r5
  FFF0095B  FB429C350100      mov.l   #byte_1359C, r4  ; XREF OUT: 0x0001359C:byte_1359C
  FFF00961  C353              mov.b   r3, [r5]
  FFF00963  EC45              mov.l   [r4], r5
  FFF00965  6105              cmp     #0, r5
  FFF00967  15                beq.s   loc_FFF0096C  ; XREF OUT: 0xFFF0096C:loc_FFF0096C
  FFF00968  EF71              mov.l   r7, r1
  FFF0096A  7F15              jsr     r5
loc_FFF0096C:
  ; XREF IN: 0xFFF00967(Code_Near_Jump)
  FFF0096C  FD3C65            movu.b  [-r6], r5
  FFF0096F  6105              cmp     #0, r5
  FFF00971  1E                bne.s   loc_FFF00977  ; XREF OUT: 0xFFF00977:loc_FFF00977
  FFF00972  EF71              mov.l   r7, r1
  FFF00974  3980FF            bsr.w   sub_FFF008F4  ; XREF OUT: 0xFFF008F4:sub_FFF008F4
loc_FFF00977:
  ; XREF IN: 0xFFF00952(Code_Near_Jump), 0xFFF00971(Code_Near_Jump)
  FFF00977  3F6702            rtsd    #8, r6-r7
