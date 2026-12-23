; ============================================================================
; Function: sub_FFF19830
; Address:  0xFFF19830 - 0xFFF19861 (size=49 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1834C (sub_FFF1832D) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF365A3 (sub_FFF365A3) [Code_Near_Call]
; ============================================================================

sub_FFF19830:
  ; XREF IN: 0xFFF1834C(Code_Near_Call)
  FFF19830  7EA6              push.l  r6
  FFF19832  FB523FD50000      mov.l   #byte_D53F, r5  ; XREF OUT: 0x0000D53F:byte_D53F
  FFF19838  5852              movu.b  [r5], r2
  FFF1983A  FB3250340000      mov.l   #byte_3450, r3  ; XREF OUT: 0x00003450:byte_3450
  FFF19840  B05E              movu.b  1[r5], r6
  FFF19842  45320A            cmp     0Ah[r3], r2
  FFF19845  17                beq.s   loc_FFF1984C  ; XREF OUT: 0xFFF1984C:loc_FFF1984C
  FFF19846  66A1              mov.l   #0Ah, r1
  FFF19848  055BCD01          bsr.a   sub_FFF365A3  ; XREF OUT: 0xFFF365A3:sub_FFF365A3
loc_FFF1984C:
  ; XREF IN: 0xFFF19845(Code_Near_Jump)
  FFF1984C  FB3250340000      mov.l   #byte_3450, r3  ; XREF OUT: 0x00003450:byte_3450
  FFF19852  45360B            cmp     0Bh[r3], r6
  FFF19855  11                beq.s   loc_FFF1985E  ; XREF OUT: 0xFFF1985E:loc_FFF1985E
  FFF19856  66B1              mov.l   #0Bh, r1
  FFF19858  EF62              mov.l   r6, r2
  FFF1985A  0549CD01          bsr.a   sub_FFF365A3  ; XREF OUT: 0xFFF365A3:sub_FFF365A3
loc_FFF1985E:
  ; XREF IN: 0xFFF19855(Code_Near_Jump)
  FFF1985E  3F6601            rtsd    #4, r6-r6
