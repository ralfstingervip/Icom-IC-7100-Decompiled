; ============================================================================
; Function: sub_FFF39D8D
; Address:  0xFFF39D8D - 0xFFF39D98 (size=11 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF39D9D (sub_FFF39D9D) [Code_Near_Call]
; ============================================================================

sub_FFF39D8D:
  ; XREF IN: 0xFFF39D48(Data_Offset)
  FFF39D8D  6601              mov.l   #0, r1
  FFF39D8F  390E00            bsr.w   sub_FFF39D9D  ; XREF OUT: 0xFFF39D9D:sub_FFF39D9D
  FFF39D92  6111              cmp     #1, r1
  FFF39D94  1B                bne.s   loc_FFF39D97  ; XREF OUT: 0xFFF39D97:loc_FFF39D97
  FFF39D95  6601              mov.l   #0, r1
loc_FFF39D97:
  ; XREF IN: 0xFFF39D94(Code_Near_Jump)
  FFF39D97  02                rts
