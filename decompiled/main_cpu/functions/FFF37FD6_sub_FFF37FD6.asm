; ============================================================================
; Function: sub_FFF37FD6
; Address:  0xFFF37FD6 - 0xFFF37FDC (size=20 bytes, chunks=2)
; Callees (1):
;   -> 0xFFF4D22C (sub_FFF4D22C) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF37FD6..0xFFF37FDC ---
sub_FFF37FD6:
  ; XREF IN: 0xFFF80268(Data_Offset)
  FFF37FD6  5B11              movu.b  r1, r1
  FFF37FD8  048C5B01          bra.a   loc_FFF4DB64  ; XREF OUT: 0xFFF4DB64:loc_FFF4DB64
; --- Chunk 0xFFF4DB64..0xFFF4DB72 ---
loc_FFF4DB64:
  ; XREF IN: 0xFFF37FD8(Code_Near_Jump)
  FFF4DB64  5B11              movu.b  r1, r1
  FFF4DB66  39C6F6            bsr.w   sub_FFF4D22C  ; XREF OUT: 0xFFF4D22C:sub_FFF4D22C
  FFF4DB69  7701FFFF00        cmp     #0FFFFh, r1
  FFF4DB6E  FCDB10            sceq.l  r1
  FFF4DB71  02                rts
