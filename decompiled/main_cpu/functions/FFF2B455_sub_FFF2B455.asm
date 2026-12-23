; ============================================================================
; Function: sub_FFF2B455
; Address:  0xFFF2B455 - 0xFFF2B47F (size=42 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BF9E (sub_FFF1B9B1) [Code_Near_Call]
; ============================================================================

sub_FFF2B455:
  ; XREF IN: 0xFFF1BF9E(Code_Near_Call)
  FFF2B455  FB1267B10000      mov.l   #byte_B167, r1  ; XREF OUT: 0x0000B167:byte_B167
  FFF2B45B  754310            mov.l   #10h, r3
  FFF2B45E  754220            mov.l   #20h, r2 ; ' '
  FFF2B461  7F88              sstr.b
  FFF2B463  FB5277B10000      mov.l   #byte_B177, r5  ; XREF OUT: 0x0000B177:byte_B177
  FFF2B469  754499            mov.l   #-67h, r4
  FFF2B46C  F8599999          mov.w   #-6667h, [r5]
  FFF2B470  80D4              mov.b   r4, 2[r5]
  FFF2B472  FB527AB10000      mov.l   #byte_B17A, r5  ; XREF OUT: 0x0000B17A:byte_B17A
  FFF2B478  F8599999          mov.w   #-6667h, [r5]
  FFF2B47C  80D4              mov.b   r4, 2[r5]
  FFF2B47E  02                rts
