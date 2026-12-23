; ============================================================================
; Function: sub_FFF71B6A
; Address:  0xFFF71B6A - 0xFFF71B73 (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF7A5BE (sub_FFF7A5BE) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF71B73 (sub_FFF71B73) [Code_Near_Call]
; ============================================================================

sub_FFF71B6A:
  ; XREF IN: 0xFFF7A5BE(Code_Near_Jump)
  FFF71B6A  6040              sub     #4, sp
  FFF71B6C  EF02              mov.l   sp, r2
  FFF71B6E  390500            bsr.w   sub_FFF71B73  ; XREF OUT: 0xFFF71B73:sub_FFF71B73
  FFF71B71  6701              rtsd    #1
