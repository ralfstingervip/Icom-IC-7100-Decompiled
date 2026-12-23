; ============================================================================
; Function: sub_FFF2D4F9
; Address:  0xFFF2D4F9 - 0xFFF2D54C (size=83 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF2D6DC (sub_FFF2D6C1) [Code_Near_Jump]
;   <- 0xFFF2D73B (sub_FFF2D725) [Code_Near_Call]
;   <- 0xFFF2D77C (sub_FFF2D758) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF1AA5B (sub_FFF1AA5B) [Code_Near_Call]
;   -> 0xFFF1A96B (sub_FFF1A96B) [Code_Near_Call]
;   -> 0xFFF1A9E2 (sub_FFF1A9E2) [Code_Near_Call]
;   -> 0xFFF1AA71 (sub_FFF1AA71) [Code_Near_Call]
; ============================================================================

sub_FFF2D4F9:
  ; XREF IN: 0xFFF2D6DC(Code_Near_Jump), 0xFFF2D73B(Code_Near_Call), 0xFFF2D77C(Code_Near_Call)
  FFF2D4F9  6E68              pushm   r6-r8
  FFF2D4FB  6040              sub     #4, sp
  FFF2D4FD  5B44              movu.b  r4, r4
  FFF2D4FF  EF36              mov.l   r3, r6
  FFF2D501  EF27              mov.l   r2, r7
  FFF2D503  EF18              mov.l   r1, r8
  FFF2D505  6104              cmp     #0, r4
  FFF2D507  2112              bne.b   loc_FFF2D519  ; XREF OUT: 0xFFF2D519:loc_FFF2D519
  FFF2D509  DC82              mov.w   [r8], r2
  FFF2D50B  F86400            mov.b   #0, [r6]
  FFF2D50E  6102              cmp     #0, r2
  FFF2D510  2827              bge.b   loc_FFF2D537  ; XREF OUT: 0xFFF2D537:loc_FFF2D537
  FFF2D512  7E12              neg     r2
  FFF2D514  F86401            mov.b   #1, [r6]
  FFF2D517  2E20              bra.b   loc_FFF2D537  ; XREF OUT: 0xFFF2D537:loc_FFF2D537
loc_FFF2D519:
  ; XREF IN: 0xFFF2D507(Code_Near_Jump)
  FFF2D519  EF01              mov.l   sp, r1
  FFF2D51B  6623              mov.l   #2, r3
  FFF2D51D  EF72              mov.l   r7, r2
  FFF2D51F  053CD5FE          bsr.a   sub_FFF1AA5B  ; XREF OUT: 0xFFF1AA5B:sub_FFF1AA5B
  FFF2D523  EF01              mov.l   sp, r1
  FFF2D525  0546D4FE          bsr.a   sub_FFF1A96B  ; XREF OUT: 0xFFF1A96B:sub_FFF1A96B
  FFF2D529  5865              movu.b  [r6], r5
  FFF2D52B  6115              cmp     #1, r5
  FFF2D52D  1D                bne.s   loc_FFF2D532  ; XREF OUT: 0xFFF2D532:loc_FFF2D532
  FFF2D52E  DF11              mov.w   r1, r1
  FFF2D530  7E11              neg     r1
loc_FFF2D532:
  ; XREF IN: 0xFFF2D52D(Code_Near_Jump)
  FFF2D532  D381              mov.w   r1, [r8]
  FFF2D534  3F6804            rtsd    #10h, r6-r8
loc_FFF2D537:
  ; XREF IN: 0xFFF2D510(Code_Near_Jump), 0xFFF2D517(Code_Near_Jump)
  FFF2D537  EF01              mov.l   sp, r1
  FFF2D539  5F22              movu.w  r2, r2
  FFF2D53B  05A7D4FE          bsr.a   sub_FFF1A9E2  ; XREF OUT: 0xFFF1A9E2:sub_FFF1A9E2
  FFF2D53F  EF02              mov.l   sp, r2
  FFF2D541  6623              mov.l   #2, r3
  FFF2D543  EF71              mov.l   r7, r1
  FFF2D545  052CD5FE          bsr.a   sub_FFF1AA71  ; XREF OUT: 0xFFF1AA71:sub_FFF1AA71
  FFF2D549  3F6804            rtsd    #10h, r6-r8
