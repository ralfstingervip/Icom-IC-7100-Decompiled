; ============================================================================
; Function: sub_FFF00537
; Address:  0xFFF00537 - 0xFFF00552 (size=27 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF00CEB (app_reset) [Code_Near_Call]
; ============================================================================

sub_FFF00537:
  ; XREF IN: 0xFFF00CEB(Code_Near_Call)
  FFF00537  5B11              movu.b  r1, r1
  FFF00539  6011              sub     #1, r1
  FFF0053B  FB421417F0FF      mov.l   #off_FFF01714, r4  ; XREF OUT: 0xFFF01714:off_FFF01714
  FFF00541  6C21              shll    #2, r1
  FFF00543  3E2F00            mov.l   #0, 3Ch[r2]
  FFF00546  4B14              add     r1, r4
  FFF00548  E44212            mov.l   [r4], 48h[r2]
  FFF0054B  F92E13000001      mov.l   #byte_10000, 4Ch[r2]  ; XREF OUT: 0x00010000:byte_10000
  FFF00551  02                rts
