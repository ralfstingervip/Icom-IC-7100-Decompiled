; ============================================================================
; Function: sub_FFF68BB4
; Address:  0xFFF68BB4 - 0xFFF68BD5 (size=33 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF6881B (sub_FFF687D8) [Code_Near_Jump]
;   <- 0xFFF68BD5 (sub_FFF68BD5) [Code_Near_Jump]
;   <- 0xFFF68C70 (sub_FFF68BD7) [Code_Near_Jump]
; ============================================================================

sub_FFF68BB4:
  ; XREF IN: 0xFFF6881B(Code_Near_Jump), 0xFFF68BD5(Code_Near_Jump), 0xFFF68C70(Code_Near_Jump)
  FFF68BB4  FB524A1C0100      mov.l   #byte_11C4A, r5  ; XREF OUT: 0x00011C4A:byte_11C4A
  FFF68BBA  F15704            bset    #7, 4[r5].b
  FFF68BBD  F15E04            bclr    #6, 4[r5].b
  FFF68BC0  F15D04            bclr    #5, 4[r5].b
  FFF68BC3  FB524A1C0100      mov.l   #byte_11C4A, r5  ; XREF OUT: 0x00011C4A:byte_11C4A
  FFF68BC9  6644              mov.l   #4, r4
  FFF68BCB  6633              mov.l   #3, r3
loc_FFF68BCD:
  ; XREF IN: 0xFFF68BD2(Code_Near_Jump)
  FFF68BCD  FD2053            mov.b   r3, [r5+]
  FFF68BD0  6014              sub     #1, r4
  FFF68BD2  21FB              bne.b   loc_FFF68BCD  ; XREF OUT: 0xFFF68BCD:loc_FFF68BCD
  FFF68BD4  02                rts
