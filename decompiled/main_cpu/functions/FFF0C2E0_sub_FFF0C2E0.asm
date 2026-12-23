; ============================================================================
; Function: sub_FFF0C2E0
; Address:  0xFFF0C2E0 - 0xFFF0C2E8 (size=53 bytes, chunks=2)
; Callers (6):
;   <- 0xFFF0C1AE (sub_FFF0C19B) [Code_Near_Jump]
;   <- 0xFFF0C812 (sub_FFF0C816) [Code_Near_Jump]
;   <- 0xFFF0CA69 (sub_FFF0CA3F) [Code_Near_Jump]
;   <- 0xFFF0CAC5 (sub_FFF0CA6C) [Code_Near_Jump]
;   <- 0xFFF0D6CF (sub_FFF0D6AF) [Code_Near_Call]
;   <- 0xFFF1C770 (sub_FFF1C75C) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF06BE1 (sub_FFF06BE1) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF0C2E0..0xFFF0C2E8 ---
sub_FFF0C2E0:
  ; XREF IN: 0xFFF0C1AE(Code_Near_Jump), 0xFFF0C812(Code_Near_Jump), 0xFFF0CA69(Code_Near_Jump), 0xFFF0CAC5(Code_Near_Jump), 0xFFF0D6CF(Code_Near_Call), 0xFFF1C770(Code_Near_Jump)
  FFF0C2E0  5B11              movu.b  r1, r1
  FFF0C2E2  05FFA8FF          bsr.a   sub_FFF06BE1  ; XREF OUT: 0xFFF06BE1:sub_FFF06BE1
  FFF0C2E6  2ECD              bra.b   loc_FFF0C2B3  ; XREF OUT: 0xFFF0C2B3:loc_FFF0C2B3
; --- Chunk 0xFFF0C2B3..0xFFF0C2E0 ---
loc_FFF0C2B3:
  ; XREF IN: 0xFFF0C2E6(Code_Near_Jump)
  FFF0C2B3  FB42F4030000      mov.l   #byte_3F4, r4  ; XREF OUT: 0x000003F4:byte_3F4
  FFF0C2B9  FB52CC8A0000      mov.l   #byte_8ACC, r5  ; XREF OUT: 0x00008ACC:byte_8ACC
  FFF0C2BF  F84600            mov.l   #0, [r4]
  FFF0C2C2  F85400            mov.b   #0, [r5]
  FFF0C2C5  6605              mov.l   #0, r5
  FFF0C2C7  FB42F8030000      mov.l   #byte_3F8, r4  ; XREF OUT: 0x000003F8:byte_3F8
  FFF0C2CD  E345              mov.l   r5, [r4]
  FFF0C2CF  FB42FC030000      mov.l   #byte_3FC, r4  ; XREF OUT: 0x000003FC:byte_3FC
  FFF0C2D5  E345              mov.l   r5, [r4]
  FFF0C2D7  FB42A4020000      mov.l   #byte_2A4, r4  ; XREF OUT: 0x000002A4:byte_2A4
  FFF0C2DD  A0C5              mov.l   r5, 8[r4]
  FFF0C2DF  02                rts
