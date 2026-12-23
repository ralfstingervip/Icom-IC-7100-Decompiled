; ============================================================================
; Function: sub_FFF2D26F
; Address:  0xFFF2D26F - 0xFFF2D28F (size=32 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2E45A (sub_FFF2E41D) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF17B85 (sub_FFF17B85) [Code_Near_Call]
;   -> 0xFFF17AE8 (sub_FFF17AE8) [Code_Near_Jump]
; ============================================================================

sub_FFF2D26F:
  ; XREF IN: 0xFFF2E45A(Code_Near_Call)
  FFF2D26F  FB520BC10000      mov.l   #byte_C10B, r5  ; XREF OUT: 0x0000C10B:byte_C10B
  FFF2D275  5851              movu.b  [r5], r1
  FFF2D277  050EA9FE          bsr.a   sub_FFF17B85  ; XREF OUT: 0xFFF17B85:sub_FFF17B85
  FFF2D27B  754346            mov.l   #46h, r3 ; 'F'
  FFF2D27E  754220            mov.l   #20h, r2 ; ' '
  FFF2D281  7F88              sstr.b
  FFF2D283  FB520BC10000      mov.l   #byte_C10B, r5  ; XREF OUT: 0x0000C10B:byte_C10B
  FFF2D289  5851              movu.b  [r5], r1
  FFF2D28B  045DA8FE          bra.a   sub_FFF17AE8  ; XREF OUT: 0xFFF17AE8:sub_FFF17AE8
