; ============================================================================
; Function: sub_FFF37FCC
; Address:  0xFFF37FCC - 0xFFF37FD2 (size=40 bytes, chunks=2)
; Callees (2):
;   -> 0xFFF571E9 (sub_FFF571E9) [Code_Near_Call]
;   -> 0xFFF4D0F5 (sub_FFF4D0F5) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF37FCC..0xFFF37FD2 ---
sub_FFF37FCC:
  ; XREF IN: 0xFFF80238(Data_Offset)
  FFF37FCC  5B11              movu.b  r1, r1
  FFF37FCE  04745B01          bra.a   loc_FFF4DB42  ; XREF OUT: 0xFFF4DB42:loc_FFF4DB42
; --- Chunk 0xFFF4DB42..0xFFF4DB64 ---
loc_FFF4DB42:
  ; XREF IN: 0xFFF37FCE(Code_Near_Jump)
  FFF4DB42  6E67              pushm   r6-r7
  FFF4DB44  5B17              movu.b  r1, r7
  FFF4DB46  05A39600          bsr.a   sub_FFF571E9  ; XREF OUT: 0xFFF571E9:sub_FFF571E9
  FFF4DB4A  6606              mov.l   #0, r6
  FFF4DB4C  4771              cmp     r7, r1
  FFF4DB4E  2011              beq.b   loc_FFF4DB5F  ; XREF OUT: 0xFFF4DB5F:loc_FFF4DB5F
  FFF4DB50  6612              mov.l   #1, r2
  FFF4DB52  EF71              mov.l   r7, r1
  FFF4DB54  39A1F5            bsr.w   sub_FFF4D0F5  ; XREF OUT: 0xFFF4D0F5:sub_FFF4D0F5
  FFF4DB57  7701FFFF00        cmp     #0FFFFh, r1
  FFF4DB5C  1B                bne.s   loc_FFF4DB5F  ; XREF OUT: 0xFFF4DB5F:loc_FFF4DB5F
  FFF4DB5D  6616              mov.l   #1, r6
loc_FFF4DB5F:
  ; XREF IN: 0xFFF4DB4E(Code_Near_Jump), 0xFFF4DB5C(Code_Near_Jump)
  FFF4DB5F  EF61              mov.l   r6, r1
  FFF4DB61  3F6702            rtsd    #8, r6-r7
