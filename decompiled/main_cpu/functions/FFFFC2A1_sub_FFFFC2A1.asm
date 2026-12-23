; ============================================================================
; Function: sub_FFFFC2A1
; Address:  0xFFFFC2A1 - 0xFFFFC2F7 (size=86 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFC801 (sub_FFFFC7EC) [Code_Near_Call]
; Callees (3):
;   -> 0xFFFFC226 (sub_FFFFC226) [Code_Near_Call]
;   -> 0xFFFFC280 (sub_FFFFC280) [Code_Near_Call]
;   -> 0xFFFFC14C (sub_FFFFC14C) [Code_Near_Call]
; ============================================================================

sub_FFFFC2A1:
  ; XREF IN: 0xFFFFC801(Code_Near_Call)
  FFFFC2A1  6E6A              pushm   r6-r10
  FFFFC2A3  6040              sub     #4, sp
  FFFFC2A5  6607              mov.l   #0, r7
  FFFFC2A7  EF76              mov.l   r7, r6
  FFFFC2A9  EF78              mov.l   r7, r8
  FFFFC2AB  661A              mov.l   #1, r10
  FFFFC2AD  FB9ADC05          mov.l   #5DCh, r9
loc_FFFFC2B1:
  ; XREF IN: 0xFFFFC2F0(Code_Near_Jump)
  FFFFC2B1  EF01              mov.l   sp, r1
  FFFFC2B3  3973FF            bsr.w   sub_FFFFC226  ; XREF OUT: 0xFFFFC226:sub_FFFFC226
  FFFFC2B6  6101              cmp     #0, r1
  FFFFC2B8  2130              bne.b   loc_FFFFC2E8  ; XREF OUT: 0xFFFFC2E8:loc_FFFFC2E8
  FFFFC2BA  FD9865            shlr    #18h, r6, r5
  FFFFC2BD  6C87              shll    #8, r7
  FFFFC2BF  5B55              movu.b  r5, r5
  FFFFC2C1  5757              or      r5, r7
  FFFFC2C3  6C86              shll    #8, r6
  FFFFC2C5  5786              or      r8, r6
  FFFFC2C7  5808              movu.b  4+var_4[sp], r8
  FFFFC2C9  74074D4F4349      cmp     #49434F4Dh, r7
  FFFFC2CF  2119              bne.b   loc_FFFFC2E8  ; XREF OUT: 0xFFFFC2E8:loc_FFFFC2E8
  FFFFC2D1  740633393333      cmp     #33333933h, r6
  FFFFC2D7  2111              bne.b   loc_FFFFC2E8  ; XREF OUT: 0xFFFFC2E8:loc_FFFFC2E8
  FFFFC2D9  75584D            cmp     #4Dh, r8 ; 'M'
  FFFFC2DC  210C              bne.b   loc_FFFFC2E8  ; XREF OUT: 0xFFFFC2E8:loc_FFFFC2E8
  FFFFC2DE  754155            mov.l   #55h, r1 ; 'U'
  FFFFC2E1  399FFF            bsr.w   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFFFC2E4  660A              mov.l   #0, r10
  FFFFC2E6  2E0C              bra.b   loc_FFFFC2F2  ; XREF OUT: 0xFFFFC2F2:loc_FFFFC2F2
loc_FFFFC2E8:
  ; XREF IN: 0xFFFFC2B8(Code_Near_Jump), 0xFFFFC2CF(Code_Near_Jump), 0xFFFFC2D7(Code_Near_Jump), 0xFFFFC2DC(Code_Near_Jump)
  FFFFC2E8  754164            mov.l   #64h, r1 ; 'd'
  FFFFC2EB  3961FE            bsr.w   sub_FFFFC14C  ; XREF OUT: 0xFFFFC14C:sub_FFFFC14C
  FFFFC2EE  6019              sub     #1, r9
  FFFFC2F0  21C1              bne.b   loc_FFFFC2B1  ; XREF OUT: 0xFFFFC2B1:loc_FFFFC2B1
loc_FFFFC2F2:
  ; XREF IN: 0xFFFFC2E6(Code_Near_Jump)
  FFFFC2F2  EFA1              mov.l   r10, r1
  FFFFC2F4  3F6A06            rtsd    #18h, r6-r10
