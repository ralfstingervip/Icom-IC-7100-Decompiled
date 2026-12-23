; ============================================================================
; Function: sub_FFF2616C
; Address:  0xFFF2616C - 0xFFF26196 (size=42 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF24D16 (sub_FFF24B9F) [Code_Near_Call]
;   <- 0xFFF26224 (sub_FFF261D8) [Code_Near_Call]
;   <- 0xFFF2656A (sub_FFF2652E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1D6DD (sub_FFF1D6DD) [Code_Near_Call]
; ============================================================================

sub_FFF2616C:
  ; XREF IN: 0xFFF24D16(Code_Near_Call), 0xFFF26224(Code_Near_Call), 0xFFF2656A(Code_Near_Call)
  FFF2616C  7EA6              push.l  r6
  FFF2616E  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF26174  6606              mov.l   #0, r6
  FFF26176  F55101            btst    #1, 1[r5].b
  FFF26179  2018              beq.b   loc_FFF26191  ; XREF OUT: 0xFFF26191:loc_FFF26191
  FFF2617B  056275FF          bsr.a   sub_FFF1D6DD  ; XREF OUT: 0xFFF1D6DD:sub_FFF1D6DD
  FFF2617F  6151              cmp     #5, r1
  FFF26181  2110              bne.b   loc_FFF26191  ; XREF OUT: 0xFFF26191:loc_FFF26191
  FFF26183  FB426FDA0000      mov.l   #byte_DA6F, r4  ; XREF OUT: 0x0000DA6F:byte_DA6F
  FFF26189  B14D              movu.b  5[r4], r5
  FFF2618B  61A5              cmp     #0Ah, r5
  FFF2618D  2304              bltu.b  loc_FFF26191  ; XREF OUT: 0xFFF26191:loc_FFF26191
  FFF2618F  6616              mov.l   #1, r6
loc_FFF26191:
  ; XREF IN: 0xFFF26179(Code_Near_Jump), 0xFFF26181(Code_Near_Jump), 0xFFF2618D(Code_Near_Jump)
  FFF26191  EF61              mov.l   r6, r1
  FFF26193  3F6601            rtsd    #4, r6-r6
