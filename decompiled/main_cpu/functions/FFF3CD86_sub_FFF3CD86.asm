; ============================================================================
; Function: sub_FFF3CD86
; Address:  0xFFF3CD86 - 0xFFF3CD92 (size=34 bytes, chunks=2)
; ============================================================================

; --- Chunk 0xFFF3CD86..0xFFF3CD92 ---
sub_FFF3CD86:
  ; XREF IN: 0xFFF83C10(Data_Offset)
  FFF3CD86  FB522DD90000      mov.l   #byte_D92D, r5  ; XREF OUT: 0x0000D92D:byte_D92D
  FFF3CD8C  5851              movu.b  [r5], r1
  FFF3CD8E  04A14A01          bra.a   loc_FFF5182F  ; XREF OUT: 0xFFF5182F:loc_FFF5182F
; --- Chunk 0xFFF5182F..0xFFF51845 ---
loc_FFF5182F:
  ; XREF IN: 0xFFF3CD8E(Code_Near_Jump)
  FFF5182F  FB32C40C0000      mov.l   #byte_CC4, r3  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF51835  5934B4            movu.b  0B4h[r3], r4
  FFF51838  6431              and     #3, r1
  FFF5183A  75243F            and     #3Fh, r4 ; '?'
  FFF5183D  6C61              shll    #6, r1
  FFF5183F  5714              or      r1, r4
  FFF51841  C734B4            mov.b   r4, 0B4h[r3]
  FFF51844  02                rts
