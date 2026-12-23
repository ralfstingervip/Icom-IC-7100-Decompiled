; ============================================================================
; Function: sub_FFF3CD92
; Address:  0xFFF3CD92 - 0xFFF3CD9E (size=35 bytes, chunks=2)
; ============================================================================

; --- Chunk 0xFFF3CD92..0xFFF3CD9E ---
sub_FFF3CD92:
  ; XREF IN: 0xFFF83C30(Data_Offset)
  FFF3CD92  FB522ED90000      mov.l   #byte_D92E, r5  ; XREF OUT: 0x0000D92E:byte_D92E
  FFF3CD98  5851              movu.b  [r5], r1
  FFF3CD9A  04AB4A01          bra.a   loc_FFF51845  ; XREF OUT: 0xFFF51845:loc_FFF51845
; --- Chunk 0xFFF51845..0xFFF5185C ---
loc_FFF51845:
  ; XREF IN: 0xFFF3CD9A(Code_Near_Jump)
  FFF51845  FB32C40C0000      mov.l   #byte_CC4, r3  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF5184B  5934B4            movu.b  0B4h[r3], r4
  FFF5184E  6431              and     #3, r1
  FFF51850  7624F300          and     #0F3h, r4
  FFF51854  6C21              shll    #2, r1
  FFF51856  5714              or      r1, r4
  FFF51858  C734B4            mov.b   r4, 0B4h[r3]
  FFF5185B  02                rts
