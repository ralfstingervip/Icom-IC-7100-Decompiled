; ============================================================================
; Function: sub_FFF2CAB4
; Address:  0xFFF2CAB4 - 0xFFF2CACF (size=27 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2C483 (sub_FFF2C44B) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF2BE08 (sub_FFF2BE08) [Code_Near_Jump]
; ============================================================================

sub_FFF2CAB4:
  ; XREF IN: 0xFFF2C483(Code_Near_Call)
  FFF2CAB4  5B11              movu.b  r1, r1
  FFF2CAB6  FB32ABC30000      mov.l   #byte_C3AB, r3  ; XREF OUT: 0x0000C3AB:byte_C3AB
  FFF2CABC  6C11              shll    #1, r1
  FFF2CABE  4B13              add     r1, r3
  FFF2CAC0  FB5254B10000      mov.l   #byte_B154, r5  ; XREF OUT: 0x0000B154:byte_B154
  FFF2CAC6  D15301            mov.w   2[r5], [r3]
  FFF2CAC9  7541A7            mov.l   #-59h, r1
  FFF2CACC  383CF3            bra.w   sub_FFF2BE08  ; XREF OUT: 0xFFF2BE08:sub_FFF2BE08
