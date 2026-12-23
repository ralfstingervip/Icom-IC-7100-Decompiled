; ============================================================================
; Function: sub_FFF2234B
; Address:  0xFFF2234B - 0xFFF22362 (size=23 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF2234B:
  ; XREF IN: 0xFFF7F374(Data_Offset)
  FFF2234B  FB226223F2FF      mov.l   #sub_FFF22362, r2  ; XREF OUT: 0xFFF22362:sub_FFF22362
  FFF22351  FB127E23F2FF      mov.l   #sub_FFF2237E, r1  ; XREF OUT: 0xFFF2237E:sub_FFF2237E
  FFF22357  6604              mov.l   #0, r4
  FFF22359  75437D            mov.l   #7Dh, r3 ; '}'
  FFF2235C  39F4C8            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF2235F  6611              mov.l   #1, r1
  FFF22361  02                rts
