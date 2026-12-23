; ============================================================================
; Function: sub_FFF26510
; Address:  0xFFF26510 - 0xFFF2652E (size=30 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF26699 (sub_FFF2652E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF2649D (sub_FFF2649D) [Code_Near_Jump]
; ============================================================================

sub_FFF26510:
  ; XREF IN: 0xFFF26699(Code_Near_Call)
  FFF26510  5B11              movu.b  r1, r1
  FFF26512  6101              cmp     #0, r1
  FFF26514  10                beq.s   loc_FFF2651C  ; XREF OUT: 0xFFF2651C:loc_FFF2651C
  FFF26515  FB1221B20000      mov.l   #byte_B221, r1  ; XREF OUT: 0x0000B221:byte_B221
  FFF2651B  0F                bra.s   loc_FFF26522  ; XREF OUT: 0xFFF26522:loc_FFF26522
loc_FFF2651C:
  ; XREF IN: 0xFFF26514(Code_Near_Jump)
  FFF2651C  FB1225B20000      mov.l   #byte_B225, r1  ; XREF OUT: 0x0000B225:byte_B225
loc_FFF26522:
  ; XREF IN: 0xFFF2651B(Code_Near_Jump)
  FFF26522  FB52B3C20000      mov.l   #byte_C2B3, r5  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF26528  595287            movu.b  87h[r5], r2
  FFF2652B  3872FF            bra.w   sub_FFF2649D  ; XREF OUT: 0xFFF2649D:sub_FFF2649D
