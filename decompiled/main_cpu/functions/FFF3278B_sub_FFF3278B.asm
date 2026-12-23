; ============================================================================
; Function: sub_FFF3278B
; Address:  0xFFF3278B - 0xFFF327DB (size=80 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF32818 (sub_FFF327DB) [Code_Near_Call]
;   <- 0xFFF328CE (sub_FFF328B1) [Code_Near_Jump]
; ============================================================================

sub_FFF3278B:
  ; XREF IN: 0xFFF32818(Code_Near_Call), 0xFFF328CE(Code_Near_Jump)
  FFF3278B  6E6C              pushm   r6-r12
  FFF3278D  6607              mov.l   #0, r7
  FFF3278F  EF79              mov.l   r7, r9
  FFF32791  EF2B              mov.l   r2, r11
  FFF32793  EF1A              mov.l   r1, r10
  FFF32795  5B4C              movu.b  r4, r12
  FFF32797  EF38              mov.l   r3, r8
  FFF32799  2E3B              bra.b   loc_FFF327D4  ; XREF OUT: 0xFFF327D4:loc_FFF327D4
loc_FFF3279B:
  ; XREF IN: 0xFFF327D6(Code_Near_Jump)
  FFF3279B  5884              movu.b  [r8], r4
  FFF3279D  FEC4B5            movu.b  [r4, r11], r5
  FFF327A0  6105              cmp     #0, r5
  FFF327A2  202E              beq.b   loc_FFF327D0  ; XREF OUT: 0xFFF327D0:loc_FFF327D0
  FFF327A4  5B77              movu.b  r7, r7
  FFF327A6  6107              cmp     #0, r7
  FFF327A8  11                beq.s   loc_FFF327B1  ; XREF OUT: 0xFFF327B1:loc_FFF327B1
  FFF327A9  75452C            mov.l   #2Ch, r5 ; ','
  FFF327AC  FE07A5            mov.b   r5, [r7, r10]
  FFF327AF  6217              add     #1, r7
loc_FFF327B1:
  ; XREF IN: 0xFFF327A8(Code_Near_Jump)
  FFF327B1  ED8101            mov.l   4[r8], r1
  FFF327B4  6602              mov.l   #0, r2
  FFF327B6  FB36FF            mov.l   #-1, r3
  FFF327B9  7F80              suntil.b
  FFF327BB  FBF6FE            mov.l   #-2, r15
  FFF327BE  433F              sub     r3, r15
  FFF327C0  5B77              movu.b  r7, r7
  FFF327C2  ED8201            mov.l   4[r8], r2
  FFF327C5  5BF6              movu.b  r15, r6
  FFF327C7  FF21A7            add     r10, r7, r1
  FFF327CA  EF63              mov.l   r6, r3
  FFF327CC  7F8F              smovf
  FFF327CE  4B67              add     r6, r7
loc_FFF327D0:
  ; XREF IN: 0xFFF327A2(Code_Near_Jump)
  FFF327D0  6219              add     #1, r9
  FFF327D2  6288              add     #8, r8
loc_FFF327D4:
  ; XREF IN: 0xFFF32799(Code_Near_Jump)
  FFF327D4  47C9              cmp     r12, r9
  FFF327D6  29C5              blt.b   loc_FFF3279B  ; XREF OUT: 0xFFF3279B:loc_FFF3279B
  FFF327D8  3F6C07            rtsd    #1Ch, r6-r12
