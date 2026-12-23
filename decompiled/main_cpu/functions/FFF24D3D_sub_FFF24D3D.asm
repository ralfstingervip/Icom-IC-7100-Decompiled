; ============================================================================
; Function: sub_FFF24D3D
; Address:  0xFFF24D3D - 0xFFF24D59 (size=28 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4E436 (sub_FFF4E3C5) [Code_Near_Call]
; ============================================================================

sub_FFF24D3D:
  ; XREF IN: 0xFFF4E436(Code_Near_Call)
  FFF24D3D  FB4203AF0000      mov.l   #byte_AF03, r4  ; XREF OUT: 0x0000AF03:byte_AF03
  FFF24D43  5845              movu.b  [r4], r5
  FFF24D45  6611              mov.l   #1, r1
  FFF24D47  6105              cmp     #0, r5
  FFF24D49  210F              bne.b   loc_FFF24D58  ; XREF OUT: 0xFFF24D58:loc_FFF24D58
  FFF24D4B  FB4204AF0000      mov.l   #byte_AF04, r4  ; XREF OUT: 0x0000AF04:byte_AF04
  FFF24D51  5845              movu.b  [r4], r5
  FFF24D53  6105              cmp     #0, r5
  FFF24D55  1B                bne.s   loc_FFF24D58  ; XREF OUT: 0xFFF24D58:loc_FFF24D58
  FFF24D56  6601              mov.l   #0, r1
loc_FFF24D58:
  ; XREF IN: 0xFFF24D49(Code_Near_Jump), 0xFFF24D55(Code_Near_Jump)
  FFF24D58  02                rts
