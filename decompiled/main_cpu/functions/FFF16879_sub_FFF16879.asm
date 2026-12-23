; ============================================================================
; Function: sub_FFF16879
; Address:  0xFFF16879 - 0xFFF168A2 (size=41 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF16873 (sub_FFF16847) [Code_Near_Call]
; ============================================================================

sub_FFF16879:
  ; XREF IN: 0xFFF16873(Code_Near_Call)
  FFF16879  FB4250050000      mov.l   #byte_550, r4  ; XREF OUT: 0x00000550:byte_550
  FFF1687F  5945AE            movu.b  0AEh[r4], r5
  FFF16882  6643              mov.l   #4, r3
  FFF16884  FF0453            sub     r5, r3, r4
  FFF16887  2E14              bra.b   loc_FFF1689B  ; XREF OUT: 0xFFF1689B:loc_FFF1689B
loc_FFF16889:
  ; XREF IN: 0xFFF1689F(Code_Near_Jump)
  FFF16889  5B55              movu.b  r5, r5
  FFF1688B  FB32FA050000      mov.l   #byte_5FA, r3  ; XREF OUT: 0x000005FA:byte_5FA
  FFF16891  754220            mov.l   #20h, r2 ; ' '
  FFF16894  FE0532            mov.b   r2, [r5, r3]
  FFF16897  6215              add     #1, r5
  FFF16899  6014              sub     #1, r4
loc_FFF1689B:
  ; XREF IN: 0xFFF16887(Code_Near_Jump)
  FFF1689B  5B44              movu.b  r4, r4
  FFF1689D  6104              cmp     #0, r4
  FFF1689F  21EA              bne.b   loc_FFF16889  ; XREF OUT: 0xFFF16889:loc_FFF16889
  FFF168A1  02                rts
