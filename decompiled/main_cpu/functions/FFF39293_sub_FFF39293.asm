; ============================================================================
; Function: sub_FFF39293
; Address:  0xFFF39293 - 0xFFF392A5 (size=18 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF392A5 (sub_FFF392A5) [Code_Near_Call]
;   <- 0xFFF39335 (sub_FFF39314) [Code_Near_Call]
; ============================================================================

sub_FFF39293:
  ; XREF IN: 0xFFF392A5(Code_Near_Call), 0xFFF39335(Code_Near_Call)
  FFF39293  FB4207D90000      mov.l   #byte_D907, r4  ; XREF OUT: 0x0000D907:byte_D907
  FFF39299  6605              mov.l   #0, r5
  FFF3929B  90C5              mov.w   r5, 4[r4]
  FFF3929D  81C5              mov.b   r5, 6[r4]
  FFF3929F  F84E000101        mov.l   #byte_10100, [r4]  ; XREF OUT: 0x00010100:byte_10100
  FFF392A4  02                rts
