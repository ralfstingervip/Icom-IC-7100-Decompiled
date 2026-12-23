; ============================================================================
; Function: sub_FFF0C186
; Address:  0xFFF0C186 - 0xFFF0C192 (size=31 bytes, chunks=2)
; Callers (10):
;   <- 0xFFF0C1CE (sub_FFF0C1C0) [Code_Near_Call]
;   <- 0xFFF0C314 (sub_FFF0C2E8) [Code_Near_Call]
;   <- 0xFFF0C35F (sub_FFF0C33E) [Code_Near_Call]
;   <- 0xFFF0C43E (sub_FFF0C3B9) [Code_Near_Call]
;   <- 0xFFF0C471 (sub_FFF0C3B9) [Code_Near_Call]
;   <- 0xFFF0CA50 (sub_FFF0CA3F) [Code_Near_Call]
;   <- 0xFFF0CAA3 (sub_FFF0CA6C) [Code_Near_Call]
;   <- 0xFFF0D390 (sub_FFF0D353) [Code_Near_Call]
;   <- 0xFFF0D3BC (sub_FFF0D3B1) [Code_Near_Call]
;   <- 0xFFF0D838 (sub_FFF0D836) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF0C186..0xFFF0C192 ---
sub_FFF0C186:
  ; XREF IN: 0xFFF0C1CE(Code_Near_Call), 0xFFF0C314(Code_Near_Call), 0xFFF0C35F(Code_Near_Call), 0xFFF0C43E(Code_Near_Call), 0xFFF0C471(Code_Near_Call), 0xFFF0CA50(Code_Near_Call), 0xFFF0CAA3(Code_Near_Call), 0xFFF0D390(Code_Near_Call), ... (+2)
  FFF0C186  FB5274030000      mov.l   #byte_374, r5  ; XREF OUT: 0x00000374:byte_374
  FFF0C18C  C351              mov.b   r1, [r5]
  FFF0C18E  04CEA801          bra.a   loc_FFF26A5C  ; XREF OUT: 0xFFF26A5C:loc_FFF26A5C
; --- Chunk 0xFFF26A5C..0xFFF26A6F ---
loc_FFF26A5C:
  ; XREF IN: 0xFFF0C18E(Code_Near_Jump)
  FFF26A5C  FB42C78A0000      mov.l   #byte_8AC7, r4  ; XREF OUT: 0x00008AC7:byte_8AC7
  FFF26A62  FB5243DA0000      mov.l   #byte_DA43, r5  ; XREF OUT: 0x0000DA43:byte_DA43
  FFF26A68  F84401            mov.b   #1, [r4]
  FFF26A6B  3C5400            mov.b   #0, 4[r5]
  FFF26A6E  02                rts
