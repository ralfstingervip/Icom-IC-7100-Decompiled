; ============================================================================
; Function: sub_FFF1938A
; Address:  0xFFF1938A - 0xFFF193BA (size=48 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF193BA (sub_FFF193BA) [Code_Near_Call]
; ============================================================================

sub_FFF1938A:
  ; XREF IN: 0xFFF193BA(Code_Near_Call)
  FFF1938A  665F              mov.l   #5, r15
  FFF1938C  FB227AD40000      mov.l   #byte_D47A, r2  ; XREF OUT: 0x0000D47A:byte_D47A
  FFF19392  FB1275D40000      mov.l   #byte_D475, r1  ; XREF OUT: 0x0000D475:byte_D475
  FFF19398  FB426BD40000      mov.l   #byte_D46B, r4  ; XREF OUT: 0x0000D46B:byte_D46B
  FFF1939E  FB322E2D0000      mov.l   #byte_2D2E, r3  ; XREF OUT: 0x00002D2E:byte_2D2E
loc_FFF193A4:
  ; XREF IN: 0xFFF193B7(Code_Near_Jump)
  FFF193A4  FD3845            movu.b  [r4+], r5
  FFF193A7  D335              mov.w   r5, [r3]
  FFF193A9  FD3815            movu.b  [r1+], r5
  FFF193AC  903D              mov.w   r5, 2[r3]
  FFF193AE  FD3825            movu.b  [r2+], r5
  FFF193B1  90B5              mov.w   r5, 4[r3]
  FFF193B3  6263              add     #6, r3
  FFF193B5  601F              sub     #1, r15
  FFF193B7  21ED              bne.b   loc_FFF193A4  ; XREF OUT: 0xFFF193A4:loc_FFF193A4
  FFF193B9  02                rts
