; ============================================================================
; Function: sub_FFF4D0D7
; Address:  0xFFF4D0D7 - 0xFFF4D0DD (size=17 bytes, chunks=2)
; Callers (3):
;   <- 0xFFF4D048 (sub_FFF4D040) [Code_Near_Call]
;   <- 0xFFF4D07A (sub_FFF4D069) [Code_Near_Call]
;   <- 0xFFF4D0AE (sub_FFF4D0A0) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF4D0D7..0xFFF4D0DD ---
sub_FFF4D0D7:
  ; XREF IN: 0xFFF4D048(Code_Near_Call), 0xFFF4D07A(Code_Near_Call), 0xFFF4D0AE(Code_Near_Call)
  FFF4D0D7  5B11              movu.b  r1, r1
  FFF4D0D9  0405A100          bra.a   loc_FFF571DE  ; XREF OUT: 0xFFF571DE:loc_FFF571DE
; --- Chunk 0xFFF571DE..0xFFF571E9 ---
loc_FFF571DE:
  ; XREF IN: 0xFFF4D0D9(Code_Near_Jump)
  FFF571DE  FB42B40F0000      mov.l   #byte_FB4, r4  ; XREF OUT: 0x00000FB4:byte_FB4
  FFF571E4  A8CD              mov.l   0Ch[r4], r5
  FFF571E6  8151              mov.b   r1, 4[r5]
  FFF571E8  02                rts
