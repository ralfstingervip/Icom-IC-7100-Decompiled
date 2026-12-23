; ============================================================================
; Function: sub_FFF14307
; Address:  0xFFF14307 - 0xFFF1435A (size=83 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3927F (sub_FFF39264) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF68830 (sub_FFF68830) [Code_Near_Call]
;   -> 0xFFF13F93 (sub_FFF13F93) [Code_Near_Call]
;   -> 0xFFF688F6 (sub_FFF688F6) [Code_Near_Call]
; ============================================================================

sub_FFF14307:
  ; XREF IN: 0xFFF3927F(Code_Near_Call)
  FFF14307  FB425AB6F9FF      mov.l   #unk_FFF9B65A, r4  ; XREF OUT: 0xFFF9B65A:unk_FFF9B65A
  FFF1430D  5B11              movu.b  r1, r1
  FFF1430F  FBF23286F9FF      mov.l   #unk_FFF98632, r15  ; XREF OUT: 0xFFF98632:unk_FFF98632
  FFF14315  FEC145            movu.b  [r1, r4], r5
  FFF14318  71F101            add     #1, r15, r1
  FFF1431B  6603              mov.l   #0, r3
loc_FFF1431D:
  ; XREF IN: 0xFFF1433B(Code_Near_Jump)
  FFF1431D  FDC132            shll    #1, r3, r2
  FFF14320  FEC214            movu.b  [r2, r1], r4
  FFF14323  4754              cmp     r5, r4
  FFF14325  210F              bne.b   loc_FFF14334  ; XREF OUT: 0xFFF14334:loc_FFF14334
  FFF14327  FEC2F5            movu.b  [r2, r15], r5
  FFF1432A  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF14330  C7453D            mov.b   r5, 3Dh[r4]
  FFF14333  0A                bra.s   loc_FFF1433D  ; XREF OUT: 0xFFF1433D:loc_FFF1433D
loc_FFF14334:
  ; XREF IN: 0xFFF14325(Code_Near_Jump)
  FFF14334  6213              add     #1, r3
  FFF14336  5B33              movu.b  r3, r3
  FFF14338  755311            cmp     #11h, r3
  FFF1433B  23E2              bltu.b  loc_FFF1431D  ; XREF OUT: 0xFFF1431D:loc_FFF1431D
loc_FFF1433D:
  ; XREF IN: 0xFFF14333(Code_Near_Jump)
  FFF1433D  05F34405          bsr.a   sub_FFF68830  ; XREF OUT: 0xFFF68830:sub_FFF68830
  FFF14341  6101              cmp     #0, r1
  FFF14343  2110              bne.b   loc_FFF14353  ; XREF OUT: 0xFFF14353:loc_FFF14353
  FFF14345  6611              mov.l   #1, r1
  FFF14347  394CFC            bsr.w   sub_FFF13F93  ; XREF OUT: 0xFFF13F93:sub_FFF13F93
  FFF1434A  6111              cmp     #1, r1
  FFF1434C  1C                bne.s   loc_FFF14350  ; XREF OUT: 0xFFF14350:loc_FFF14350
  FFF1434D  6611              mov.l   #1, r1
  FFF1434F  02                rts
loc_FFF14350:
  ; XREF IN: 0xFFF1434C(Code_Near_Jump)
  FFF14350  6621              mov.l   #2, r1
  FFF14352  02                rts
loc_FFF14353:
  ; XREF IN: 0xFFF14343(Code_Near_Jump)
  FFF14353  05A34505          bsr.a   sub_FFF688F6  ; XREF OUT: 0xFFF688F6:sub_FFF688F6
  FFF14357  6641              mov.l   #4, r1
  FFF14359  02                rts
