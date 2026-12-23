; ============================================================================
; Function: sub_FFF601AA
; Address:  0xFFF601AA - 0xFFF60206 (size=92 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6095B (sub_FFF60775) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5D1D9 (sub_FFF5D1D9) [Code_Near_Call]
; ============================================================================

sub_FFF601AA:
  ; XREF IN: 0xFFF6095B(Code_Near_Call)
  FFF601AA  6E68              pushm   r6-r8
  FFF601AC  EF37              mov.l   r3, r7
  FFF601AE  B31B              movu.b  0Dh[r1], r3
  FFF601B0  FB5284EFF9FF      mov.l   #unk_FFF9EF84, r5  ; XREF OUT: 0xFFF9EF84:unk_FFF9EF84
  FFF601B6  EF16              mov.l   r1, r6
  FFF601B8  EF21              mov.l   r2, r1
  FFF601BA  EF52              mov.l   r5, r2
  FFF601BC  EF48              mov.l   r4, r8
  FFF601BE  391BD0            bsr.w   sub_FFF5D1D9  ; XREF OUT: 0xFFF5D1D9:sub_FFF5D1D9
  FFF601C1  6101              cmp     #0, r1
  FFF601C3  2040              beq.b   loc_FFF60203  ; XREF OUT: 0xFFF60203:loc_FFF60203
  FFF601C5  ED0F04            mov.l   arg_0[sp], r15
  FFF601C8  ECF3              mov.l   [r15], r3
  FFF601CA  755364            cmp     #64h, r3 ; 'd'
  FFF601CD  2836              bge.b   loc_FFF60203  ; XREF OUT: 0xFFF60203:loc_FFF60203
  FFF601CF  A90C              mov.l   arg_4[sp], r4
  FFF601D1  5845              movu.b  [r4], r5
  FFF601D3  6125              cmp     #2, r5
  FFF601D5  2122              bne.b   loc_FFF601F7  ; XREF OUT: 0xFFF601F7:loc_FFF601F7
  FFF601D7  EF34              mov.l   r3, r4
  FFF601D9  751414            mul     #14h, r4
  FFF601DC  4B74              add     r7, r4
  FFF601DE  E1640B            mov.l   2Ch[r6], [r4]
  FFF601E1  ECF5              mov.l   [r15], r5
  FFF601E3  717104            add     #4, r7, r1
  FFF601E6  751514            mul     #14h, r5
  FFF601E9  A8E2              mov.l   8[r6], r2
  FFF601EB  4B51              add     r5, r1
  FFF601ED  FB36FF            mov.l   #-1, r3
  FFF601F0  7F87              smovu
  FFF601F2  ED0F04            mov.l   arg_0[sp], r15
  FFF601F5  ECF3              mov.l   [r15], r3
loc_FFF601F7:
  ; XREF IN: 0xFFF601D5(Code_Near_Jump)
  FFF601F7  6213              add     #1, r3
  FFF601F9  E3F3              mov.l   r3, [r15]
  FFF601FB  EC85              mov.l   [r8], r5
  FFF601FD  06896505          add     14h[r6].l, r5
  FFF60201  E385              mov.l   r5, [r8]
loc_FFF60203:
  ; XREF IN: 0xFFF601C3(Code_Near_Jump), 0xFFF601CD(Code_Near_Jump)
  FFF60203  3F6803            rtsd    #0Ch, r6-r8
