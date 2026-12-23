; ============================================================================
; Function: sub_FFF40D3B
; Address:  0xFFF40D3B - 0xFFF40D67 (size=44 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF40D9B (sub_FFF40D67) [Code_Near_Call]
; ============================================================================

sub_FFF40D3B:
  ; XREF IN: 0xFFF40D9B(Code_Near_Call)
  FFF40D3B  FB12340A0000      mov.l   #byte_A34, r1  ; XREF OUT: 0x00000A34:byte_A34
  FFF40D41  5915C8            movu.b  0C8h[r1], r5
  FFF40D44  6105              cmp     #0, r5
  FFF40D46  15                beq.s   loc_FFF40D4B  ; XREF OUT: 0xFFF40D4B:loc_FFF40D4B
  FFF40D47  59144F            movu.b  4Fh[r1], r4
  FFF40D4A  0C                bra.s   loc_FFF40D4E  ; XREF OUT: 0xFFF40D4E:loc_FFF40D4E
loc_FFF40D4B:
  ; XREF IN: 0xFFF40D46(Code_Near_Jump)
  FFF40D4B  59144E            movu.b  4Eh[r1], r4
loc_FFF40D4E:
  ; XREF IN: 0xFFF40D4A(Code_Near_Jump)
  FFF40D4E  FB2236370000      mov.l   #byte_3736, r2  ; XREF OUT: 0x00003736:byte_3736
  FFF40D54  591354            movu.b  54h[r1], r3
  FFF40D57  B5AD              movu.b  17h[r2], r5
  FFF40D59  FC1335            max     r3, r5
  FFF40D5C  85AD              mov.b   r5, 17h[r2]
  FFF40D5E  4734              cmp     r3, r4
  FFF40D60  2806              bge.b   loc_FFF40D66  ; XREF OUT: 0xFFF40D66:loc_FFF40D66
  FFF40D62  F9156500          mov.w   #0, 0CAh[r1]
loc_FFF40D66:
  ; XREF IN: 0xFFF40D60(Code_Near_Jump)
  FFF40D66  02                rts
