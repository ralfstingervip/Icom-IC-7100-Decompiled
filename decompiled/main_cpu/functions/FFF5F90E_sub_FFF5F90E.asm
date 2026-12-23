; ============================================================================
; Function: sub_FFF5F90E
; Address:  0xFFF5F90E - 0xFFF5F951 (size=67 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5FBCC (sub_FFF5FB2F) [Code_Near_Call]
; ============================================================================

sub_FFF5F90E:
  ; XREF IN: 0xFFF5FBCC(Code_Near_Call)
  FFF5F90E  FB225C150000      mov.l   #byte_155C, r2  ; XREF OUT: 0x0000155C:byte_155C
  FFF5F914  A82C              mov.l   4[r2], r4
  FFF5F916  06852402          cmp     8[r2].l, r4
  FFF5F91A  1F                bne.s   loc_FFF5F921  ; XREF OUT: 0xFFF5F921:loc_FFF5F921
  FFF5F91B  EC25              mov.l   [r2], r5
  FFF5F91D  6105              cmp     #0, r5
  FFF5F91F  202F              beq.b   loc_FFF5F94E  ; XREF OUT: 0xFFF5F94E:loc_FFF5F94E
loc_FFF5F921:
  ; XREF IN: 0xFFF5F91A(Code_Near_Jump)
  FFF5F921  A82B              mov.l   4[r2], r3
  FFF5F923  FB4268150000      mov.l   #byte_1568, r4  ; XREF OUT: 0x00001568:byte_1568
  FFF5F929  FEC345            movu.b  [r3, r4], r5
  FFF5F92C  C315              mov.b   r5, [r1]
  FFF5F92E  EC25              mov.l   [r2], r5
  FFF5F930  6611              mov.l   #1, r1
  FFF5F932  6015              sub     #1, r5
  FFF5F934  E325              mov.l   r5, [r2]
  FFF5F936  A82D              mov.l   4[r2], r5
  FFF5F938  6215              add     #1, r5
  FFF5F93A  A02D              mov.l   r5, 4[r2]
  FFF5F93C  A82C              mov.l   4[r2], r4
  FFF5F93E  EF45              mov.l   r4, r5
  FFF5F940  FD7895E001        divu    #1E0h, r5
  FFF5F945  7615E001          mul     #1E0h, r5
  FFF5F949  4354              sub     r5, r4
  FFF5F94B  A02C              mov.l   r4, 4[r2]
  FFF5F94D  02                rts
loc_FFF5F94E:
  ; XREF IN: 0xFFF5F91F(Code_Near_Jump)
  FFF5F94E  6601              mov.l   #0, r1
  FFF5F950  02                rts
