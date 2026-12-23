; ============================================================================
; Function: sub_FFF168A2
; Address:  0xFFF168A2 - 0xFFF1692D (size=139 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1693E (sub_FFF1692D) [Code_Near_Call]
;   <- 0xFFF2E5C6 (sub_FFF38DB3) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1733D (sub_FFF1733D) [Code_Near_Call]
; ============================================================================

sub_FFF168A2:
  ; XREF IN: 0xFFF1693E(Code_Near_Call), 0xFFF2E5C6(Code_Near_Call)
  FFF168A2  6E69              pushm   r6-r9
  FFF168A4  FB9204060000      mov.l   #byte_604, r9  ; XREF OUT: 0x00000604:byte_604
  FFF168AA  EF38              mov.l   r3, r8
  FFF168AC  FB620C060000      mov.l   #byte_60C, r6  ; XREF OUT: 0x0000060C:byte_60C
  FFF168B2  599348            movu.b  48h[r9], r3
  FFF168B5  EF27              mov.l   r2, r7
  FFF168B7  EF12              mov.l   r1, r2
  FFF168B9  E391              mov.l   r1, [r9]
  FFF168BB  EF61              mov.l   r6, r1
  FFF168BD  7F8F              smovf
  FFF168BF  EF61              mov.l   r6, r1
  FFF168C1  397C0A            bsr.w   sub_FFF1733D  ; XREF OUT: 0xFFF1733D:sub_FFF1733D
  FFF168C4  FB1216060000      mov.l   #byte_616, r1  ; XREF OUT: 0x00000616:byte_616
  FFF168CA  EF62              mov.l   r6, r2
  FFF168CC  66A3              mov.l   #0Ah, r3
  FFF168CE  7F8F              smovf
  FFF168D0  6605              mov.l   #0, r5
  FFF168D2  C79549            mov.b   r5, 49h[r9]
  FFF168D5  C7954A            mov.b   r5, 4Ah[r9]
  FFF168D8  59954D            movu.b  4Dh[r9], r5
  FFF168DB  E79611            mov.l   r6, 44h[r9]
  FFF168DE  6185              cmp     #8, r5
  FFF168E0  210D              bne.b   loc_FFF168ED  ; XREF OUT: 0xFFF168ED:loc_FFF168ED
  FFF168E2  5865              movu.b  [r6], r5
  FFF168E4  75552D            cmp     #2Dh, r5 ; '-'
  FFF168E7  FCD1914B          scne.b  4Bh[r9]
  FFF168EB  2E39              bra.b   loc_FFF16924  ; XREF OUT: 0xFFF16924:loc_FFF16924
loc_FFF168ED:
  ; XREF IN: 0xFFF168E0(Code_Near_Jump)
  FFF168ED  6115              cmp     #1, r5
  FFF168EF  2135              bne.b   loc_FFF16924  ; XREF OUT: 0xFFF16924:loc_FFF16924
  FFF168F1  F9944C00          mov.b   #0, 4Ch[r9]
  FFF168F5  FB1220060000      mov.l   #byte_620, r1  ; XREF OUT: 0x00000620:byte_620
  FFF168FB  EF62              mov.l   r6, r2
  FFF168FD  66A3              mov.l   #0Ah, r3
  FFF168FF  7F8F              smovf
  FFF16901  FB622A060000      mov.l   #byte_62A, r6  ; XREF OUT: 0x0000062A:byte_62A
  FFF16907  599348            movu.b  48h[r9], r3
  FFF1690A  E79701            mov.l   r7, 4[r9]
  FFF1690D  EF61              mov.l   r6, r1
  FFF1690F  EF72              mov.l   r7, r2
  FFF16911  7F8F              smovf
  FFF16913  EF61              mov.l   r6, r1
  FFF16915  39280A            bsr.w   sub_FFF1733D  ; XREF OUT: 0xFFF1733D:sub_FFF1733D
  FFF16918  FB1234060000      mov.l   #byte_634, r1  ; XREF OUT: 0x00000634:byte_634
  FFF1691E  EF62              mov.l   r6, r2
  FFF16920  66A3              mov.l   #0Ah, r3
  FFF16922  7F8F              smovf
loc_FFF16924:
  ; XREF IN: 0xFFF168EB(Code_Near_Jump), 0xFFF168EF(Code_Near_Jump)
  FFF16924  C7984E            mov.b   r8, 4Eh[r9]
  FFF16927  C7984F            mov.b   r8, 4Fh[r9]
  FFF1692A  3F6904            rtsd    #10h, r6-r9
