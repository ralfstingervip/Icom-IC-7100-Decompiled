; ============================================================================
; Function: sub_FFF37AC0
; Address:  0xFFF37AC0 - 0xFFF37ACF (size=26 bytes, chunks=2)
; Callees (1):
;   -> 0xFFF4C69E (sub_FFF4C69E) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF37AC0..0xFFF37ACF ---
sub_FFF37AC0:
  ; XREF IN: 0xFFF7FEA8(Data_Offset)
  FFF37AC0  FB422AB6F9FF      mov.l   #unk_FFF9B62A, r4  ; XREF OUT: 0xFFF9B62A:unk_FFF9B62A
  FFF37AC6  5B15              movu.b  r1, r5
  FFF37AC8  FEC541            movu.b  [r5, r4], r1
  FFF37ACB  04C84B01          bra.a   loc_FFF4C693  ; XREF OUT: 0xFFF4C693:loc_FFF4C693
; --- Chunk 0xFFF4C693..0xFFF4C69E ---
loc_FFF4C693:
  ; XREF IN: 0xFFF37ACB(Code_Near_Jump)
  FFF4C693  5B15              movu.b  r1, r5
  FFF4C695  6601              mov.l   #0, r1
  FFF4C697  75552B            cmp     #2Bh, r5 ; '+'
  FFF4C69A  1B                bne.s   loc_FFF4C69D  ; XREF OUT: 0xFFF4C69D:loc_FFF4C69D
  FFF4C69B  2E03              bra.b   sub_FFF4C69E  ; XREF OUT: 0xFFF4C69E:sub_FFF4C69E
loc_FFF4C69D:
  ; XREF IN: 0xFFF4C69A(Code_Near_Jump)
  FFF4C69D  02                rts
