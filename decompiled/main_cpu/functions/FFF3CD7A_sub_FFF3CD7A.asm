; ============================================================================
; Function: sub_FFF3CD7A
; Address:  0xFFF3CD7A - 0xFFF3CD86 (size=22 bytes, chunks=2)
; ============================================================================

; --- Chunk 0xFFF3CD7A..0xFFF3CD86 ---
sub_FFF3CD7A:
  ; XREF IN: 0xFFF83BF0(Data_Offset)
  FFF3CD7A  FB522CD90000      mov.l   #byte_D92C, r5  ; XREF OUT: 0x0000D92C:byte_D92C
  FFF3CD80  5851              movu.b  [r5], r1
  FFF3CD82  04A34A01          bra.a   loc_FFF51825  ; XREF OUT: 0xFFF51825:loc_FFF51825
; --- Chunk 0xFFF51825..0xFFF5182F ---
loc_FFF51825:
  ; XREF IN: 0xFFF3CD82(Code_Near_Jump)
  FFF51825  FB52C40C0000      mov.l   #byte_CC4, r5  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF5182B  C751B5            mov.b   r1, 0B5h[r5]
  FFF5182E  02                rts
