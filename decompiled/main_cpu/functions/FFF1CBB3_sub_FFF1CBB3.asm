; ============================================================================
; Function: sub_FFF1CBB3
; Address:  0xFFF1CBB3 - 0xFFF1CBC5 (size=18 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1CB43 (sub_FFF1CB43) [Code_Near_Call]
; ============================================================================

sub_FFF1CBB3:
  ; XREF IN: 0xFFF1CB43(Code_Near_Call)
  FFF1CBB3  FB228FB0F9FF      mov.l   #unk_FFF9B08F, r2  ; XREF OUT: 0xFFF9B08F:unk_FFF9B08F
  FFF1CBB9  FB12A8B50000      mov.l   #byte_B5A8, r1  ; XREF OUT: 0x0000B5A8:byte_B5A8
  FFF1CBBF  754320            mov.l   #20h, r3 ; ' '
  FFF1CBC2  7F8F              smovf
  FFF1CBC4  02                rts
