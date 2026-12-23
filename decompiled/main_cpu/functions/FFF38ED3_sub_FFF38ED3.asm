; ============================================================================
; Function: sub_FFF38ED3
; Address:  0xFFF38ED3 - 0xFFF38EF3 (size=32 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Call]
;   -> 0xFFF6B7D4 (sub_FFF6B7D4) [Code_Near_Call]
;   -> 0xFFF28759 (sub_FFF28759) [Code_Near_Call]
; ============================================================================

sub_FFF38ED3:
  ; XREF IN: 0xFFF38F16(Data_Offset)
  FFF38ED3  390BE5            bsr.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
  FFF38ED6  FB427AAF0000      mov.l   #byte_AF7A, r4  ; XREF OUT: 0x0000AF7A:byte_AF7A
  FFF38EDC  F84400            mov.b   #0, [r4]
  FFF38EDF  05F52803          bsr.a   sub_FFF6B7D4  ; XREF OUT: 0xFFF6B7D4:sub_FFF6B7D4
  FFF38EE3  6621              mov.l   #2, r1
  FFF38EE5  0574F8FE          bsr.a   sub_FFF28759  ; XREF OUT: 0xFFF28759:sub_FFF28759
  FFF38EE9  FB4279AF0000      mov.l   #byte_AF79, r4  ; XREF OUT: 0x0000AF79:byte_AF79
  FFF38EEF  F84402            mov.b   #2, [r4]
  FFF38EF2  02                rts
