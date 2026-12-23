; ============================================================================
; Function: sub_FFF4092C
; Address:  0xFFF4092C - 0xFFF40970 (size=68 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4073D (sub_FFF4072C) [Code_Near_Call]
; ============================================================================

sub_FFF4092C:
  ; XREF IN: 0xFFF4073D(Code_Near_Call)
  FFF4092C  EF3F              mov.l   r3, r15
  FFF4092E  EF15              mov.l   r1, r5
  FFF40930  EF41              mov.l   r4, r1
  FFF40932  CF34              mov.b   r3, r4
  FFF40934  EF23              mov.l   r2, r3
  FFF40936  71F2F4            add     #-0Ch, r15, r2
  FFF40939  61C4              cmp     #0Ch, r4
  FFF4093B  2804              bge.b   loc_FFF4093F  ; XREF OUT: 0xFFF4093F:loc_FFF4093F
  FFF4093D  6602              mov.l   #0, r2
loc_FFF4093F:
  ; XREF IN: 0xFFF4093B(Code_Near_Jump)
  FFF4093F  5B11              movu.b  r1, r1
  FFF40941  660F              mov.l   #0, r15
  FFF40943  6101              cmp     #0, r1
  FFF40945  2126              bne.b   loc_FFF4096B  ; XREF OUT: 0xFFF4096B:loc_FFF4096B
  FFF40947  FB12340A0000      mov.l   #byte_A34, r1  ; XREF OUT: 0x00000A34:byte_A34
  FFF4094D  591455            movu.b  55h[r1], r4
  FFF40950  6124              cmp     #2, r4
  FFF40952  15                beq.s   loc_FFF40957  ; XREF OUT: 0xFFF40957:loc_FFF40957
  FFF40953  6184              cmp     #8, r4
  FFF40955  2116              bne.b   loc_FFF4096B  ; XREF OUT: 0xFFF4096B:loc_FFF4096B
loc_FFF40957:
  ; XREF IN: 0xFFF40952(Code_Near_Jump)
  FFF40957  5F55              movu.w  r5, r5
  FFF40959  06C51560          cmp     0C0h[r1].uw, r5
  FFF4095D  210E              bne.b   loc_FFF4096B  ; XREF OUT: 0xFFF4096B:loc_FFF4096B
  FFF4095F  5B33              movu.b  r3, r3
  FFF40961  4513BE            cmp     0BEh[r1], r3
  FFF40964  1F                bne.s   loc_FFF4096B  ; XREF OUT: 0xFFF4096B:loc_FFF4096B
  FFF40965  5B22              movu.b  r2, r2
  FFF40967  4512BF            cmp     0BFh[r1], r2
  FFF4096A  13                beq.s   loc_FFF4096D  ; XREF OUT: 0xFFF4096D:loc_FFF4096D
loc_FFF4096B:
  ; XREF IN: 0xFFF40945(Code_Near_Jump), 0xFFF40955(Code_Near_Jump), 0xFFF4095D(Code_Near_Jump), 0xFFF40964(Code_Near_Jump)
  FFF4096B  661F              mov.l   #1, r15
loc_FFF4096D:
  ; XREF IN: 0xFFF4096A(Code_Near_Jump)
  FFF4096D  EFF1              mov.l   r15, r1
  FFF4096F  02                rts
