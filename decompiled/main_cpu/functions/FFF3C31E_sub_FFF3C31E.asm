; ============================================================================
; Function: sub_FFF3C31E
; Address:  0xFFF3C31E - 0xFFF3C334 (size=46 bytes, chunks=2)
; Callers (5):
;   <- 0xFFF21B6B (sub_FFF21A70) [Code_Near_Call]
;   <- 0xFFF41BBE (sub_FFF4184B) [Code_Near_Call]
;   <- 0xFFF41C87 (sub_FFF4184B) [Code_Near_Call]
;   <- 0xFFF439B4 (sub_FFF4394F) [Code_Near_Call]
;   <- 0xFFF6A1DB (sub_FFF6A105) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Jump]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Call]
;   -> 0xFFF1104E (sub_FFF1104E) [Code_Near_Call]
;   -> 0xFFF3C2D6 (sub_FFF3C2D6) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF3C31E..0xFFF3C334 ---
sub_FFF3C31E:
  ; XREF IN: 0xFFF21B6B(Code_Near_Call), 0xFFF41BBE(Code_Near_Call), 0xFFF41C87(Code_Near_Call), 0xFFF439B4(Code_Near_Call), 0xFFF6A1DB(Code_Near_Call)
  FFF3C31E  05C0B0FF          bsr.a   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
  FFF3C322  052C4DFD          bsr.a   sub_FFF1104E  ; XREF OUT: 0xFFF1104E:sub_FFF1104E
  FFF3C326  FB4279AF0000      mov.l   #byte_AF79, r4  ; XREF OUT: 0x0000AF79:byte_AF79
  FFF3C32C  F84400            mov.b   #0, [r4]
  FFF3C32F  39A7FF            bsr.w   sub_FFF3C2D6  ; XREF OUT: 0xFFF3C2D6:sub_FFF3C2D6
  FFF3C332  2EB6              bra.b   loc_FFF3C2E8  ; XREF OUT: 0xFFF3C2E8:loc_FFF3C2E8
; --- Chunk 0xFFF3C2E8..0xFFF3C300 ---
loc_FFF3C2E8:
  ; XREF IN: 0xFFF3C332(Code_Near_Jump)
  FFF3C2E8  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3C2EE  B94D              movu.w  0Ah[r4], r5
  FFF3C2F0  6135              cmp     #3, r5
  FFF3C2F2  12                beq.s   loc_FFF3C2FC  ; XREF OUT: 0xFFF3C2FC:loc_FFF3C2FC
  FFF3C2F3  6155              cmp     #5, r5
  FFF3C2F5  17                beq.s   loc_FFF3C2FC  ; XREF OUT: 0xFFF3C2FC:loc_FFF3C2FC
  FFF3C2F6  6165              cmp     #6, r5
  FFF3C2F8  14                beq.s   loc_FFF3C2FC  ; XREF OUT: 0xFFF3C2FC:loc_FFF3C2FC
  FFF3C2F9  6175              cmp     #7, r5
  FFF3C2FB  1C                bne.s   loc_FFF3C2FF  ; XREF OUT: 0xFFF3C2FF:loc_FFF3C2FF
loc_FFF3C2FC:
  ; XREF IN: 0xFFF3C2F2(Code_Near_Jump), 0xFFF3C2F5(Code_Near_Jump), 0xFFF3C2F8(Code_Near_Jump)
  FFF3C2FC  3873FC            bra.w   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
loc_FFF3C2FF:
  ; XREF IN: 0xFFF3C2FB(Code_Near_Jump)
  FFF3C2FF  02                rts
