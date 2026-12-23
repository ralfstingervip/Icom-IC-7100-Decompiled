; ============================================================================
; Function: sub_FFF4B000
; Address:  0xFFF4B000 - 0xFFF4B029 (size=64 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF3CB71 (sub_FFF3CB71) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF4AFCF (sub_FFF4AFE6) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF4B000..0xFFF4B029 ---
sub_FFF4B000:
  ; XREF IN: 0xFFF3CB71(Code_Near_Jump)
  FFF4B000  FB1222C30000      mov.l   #byte_C322, r1  ; XREF OUT: 0x0000C322:byte_C322
  FFF4B006  B01B              movu.b  1[r1], r3
  FFF4B008  FB22D83F0000      mov.l   #byte_3FD8, r2  ; XREF OUT: 0x00003FD8:byte_3FD8
  FFF4B00E  4623E902          cmp     2E9h[r2], r3
  FFF4B012  2016              beq.b   loc_FFF4B028  ; XREF OUT: 0xFFF4B028:loc_FFF4B028
  FFF4B014  5815              movu.b  [r1], r5
  FFF4B016  FB422BDD0000      mov.l   #byte_DD2B, r4  ; XREF OUT: 0x0000DD2B:byte_DD2B
  FFF4B01C  CB23E902          mov.b   r3, 2E9h[r2]
  FFF4B020  F84401            mov.b   #1, [r4]
  FFF4B023  6105              cmp     #0, r5
  FFF4B025  13                beq.s   loc_FFF4B028  ; XREF OUT: 0xFFF4B028:loc_FFF4B028
  FFF4B026  2EA9              bra.b   loc_FFF4AFCF  ; XREF OUT: 0xFFF4AFCF:loc_FFF4AFCF
loc_FFF4B028:
  ; XREF IN: 0xFFF4B012(Code_Near_Jump), 0xFFF4B025(Code_Near_Jump)
  FFF4B028  02                rts
; --- Chunk 0xFFF4AFCF..0xFFF4AFE6 ---
loc_FFF4AFCF:
  ; XREF IN: 0xFFF4AFFD(Code_Near_Jump), 0xFFF4B026(Code_Near_Jump), 0xFFF502BD(Code_Near_Jump)
  FFF4AFCF  6605              mov.l   #0, r5
  FFF4AFD1  FB42B80D0000      mov.l   #byte_DB8, r4  ; XREF OUT: 0x00000DB8:byte_DB8
  FFF4AFD7  E345              mov.l   r5, [r4]
  FFF4AFD9  FB42BA420000      mov.l   #byte_42BA, r4  ; XREF OUT: 0x000042BA:byte_42BA
  FFF4AFDF  E345              mov.l   r5, [r4]
  FFF4AFE1  90C5              mov.w   r5, 4[r4]
  FFF4AFE3  81C5              mov.b   r5, 6[r4]
  FFF4AFE5  02                rts
