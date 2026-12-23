; ============================================================================
; Function: sub_FFF35C7F
; Address:  0xFFF35C7F - 0xFFF35C98 (size=25 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF35C00 (sub_FFF35BB5) [Code_Near_Call]
;   <- 0xFFF35C30 (sub_FFF35BB5) [Code_Near_Call]
; ============================================================================

sub_FFF35C7F:
  ; XREF IN: 0xFFF35C00(Code_Near_Call), 0xFFF35C30(Code_Near_Call)
  FFF35C7F  5B15              movu.b  r1, r5
  FFF35C81  FB2217BC0000      mov.l   #byte_BC17, r2  ; XREF OUT: 0x0000BC17:byte_BC17
  FFF35C87  751524            mul     #24h, r5 ; '$'
  FFF35C8A  4B52              add     r5, r2
  FFF35C8C  FB12C1D50000      mov.l   #byte_D5C1, r1  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF35C92  754324            mov.l   #24h, r3 ; '$'
  FFF35C95  7F8F              smovf
  FFF35C97  02                rts
