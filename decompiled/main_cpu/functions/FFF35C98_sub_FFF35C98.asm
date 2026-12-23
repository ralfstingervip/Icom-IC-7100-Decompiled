; ============================================================================
; Function: sub_FFF35C98
; Address:  0xFFF35C98 - 0xFFF35CB1 (size=25 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF35B95 (sub_FFF35B54) [Code_Near_Call]
;   <- 0xFFF35B9A (sub_FFF35B54) [Code_Near_Call]
;   <- 0xFFF35C15 (sub_FFF35BB5) [Code_Near_Call]
; ============================================================================

sub_FFF35C98:
  ; XREF IN: 0xFFF35B95(Code_Near_Call), 0xFFF35B9A(Code_Near_Call), 0xFFF35C15(Code_Near_Call)
  FFF35C98  5B15              movu.b  r1, r5
  FFF35C9A  FB1217BC0000      mov.l   #byte_BC17, r1  ; XREF OUT: 0x0000BC17:byte_BC17
  FFF35CA0  751524            mul     #24h, r5 ; '$'
  FFF35CA3  4B51              add     r5, r1
  FFF35CA5  FB22C1D50000      mov.l   #byte_D5C1, r2  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF35CAB  754324            mov.l   #24h, r3 ; '$'
  FFF35CAE  7F8F              smovf
  FFF35CB0  02                rts
