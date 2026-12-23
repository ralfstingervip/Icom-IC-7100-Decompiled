; ============================================================================
; Function: sub_FFF34FD5
; Address:  0xFFF34FD5 - 0xFFF35000 (size=43 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF66D05 (sub_FFF66CAF) [Code_Near_Call]
; ============================================================================

sub_FFF34FD5:
  ; XREF IN: 0xFFF66D05(Code_Near_Call)
  FFF34FD5  5B11              movu.b  r1, r1
  FFF34FD7  6101              cmp     #0, r1
  FFF34FD9  2026              beq.b   loc_FFF34FFF  ; XREF OUT: 0xFFF34FFF:loc_FFF34FFF
  FFF34FDB  FB42C0B10000      mov.l   #byte_B1C0, r4  ; XREF OUT: 0x0000B1C0:byte_B1C0
  FFF34FE1  F84401            mov.b   #1, [r4]
  FFF34FE4  6605              mov.l   #0, r5
  FFF34FE6  FB42C1B10000      mov.l   #byte_B1C1, r4  ; XREF OUT: 0x0000B1C1:byte_B1C1
  FFF34FEC  C345              mov.b   r5, [r4]
  FFF34FEE  FB42C2B10000      mov.l   #byte_B1C2, r4  ; XREF OUT: 0x0000B1C2:byte_B1C2
  FFF34FF4  C345              mov.b   r5, [r4]
  FFF34FF6  FB42C3B10000      mov.l   #byte_B1C3, r4  ; XREF OUT: 0x0000B1C3:byte_B1C3
  FFF34FFC  F84406            mov.b   #6, [r4]
loc_FFF34FFF:
  ; XREF IN: 0xFFF34FD9(Code_Near_Jump)
  FFF34FFF  02                rts
