; ============================================================================
; Function: sub_FFF3CBE2
; Address:  0xFFF3CBE2 - 0xFFF3CBE6 (size=10 bytes, chunks=2)
; Callees (1):
;   -> 0xFFF3CBB0 (sub_FFF3CBB6) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF3CBE2..0xFFF3CBE6 ---
sub_FFF3CBE2:
  ; XREF IN: 0xFFF83AB0(Data_Offset)
  FFF3CBE2  66B1              mov.l   #0Bh, r1
  FFF3CBE4  2ECC              bra.b   loc_FFF3CBB0  ; XREF OUT: 0xFFF3CBB0:loc_FFF3CBB0
; --- Chunk 0xFFF3CBB0..0xFFF3CBB6 ---
loc_FFF3CBB0:
  ; XREF IN: 0xFFF3CBB8(Code_Near_Jump), 0xFFF3CBBC(Code_Near_Jump), 0xFFF3CBC0(Code_Near_Jump), 0xFFF3CBC4(Code_Near_Jump), 0xFFF3CBC8(Code_Near_Jump), 0xFFF3CBCC(Code_Near_Jump), 0xFFF3CBD0(Code_Near_Jump), 0xFFF3CBD4(Code_Near_Jump), ... (+10)
  FFF3CBB0  5B11              movu.b  r1, r1
  FFF3CBB2  048C1800          bra.a   loc_FFF3E43E  ; XREF OUT: 0xFFF3E43E:loc_FFF3E43E
