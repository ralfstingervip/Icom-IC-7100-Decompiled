; ============================================================================
; Function: sub_FFF206F8
; Address:  0xFFF206F8 - 0xFFF2070A (size=18 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
; ============================================================================

sub_FFF206F8:
  ; XREF IN: 0xFFF206D1(Data_Offset)
  FFF206F8  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF206FE  B94D              movu.w  0Ah[r4], r5
  FFF20700  6135              cmp     #3, r5
  FFF20702  1D                bne.s   loc_FFF20707  ; XREF OUT: 0xFFF20707:loc_FFF20707
  FFF20703  056CB801          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
loc_FFF20707:
  ; XREF IN: 0xFFF20702(Code_Near_Jump)
  FFF20707  6601              mov.l   #0, r1
  FFF20709  02                rts
