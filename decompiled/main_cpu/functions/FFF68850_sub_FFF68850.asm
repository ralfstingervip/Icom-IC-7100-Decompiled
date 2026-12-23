; ============================================================================
; Function: sub_FFF68850
; Address:  0xFFF68850 - 0xFFF68862 (size=18 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF24DDB (sub_FFF24D59) [Code_Near_Call]
;   <- 0xFFF26037 (sub_FFF2652E) [Code_Near_Call]
;   <- 0xFFF26FA8 (sub_FFF26F4D) [Code_Near_Call]
; ============================================================================

sub_FFF68850:
  ; XREF IN: 0xFFF24DDB(Code_Near_Call), 0xFFF26037(Code_Near_Call), 0xFFF26FA8(Code_Near_Call)
  FFF68850  FB32481C0100      mov.l   #byte_11C48, r3  ; XREF OUT: 0x00011C48:byte_11C48
  FFF68856  5834              movu.b  [r3], r4
  FFF68858  FB52B8CFF9FF      mov.l   #unk_FFF9CFB8, r5  ; XREF OUT: 0xFFF9CFB8:unk_FFF9CFB8
  FFF6885E  FEC451            movu.b  [r4, r5], r1
  FFF68861  02                rts
