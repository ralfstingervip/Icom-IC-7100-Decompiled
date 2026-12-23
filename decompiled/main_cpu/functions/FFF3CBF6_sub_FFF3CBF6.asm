; ============================================================================
; Function: sub_FFF3CBF6
; Address:  0xFFF3CBF6 - 0xFFF3CBFB (size=11 bytes, chunks=2)
; Callees (1):
;   -> 0xFFF3CBB0 (sub_FFF3CBB6) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF3CBF6..0xFFF3CBFB ---
sub_FFF3CBF6:
  ; XREF IN: 0xFFF83B50(Data_Offset)
  FFF3CBF6  754110            mov.l   #10h, r1
  FFF3CBF9  2EB7              bra.b   loc_FFF3CBB0  ; XREF OUT: 0xFFF3CBB0:loc_FFF3CBB0
; --- Chunk 0xFFF3CBB0..0xFFF3CBB6 ---
loc_FFF3CBB0:
  ; XREF IN: 0xFFF3CBB8(Code_Near_Jump), 0xFFF3CBBC(Code_Near_Jump), 0xFFF3CBC0(Code_Near_Jump), 0xFFF3CBC4(Code_Near_Jump), 0xFFF3CBC8(Code_Near_Jump), 0xFFF3CBCC(Code_Near_Jump), 0xFFF3CBD0(Code_Near_Jump), 0xFFF3CBD4(Code_Near_Jump), ... (+10)
  FFF3CBB0  5B11              movu.b  r1, r1
  FFF3CBB2  048C1800          bra.a   loc_FFF3E43E  ; XREF OUT: 0xFFF3E43E:loc_FFF3E43E
