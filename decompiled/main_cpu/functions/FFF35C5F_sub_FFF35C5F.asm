; ============================================================================
; Function: sub_FFF35C5F
; Address:  0xFFF35C5F - 0xFFF35C7F (size=32 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF35B60 (sub_FFF35B54) [Code_Near_Call]
;   <- 0xFFF35BF1 (sub_FFF35BB5) [Code_Near_Call]
;   <- 0xFFF35C0D (sub_FFF35BB5) [Code_Near_Call]
;   <- 0xFFF35C46 (sub_FFF35BB5) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; ============================================================================

sub_FFF35C5F:
  ; XREF IN: 0xFFF35B60(Code_Near_Call), 0xFFF35BF1(Code_Near_Call), 0xFFF35C0D(Code_Near_Call), 0xFFF35C46(Code_Near_Call)
  FFF35C5F  5B15              movu.b  r1, r5
  FFF35C61  751524            mul     #24h, r5 ; '$'
  FFF35C64  FB1217BC0000      mov.l   #byte_BC17, r1  ; XREF OUT: 0x0000BC17:byte_BC17
  FFF35C6A  FB22C1D50000      mov.l   #byte_D5C1, r2  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF35C70  4B51              add     r5, r1
  FFF35C72  754324            mov.l   #24h, r3 ; '$'
  FFF35C75  05865904          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF35C79  6101              cmp     #0, r1
  FFF35C7B  FCDB11            scne.l  r1
  FFF35C7E  02                rts
