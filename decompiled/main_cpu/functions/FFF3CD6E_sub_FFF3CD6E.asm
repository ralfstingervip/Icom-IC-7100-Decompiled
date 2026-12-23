; ============================================================================
; Function: sub_FFF3CD6E
; Address:  0xFFF3CD6E - 0xFFF3CD7A (size=22 bytes, chunks=2)
; ============================================================================

; --- Chunk 0xFFF3CD6E..0xFFF3CD7A ---
sub_FFF3CD6E:
  ; XREF IN: 0xFFF83BD0(Data_Offset)
  FFF3CD6E  FB522BD90000      mov.l   #byte_D92B, r5  ; XREF OUT: 0x0000D92B:byte_D92B
  FFF3CD74  5851              movu.b  [r5], r1
  FFF3CD76  04A54A01          bra.a   loc_FFF5181B  ; XREF OUT: 0xFFF5181B:loc_FFF5181B
; --- Chunk 0xFFF5181B..0xFFF51825 ---
loc_FFF5181B:
  ; XREF IN: 0xFFF3CD76(Code_Near_Jump)
  FFF5181B  FB52C40C0000      mov.l   #byte_CC4, r5  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF51821  C751E8            mov.b   r1, 0E8h[r5]
  FFF51824  02                rts
