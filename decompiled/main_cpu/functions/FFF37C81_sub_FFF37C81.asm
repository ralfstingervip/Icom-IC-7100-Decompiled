; ============================================================================
; Function: sub_FFF37C81
; Address:  0xFFF37C81 - 0xFFF37C90 (size=32 bytes, chunks=2)
; ============================================================================

; --- Chunk 0xFFF37C81..0xFFF37C90 ---
sub_FFF37C81:
  ; XREF IN: 0xFFF80088(Data_Offset)
  FFF37C81  FB4288B6F9FF      mov.l   #unk_FFF9B688, r4  ; XREF OUT: 0xFFF9B688:unk_FFF9B688
  FFF37C87  5B15              movu.b  r1, r5
  FFF37C89  FEC541            movu.b  [r5, r4], r1
  FFF37C8C  04624103          bra.a   loc_FFF6BDEE  ; XREF OUT: 0xFFF6BDEE:loc_FFF6BDEE
; --- Chunk 0xFFF6BDEE..0xFFF6BDFF ---
loc_FFF6BDEE:
  ; XREF IN: 0xFFF37C8C(Code_Near_Jump)
  FFF6BDEE  5B11              movu.b  r1, r1
  FFF6BDF0  6615              mov.l   #1, r5
  FFF6BDF2  755178            cmp     #78h, r1 ; 'x'
  FFF6BDF5  15                beq.s   loc_FFF6BDFA  ; XREF OUT: 0xFFF6BDFA:loc_FFF6BDFA
  FFF6BDF6  755179            cmp     #79h, r1 ; 'y'
  FFF6BDF9  1B                bne.s   loc_FFF6BDFC  ; XREF OUT: 0xFFF6BDFC:loc_FFF6BDFC
loc_FFF6BDFA:
  ; XREF IN: 0xFFF6BDF5(Code_Near_Jump)
  FFF6BDFA  6605              mov.l   #0, r5
loc_FFF6BDFC:
  ; XREF IN: 0xFFF6BDF9(Code_Near_Jump)
  FFF6BDFC  EF51              mov.l   r5, r1
  FFF6BDFE  02                rts
