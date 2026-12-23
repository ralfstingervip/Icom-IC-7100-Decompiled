; ============================================================================
; Function: sub_FFF4AFE6
; Address:  0xFFF4AFE6 - 0xFFF4B000 (size=49 bytes, chunks=2)
; Callers (3):
;   <- 0xFFF3CB6D (sub_FFF3CB6D) [Code_Near_Jump]
;   <- 0xFFF4B026 (sub_FFF4B000) [Code_Near_Jump]
;   <- 0xFFF502BD (sub_FFF502BD) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF4AFE6..0xFFF4B000 ---
sub_FFF4AFE6:
  ; XREF IN: 0xFFF3CB6D(Code_Near_Jump)
  FFF4AFE6  FB52B3C20000      mov.l   #byte_C2B3, r5  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF4AFEC  59536F            movu.b  6Fh[r5], r3
  FFF4AFEF  FB22C2420000      mov.l   #byte_42C2, r2  ; XREF OUT: 0x000042C2:byte_42C2
  FFF4AFF5  4423              cmp     [r2], r3
  FFF4AFF7  10                beq.s   loc_FFF4AFFF  ; XREF OUT: 0xFFF4AFFF:loc_FFF4AFFF
  FFF4AFF8  C323              mov.b   r3, [r2]
  FFF4AFFA  6103              cmp     #0, r3
  FFF4AFFC  13                beq.s   loc_FFF4AFFF  ; XREF OUT: 0xFFF4AFFF:loc_FFF4AFFF
  FFF4AFFD  2ED2              bra.b   loc_FFF4AFCF  ; XREF OUT: 0xFFF4AFCF:loc_FFF4AFCF
loc_FFF4AFFF:
  ; XREF IN: 0xFFF4AFF7(Code_Near_Jump), 0xFFF4AFFC(Code_Near_Jump)
  FFF4AFFF  02                rts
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
