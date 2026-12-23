; ============================================================================
; Function: sub_FFF04AF0
; Address:  0xFFF04AF0 - 0xFFF04B02 (size=18 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1B848 (sub_FFF1B771) [Code_Near_Call]
; ============================================================================

sub_FFF04AF0:
  ; XREF IN: 0xFFF1B848(Code_Near_Call)
  FFF04AF0  FB22F66FF9FF      mov.l   #unk_FFF96FF6, r2  ; XREF OUT: 0xFFF96FF6:unk_FFF96FF6
  FFF04AF6  FB1255D40000      mov.l   #byte_D455, r1  ; XREF OUT: 0x0000D455:byte_D455
  FFF04AFC  7543F8            mov.l   #-8, r3
  FFF04AFF  7F8F              smovf
  FFF04B01  02                rts
