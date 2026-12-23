; ============================================================================
; Function: sub_FFF4840B
; Address:  0xFFF4840B - 0xFFF4846B (size=96 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF484AC (sub_FFF4846B) [Code_Near_Call]
;   <- 0xFFF48EBB (sub_FFF48EA2) [Code_Near_Call]
;   <- 0xFFF48EF7 (sub_FFF48EDC) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF483D9 (sub_FFF483D9) [Code_Near_Call]
; ============================================================================

sub_FFF4840B:
  ; XREF IN: 0xFFF484AC(Code_Near_Call), 0xFFF48EBB(Code_Near_Call), 0xFFF48EF7(Code_Near_Call)
  FFF4840B  7EA6              push.l  r6
  FFF4840D  6603              mov.l   #0, r3
  FFF4840F  6662              mov.l   #6, r2
  FFF48411  EF16              mov.l   r1, r6
  FFF48413  39C6FF            bsr.w   sub_FFF483D9  ; XREF OUT: 0xFFF483D9:sub_FFF483D9
  FFF48416  711300            add     #0, r1, r3
  FFF48419  214D              bne.b   loc_FFF48466  ; XREF OUT: 0xFFF48466:loc_FFF48466
  FFF4841B  FD3865            movu.b  [r6+], r5
  FFF4841E  7154D0            add     #-30h, r5, r4
  FFF48421  63A4              mul     #0Ah, r4
  FFF48423  EF45              mov.l   r4, r5
  FFF48425  FD3864            movu.b  [r6+], r4
  FFF48428  7144D0            add     #-30h, r4, r4
  FFF4842B  4B45              add     r4, r5
  FFF4842D  5B55              movu.b  r5, r5
  FFF4842F  755517            cmp     #17h, r5
  FFF48432  2B04              ble.b   loc_FFF48436  ; XREF OUT: 0xFFF48436:loc_FFF48436
  FFF48434  6613              mov.l   #1, r3
loc_FFF48436:
  ; XREF IN: 0xFFF48432(Code_Near_Jump)
  FFF48436  FD3865            movu.b  [r6+], r5
  FFF48439  7154D0            add     #-30h, r5, r4
  FFF4843C  FD3865            movu.b  [r6+], r5
  FFF4843F  63A4              mul     #0Ah, r4
  FFF48441  7155D0            add     #-30h, r5, r5
  FFF48444  4B54              add     r5, r4
  FFF48446  5B45              movu.b  r4, r5
  FFF48448  75553B            cmp     #3Bh, r5 ; ';'
  FFF4844B  2B04              ble.b   loc_FFF4844F  ; XREF OUT: 0xFFF4844F:loc_FFF4844F
  FFF4844D  6613              mov.l   #1, r3
loc_FFF4844F:
  ; XREF IN: 0xFFF4844B(Code_Near_Jump)
  FFF4844F  5865              movu.b  [r6], r5
  FFF48451  7154D0            add     #-30h, r5, r4
  FFF48454  B06D              movu.b  1[r6], r5
  FFF48456  63A4              mul     #0Ah, r4
  FFF48458  7155D0            add     #-30h, r5, r5
  FFF4845B  4B54              add     r5, r4
  FFF4845D  5B44              movu.b  r4, r4
  FFF4845F  75543B            cmp     #3Bh, r4 ; ';'
  FFF48462  2B04              ble.b   loc_FFF48466  ; XREF OUT: 0xFFF48466:loc_FFF48466
  FFF48464  6613              mov.l   #1, r3
loc_FFF48466:
  ; XREF IN: 0xFFF48419(Code_Near_Jump), 0xFFF48462(Code_Near_Jump)
  FFF48466  EF31              mov.l   r3, r1
  FFF48468  3F6601            rtsd    #4, r6-r6
