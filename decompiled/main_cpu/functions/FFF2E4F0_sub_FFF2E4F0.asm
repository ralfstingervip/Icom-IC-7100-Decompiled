; ============================================================================
; Function: sub_FFF2E4F0
; Address:  0xFFF2E4F0 - 0xFFF2E4FA (size=14 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF38D9E (sub_FFF38D92) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF16D5A (sub_FFF16D5A) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF2E4F0..0xFFF2E4FA ---
sub_FFF2E4F0:
  ; XREF IN: 0xFFF38D9E(Code_Near_Call)
  FFF2E4F0  5F15              movu.w  r1, r5
  FFF2E4F2  7555CA            cmp     #-36h, r5
  FFF2E4F5  1C                bne.s   loc_FFF2E4F9  ; XREF OUT: 0xFFF2E4F9:loc_FFF2E4F9
  FFF2E4F6  3854E2            bra.w   loc_FFF2C74A  ; XREF OUT: 0xFFF2C74A:loc_FFF2C74A
loc_FFF2E4F9:
  ; XREF IN: 0xFFF2E4F5(Code_Near_Jump)
  FFF2E4F9  02                rts
; --- Chunk 0xFFF2C74A..0xFFF2C74E ---
loc_FFF2C74A:
  ; XREF IN: 0xFFF2E4F6(Code_Near_Jump)
  FFF2C74A  0410A6FE          bra.a   sub_FFF16D5A  ; XREF OUT: 0xFFF16D5A:sub_FFF16D5A
