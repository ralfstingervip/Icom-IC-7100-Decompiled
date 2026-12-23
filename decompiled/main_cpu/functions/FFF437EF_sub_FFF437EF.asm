; ============================================================================
; Function: sub_FFF437EF
; Address:  0xFFF437EF - 0xFFF437F8 (size=9 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF24E25 (sub_FFF24D59) [Code_Near_Call]
;   <- 0xFFF252AE (sub_FFF25296) [Code_Near_Call]
; ============================================================================

sub_FFF437EF:
  ; XREF IN: 0xFFF24E25(Code_Near_Call), 0xFFF252AE(Code_Near_Call)
  FFF437EF  FB426BDB0000      mov.l   #byte_DB6B, r4  ; XREF OUT: 0x0000DB6B:byte_DB6B
  FFF437F5  B049              movu.b  1[r4], r1
  FFF437F7  02                rts
