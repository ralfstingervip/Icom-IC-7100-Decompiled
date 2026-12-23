; ============================================================================
; Function: sub_FFF3CC16
; Address:  0xFFF3CC16 - 0xFFF3CC1A (size=18 bytes, chunks=2)
; Callees (1):
;   -> 0xFFF3CC04 (sub_FFF3CC12) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF3CC16..0xFFF3CC1A ---
sub_FFF3CC16:
  ; XREF IN: 0xFFF823D0(Data_Offset), 0xFFF823F0(Data_Offset)
  FFF3CC16  6611              mov.l   #1, r1
  FFF3CC18  2EEC              bra.b   loc_FFF3CC04  ; XREF OUT: 0xFFF3CC04:loc_FFF3CC04
; --- Chunk 0xFFF3CC04..0xFFF3CC12 ---
loc_FFF3CC04:
  ; XREF IN: 0xFFF3CC14(Code_Near_Jump), 0xFFF3CC18(Code_Near_Jump), 0xFFF3CC1C(Code_Near_Jump), 0xFFF3CC20(Code_Near_Jump)
  FFF3CC04  5B11              movu.b  r1, r1
  FFF3CC06  3930FE            bsr.w   sub_FFF3CA36  ; XREF OUT: 0xFFF3CA36:sub_FFF3CA36
  FFF3CC09  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF3CC0F  F056              bset    #6, [r5].b
  FFF3CC11  02                rts
