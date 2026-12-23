; ============================================================================
; Function: sub_FFF374C2
; Address:  0xFFF374C2 - 0xFFF37518 (size=86 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF23A54 (sub_FFF23A32) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF36F7A (sub_FFF36F7A) [Code_Near_Call]
; ============================================================================

sub_FFF374C2:
  ; XREF IN: 0xFFF23A54(Code_Near_Call)
  FFF374C2  6E69              pushm   r6-r9
  FFF374C4  FB92AC070000      mov.l   #byte_7AC, r9  ; XREF OUT: 0x000007AC:byte_7AC
  FFF374CA  5895              movu.b  [r9], r5
  FFF374CC  FB6204FEF7FF      mov.l   #unk_FFF7FE04, r6  ; XREF OUT: 0xFFF7FE04:unk_FFF7FE04
  FFF374D2  751530            mul     #30h, r5 ; '0'
  FFF374D5  4B56              add     r5, r6
  FFF374D7  B06B              movu.b  1[r6], r3
  FFF374D9  5B12              movu.b  r1, r2
  FFF374DB  599102            movu.b  2[r9], r1
  FFF374DE  6627              mov.l   #2, r7
  FFF374E0  399AFA            bsr.w   sub_FFF36F7A  ; XREF OUT: 0xFFF36F7A:sub_FFF36F7A
  FFF374E3  7551FF            cmp     #-1, r1
  FFF374E6  202D              beq.b   loc_FFF37513  ; XREF OUT: 0xFFF37513:loc_FFF37513
  FFF374E8  AA65              mov.l   20h[r6], r5
  FFF374EA  5858              movu.b  [r5], r8
  FFF374EC  C351              mov.b   r1, [r5]
  FFF374EE  AA6C              mov.l   24h[r6], r4
  FFF374F0  6605              mov.l   #0, r5
  FFF374F2  E79524            mov.l   r5, 90h[r9]
  FFF374F5  C79595            mov.b   r5, 95h[r9]
  FFF374F8  6104              cmp     #0, r4
  FFF374FA  15                beq.s   loc_FFF374FF  ; XREF OUT: 0xFFF374FF:loc_FFF374FF
  FFF374FB  AA65              mov.l   20h[r6], r5
  FFF374FD  C054              mov.b   [r5], [r4]
loc_FFF374FF:
  ; XREF IN: 0xFFF374FA(Code_Near_Jump)
  FFF374FF  A8ED              mov.l   0Ch[r6], r5
  FFF37501  6105              cmp     #0, r5
  FFF37503  2010              beq.b   loc_FFF37513  ; XREF OUT: 0xFFF37513:loc_FFF37513
  FFF37505  7F15              jsr     r5
  FFF37507  599595            movu.b  95h[r9], r5
  FFF3750A  EF17              mov.l   r1, r7
  FFF3750C  6105              cmp     #0, r5
  FFF3750E  15                beq.s   loc_FFF37513  ; XREF OUT: 0xFFF37513:loc_FFF37513
  FFF3750F  AA65              mov.l   20h[r6], r5
  FFF37511  C358              mov.b   r8, [r5]
loc_FFF37513:
  ; XREF IN: 0xFFF374E6(Code_Near_Jump), 0xFFF37503(Code_Near_Jump), 0xFFF3750E(Code_Near_Jump)
  FFF37513  EF71              mov.l   r7, r1
  FFF37515  3F6904            rtsd    #10h, r6-r9
