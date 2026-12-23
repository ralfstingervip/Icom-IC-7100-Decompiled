; ============================================================================
; Function: sub_FFF5B185
; Address:  0xFFF5B185 - 0xFFF5B197 (size=18 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF54553 (sub_FFF54541) [Code_Near_Call]
; ============================================================================

sub_FFF5B185:
  ; XREF IN: 0xFFF54553(Code_Near_Call)
  FFF5B185  FB4288120000      mov.l   #byte_1288, r4  ; XREF OUT: 0x00001288:byte_1288
  FFF5B18B  F846FF            mov.l   #-1, [r4]
  FFF5B18E  3C46FF            mov.b   #-1, 6[r4]
  FFF5B191  F94902FFFF        mov.w   #-1, 4[r4]
  FFF5B196  02                rts
