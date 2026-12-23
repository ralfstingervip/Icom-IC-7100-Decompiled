; ============================================================================
; Function: sub_FFF2571E
; Address:  0xFFF2571E - 0xFFF257C0 (size=162 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF289A5 (sub_FFF288CC) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF1A9E2 (sub_FFF1A9E2) [Code_Near_Call]
;   -> 0xFFF2507E (sub_FFF2507E) [Code_Near_Call]
;   -> 0xFFF10C0D (sub_FFF10C0D) [Code_Near_Call]
;   -> 0xFFF25349 (sub_FFF25349) [Code_Near_Call]
; ============================================================================

sub_FFF2571E:
  ; XREF IN: 0xFFF289A5(Code_Near_Call)
  FFF2571E  6040              sub     #4, sp
  FFF25720  FB4202D60000      mov.l   #byte_D602, r4  ; XREF OUT: 0x0000D602:byte_D602
  FFF25726  5845              movu.b  [r4], r5
  FFF25728  6125              cmp     #2, r5
  FFF2572A  200D              beq.b   loc_FFF25737  ; XREF OUT: 0xFFF25737:loc_FFF25737
  FFF2572C  6135              cmp     #3, r5
  FFF2572E  2050              beq.b   loc_FFF2577E  ; XREF OUT: 0xFFF2577E:loc_FFF2577E
  FFF25730  6145              cmp     #4, r5
  FFF25732  2064              beq.b   loc_FFF25796  ; XREF OUT: 0xFFF25796:loc_FFF25796
  FFF25734  388A00            bra.w   loc_FFF257BE  ; XREF OUT: 0xFFF257BE:loc_FFF257BE
loc_FFF25737:
  ; XREF IN: 0xFFF2572A(Code_Near_Jump)
  FFF25737  FB52BCD50000      mov.l   #byte_D5BC, r5  ; XREF OUT: 0x0000D5BC:byte_D5BC
  FFF2573D  5855              movu.b  [r5], r5
  FFF2573F  FB32FAB10000      mov.l   #byte_B1FA, r3  ; XREF OUT: 0x0000B1FA:byte_B1FA
  FFF25745  751564            mul     #64h, r5 ; 'd'
  FFF25748  FD7885FF00        div     #0FFh, r5
  FFF2574D  F8341E            mov.b   #1Eh, [r3]
  FFF25750  3CBD02            mov.b   #2, 1Dh[r3]
  FFF25753  5B52              movu.b  r5, r2
  FFF25755  EF01              mov.l   sp, r1
  FFF25757  058B52FF          bsr.a   sub_FFF1A9E2  ; XREF OUT: 0xFFF1A9E2:sub_FFF1A9E2
  FFF2575B  6040              sub     #4, sp
  FFF2575D  F8090601          mov.w   #106h, 8+var_8[sp]
  FFF25761  FB2218B20000      mov.l   #byte_B218, r2  ; XREF OUT: 0x0000B218:byte_B218
  FFF25767  710104            add     #8+var_4, sp, r1
  FFF2576A  6634              mov.l   #3, r4
  FFF2576C  6603              mov.l   #0, r3
  FFF2576E  3910F9            bsr.w   sub_FFF2507E  ; XREF OUT: 0xFFF2507E:sub_FFF2507E
  FFF25771  6240              add     #4, sp
  FFF25773  FB2218B20000      mov.l   #byte_B218, r2  ; XREF OUT: 0x0000B218:byte_B218
  FFF25779  3C2325            mov.b   #25h, 3[r2] ; '%'
  FFF2577C  6701              rtsd    #1
loc_FFF2577E:
  ; XREF IN: 0xFFF2572E(Code_Near_Jump)
  FFF2577E  FB32FAB10000      mov.l   #byte_B1FA, r3  ; XREF OUT: 0x0000B1FA:byte_B1FA
  FFF25784  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF2578A  C543881E          mov.b   88h[r4], 1Eh[r3]
  FFF2578E  F8341E            mov.b   #1Eh, [r3]
  FFF25791  3CBD00            mov.b   #0, 1Dh[r3]
  FFF25794  6701              rtsd    #1
loc_FFF25796:
  ; XREF IN: 0xFFF25732(Code_Near_Jump)
  FFF25796  FB32FAB10000      mov.l   #byte_B1FA, r3  ; XREF OUT: 0x0000B1FA:byte_B1FA
  FFF2579C  F8341E            mov.b   #1Eh, [r3]
  FFF2579F  3CBD01            mov.b   #1, 1Dh[r3]
  FFF257A2  056BB4FE          bsr.a   sub_FFF10C0D  ; XREF OUT: 0xFFF10C0D:sub_FFF10C0D
  FFF257A6  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF257AC  EF12              mov.l   r1, r2
  FFF257AE  F456              btst    #6, [r5].b
  FFF257B0  FCDB32            scgeu.l r3
  FFF257B3  FB1218B20000      mov.l   #byte_B218, r1  ; XREF OUT: 0x0000B218:byte_B218
  FFF257B9  6614              mov.l   #1, r4
  FFF257BB  398EFB            bsr.w   sub_FFF25349  ; XREF OUT: 0xFFF25349:sub_FFF25349
loc_FFF257BE:
  ; XREF IN: 0xFFF25734(Code_Near_Jump)
  FFF257BE  6701              rtsd    #1
