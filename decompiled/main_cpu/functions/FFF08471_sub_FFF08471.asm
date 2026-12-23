; ============================================================================
; Function: sub_FFF08471
; Address:  0xFFF08471 - 0xFFF08488 (size=23 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF08499 (sub_FFF08499) [Code_Near_Call]
; ============================================================================

sub_FFF08471:
  ; XREF IN: 0xFFF7D7B4(Data_Offset)
  FFF08471  FB226F35F4FF      mov.l   #sub_FFF4356F, r2  ; XREF OUT: 0xFFF4356F:sub_FFF4356F
  FFF08477  5B11              movu.b  r1, r1
  FFF08479  392000            bsr.w   sub_FFF08499  ; XREF OUT: 0xFFF08499:sub_FFF08499
  FFF0847C  6101              cmp     #0, r1
  FFF0847E  19                bne.s   loc_FFF08487  ; XREF OUT: 0xFFF08487:loc_FFF08487
  FFF0847F  FB5216D60000      mov.l   #byte_D616, r5  ; XREF OUT: 0x0000D616:byte_D616
  FFF08485  F05F              bclr    #7, [r5].b
loc_FFF08487:
  ; XREF IN: 0xFFF0847E(Code_Near_Jump)
  FFF08487  02                rts
