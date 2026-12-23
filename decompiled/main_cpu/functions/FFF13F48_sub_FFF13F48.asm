; ============================================================================
; Function: sub_FFF13F48
; Address:  0xFFF13F48 - 0xFFF13F60 (size=24 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1C814 (sub_FFF1C774) [Code_Near_Call]
; ============================================================================

sub_FFF13F48:
  ; XREF IN: 0xFFF1C814(Code_Near_Call)
  FFF13F48  5B11              movu.b  r1, r1
  FFF13F4A  6101              cmp     #0, r1
  FFF13F4C  1A                bne.s   loc_FFF13F56  ; XREF OUT: 0xFFF13F56:loc_FFF13F56
  FFF13F4D  FB420CC10000      mov.l   #byte_C10C, r4  ; XREF OUT: 0x0000C10C:byte_C10C
  FFF13F53  F84400            mov.b   #0, [r4]
loc_FFF13F56:
  ; XREF IN: 0xFFF13F4C(Code_Near_Jump)
  FFF13F56  FB420CC10000      mov.l   #byte_C10C, r4  ; XREF OUT: 0x0000C10C:byte_C10C
  FFF13F5C  3C4100            mov.b   #0, 1[r4]
  FFF13F5F  02                rts
