; ============================================================================
; Function: sub_FFF04C88
; Address:  0xFFF04C88 - 0xFFF04CA6 (size=30 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BD83 (sub_FFF1B9B1) [Code_Near_Call]
; ============================================================================

sub_FFF04C88:
  ; XREF IN: 0xFFF1BD83(Code_Near_Call)
  FFF04C88  FB32B3C20000      mov.l   #byte_C2B3, r3  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF04C8E  B5BD              movu.b  17h[r3], r5
  FFF04C90  FB4201D60000      mov.l   #byte_D601, r4  ; XREF OUT: 0x0000D601:byte_D601
  FFF04C96  F84400            mov.b   #0, [r4]
  FFF04C99  6115              cmp     #1, r5
  FFF04C9B  12                beq.s   loc_FFF04CA5  ; XREF OUT: 0xFFF04CA5:loc_FFF04CA5
  FFF04C9C  FB52B2C10000      mov.l   #byte_C1B2, r5  ; XREF OUT: 0x0000C1B2:byte_C1B2
  FFF04CA2  C1540D            mov.b   0Dh[r5], [r4]
loc_FFF04CA5:
  ; XREF IN: 0xFFF04C9B(Code_Near_Jump)
  FFF04CA5  02                rts
