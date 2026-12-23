; ============================================================================
; Function: sub_FFF06F2D
; Address:  0xFFF06F2D - 0xFFF06F43 (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF41C54 (sub_FFF4184B) [Code_Near_Call]
; ============================================================================

sub_FFF06F2D:
  ; XREF IN: 0xFFF41C54(Code_Near_Call)
  FFF06F2D  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF06F33  5A457F01          movu.b  17Fh[r4], r5
  FFF06F37  6105              cmp     #0, r5
  FFF06F39  11                beq.s   loc_FFF06F42  ; XREF OUT: 0xFFF06F42:loc_FFF06F42
  FFF06F3A  FB523D8A0000      mov.l   #byte_8A3D, r5  ; XREF OUT: 0x00008A3D:byte_8A3D
  FFF06F40  F055              bset    #5, [r5].b
loc_FFF06F42:
  ; XREF IN: 0xFFF06F39(Code_Near_Jump)
  FFF06F42  02                rts
