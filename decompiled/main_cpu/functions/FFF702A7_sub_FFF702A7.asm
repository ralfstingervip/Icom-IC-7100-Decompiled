; ============================================================================
; Function: sub_FFF702A7
; Address:  0xFFF702A7 - 0xFFF702B4 (size=27 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF70297 (sub_FFF70297) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF702A7..0xFFF702B4 ---
sub_FFF702A7:
  ; XREF IN: 0xFFF70297(Code_Near_Jump)
  FFF702A7  5F33              movu.w  r3, r3
  FFF702A9  6103              cmp     #0, r3
  FFF702AB  2AEE              bgt.b   loc_FFF70299  ; XREF OUT: 0xFFF70299:loc_FFF70299
  FFF702AD  6601              mov.l   #0, r1
  FFF702AF  02                rts
loc_FFF702B0:
  ; XREF IN: 0xFFF7029F(Code_Near_Jump)
  FFF702B0  FF0154            sub     r5, r4, r1
  FFF702B3  02                rts
; --- Chunk 0xFFF70299..0xFFF702A7 ---
loc_FFF70299:
  ; XREF IN: 0xFFF702AB(Code_Near_Jump)
  FFF70299  CC14              mov.b   [r1], r4
  FFF7029B  CC25              mov.b   [r2], r5
  FFF7029D  4754              cmp     r5, r4
  FFF7029F  2111              bne.b   loc_FFF702B0  ; XREF OUT: 0xFFF702B0:loc_FFF702B0
  FFF702A1  6211              add     #1, r1
  FFF702A3  6212              add     #1, r2
  FFF702A5  6013              sub     #1, r3
