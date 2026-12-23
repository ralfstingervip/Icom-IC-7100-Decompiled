; ============================================================================
; Function: sub_FFF5F8CD
; Address:  0xFFF5F8CD - 0xFFF5F90E (size=65 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF612E5 (sub_FFF6129E) [Code_Near_Call]
; ============================================================================

sub_FFF5F8CD:
  ; XREF IN: 0xFFF612E5(Code_Near_Call)
  FFF5F8CD  FB225C150000      mov.l   #byte_155C, r2  ; XREF OUT: 0x0000155C:byte_155C
  FFF5F8D3  A8A4              mov.l   8[r2], r4
  FFF5F8D5  06852401          cmp     4[r2].l, r4
  FFF5F8D9  1F                bne.s   loc_FFF5F8E0  ; XREF OUT: 0xFFF5F8E0:loc_FFF5F8E0
  FFF5F8DA  EC25              mov.l   [r2], r5
  FFF5F8DC  6105              cmp     #0, r5
  FFF5F8DE  212D              bne.b   loc_FFF5F90B  ; XREF OUT: 0xFFF5F90B:loc_FFF5F90B
loc_FFF5F8E0:
  ; XREF IN: 0xFFF5F8D9(Code_Near_Jump)
  FFF5F8E0  A8A4              mov.l   8[r2], r4
  FFF5F8E2  FB5268150000      mov.l   #byte_1568, r5  ; XREF OUT: 0x00001568:byte_1568
  FFF5F8E8  FE0451            mov.b   r1, [r4, r5]
  FFF5F8EB  EC25              mov.l   [r2], r5
  FFF5F8ED  6611              mov.l   #1, r1
  FFF5F8EF  6215              add     #1, r5
  FFF5F8F1  E325              mov.l   r5, [r2]
  FFF5F8F3  A8A5              mov.l   8[r2], r5
  FFF5F8F5  6215              add     #1, r5
  FFF5F8F7  A0A5              mov.l   r5, 8[r2]
  FFF5F8F9  A8A4              mov.l   8[r2], r4
  FFF5F8FB  EF45              mov.l   r4, r5
  FFF5F8FD  FD7895E001        divu    #1E0h, r5
  FFF5F902  7615E001          mul     #1E0h, r5
  FFF5F906  4354              sub     r5, r4
  FFF5F908  A0A4              mov.l   r4, 8[r2]
  FFF5F90A  02                rts
loc_FFF5F90B:
  ; XREF IN: 0xFFF5F8DE(Code_Near_Jump)
  FFF5F90B  6601              mov.l   #0, r1
  FFF5F90D  02                rts
