; ============================================================================
; Function: sub_FFF3D9D0
; Address:  0xFFF3D9D0 - 0xFFF3D9DE (size=14 bytes, chunks=1)
; Callers (11):
;   <- 0xFFF21A97 (sub_FFF21A70) [Code_Near_Call]
;   <- 0xFFF3D9CD (sub_FFF3D9C6) [Code_Near_Jump]
;   <- 0xFFF3E925 (sub_FFF3E8D8) [Code_Near_Call]
;   <- 0xFFF3EBBA (sub_FFF3EB9F) [Code_Near_Call]
;   <- 0xFFF3EF29 (sub_FFF3EF15) [Code_Near_Call]
;   <- 0xFFF3F3B8 (sub_FFF3F28A) [Code_Near_Call]
;   <- 0xFFF41B87 (sub_FFF4184B) [Code_Near_Call]
;   <- 0xFFF41C33 (sub_FFF4184B) [Code_Near_Call]
;   <- 0xFFF42731 (sub_FFF42629) [Code_Near_Call]
;   <- 0xFFF4CB3C (sub_FFF4CB2B) [Code_Near_Call]
;   <- 0xFFF4D299 (sub_FFF4D28F) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF3DA0B (sub_FFF3DA0B) [Code_Near_Jump]
; ============================================================================

sub_FFF3D9D0:
  ; XREF IN: 0xFFF21A97(Code_Near_Call), 0xFFF3D9CD(Code_Near_Jump), 0xFFF3E925(Code_Near_Call), 0xFFF3EBBA(Code_Near_Call), 0xFFF3EF29(Code_Near_Call), 0xFFF3F3B8(Code_Near_Call), 0xFFF41B87(Code_Near_Call), 0xFFF41C33(Code_Near_Call), ... (+3)
  FFF3D9D0  FB42B2360000      mov.l   #byte_36B2, r4  ; XREF OUT: 0x000036B2:byte_36B2
  FFF3D9D6  5845              movu.b  [r4], r5
  FFF3D9D8  6105              cmp     #0, r5
  FFF3D9DA  13                beq.s   loc_FFF3D9DD  ; XREF OUT: 0xFFF3D9DD:loc_FFF3D9DD
  FFF3D9DB  2E30              bra.b   sub_FFF3DA0B  ; XREF OUT: 0xFFF3DA0B:sub_FFF3DA0B
loc_FFF3D9DD:
  ; XREF IN: 0xFFF3D9DA(Code_Near_Jump)
  FFF3D9DD  02                rts
