; ============================================================================
; Function: sub_FFF3CC12
; Address:  0xFFF3CC12 - 0xFFF3CC16 (size=18 bytes, chunks=2)
; Callers (3):
;   <- 0xFFF3CC18 (sub_FFF3CC16) [Code_Near_Jump]
;   <- 0xFFF3CC1C (sub_FFF3CC1A) [Code_Near_Jump]
;   <- 0xFFF3CC20 (sub_FFF3CC1E) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF3CA36 (sub_FFF3CA36) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF3CC12..0xFFF3CC16 ---
sub_FFF3CC12:
  ; XREF IN: 0xFFF82350(Data_Offset), 0xFFF82370(Data_Offset)
  FFF3CC12  6601              mov.l   #0, r1
  FFF3CC14  2EF0              bra.b   loc_FFF3CC04  ; XREF OUT: 0xFFF3CC04:loc_FFF3CC04
; --- Chunk 0xFFF3CC04..0xFFF3CC12 ---
loc_FFF3CC04:
  ; XREF IN: 0xFFF3CC14(Code_Near_Jump), 0xFFF3CC18(Code_Near_Jump), 0xFFF3CC1C(Code_Near_Jump), 0xFFF3CC20(Code_Near_Jump)
  FFF3CC04  5B11              movu.b  r1, r1
  FFF3CC06  3930FE            bsr.w   sub_FFF3CA36  ; XREF OUT: 0xFFF3CA36:sub_FFF3CA36
  FFF3CC09  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF3CC0F  F056              bset    #6, [r5].b
  FFF3CC11  02                rts
