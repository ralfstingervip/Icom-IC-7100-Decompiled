; ============================================================================
; Function: sub_FFF20EC8
; Address:  0xFFF20EC8 - 0xFFF20EDA (size=18 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
; ============================================================================

sub_FFF20EC8:
  ; XREF IN: 0xFFF20EB8(Data_Offset)
  FFF20EC8  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF20ECE  B94D              movu.w  0Ah[r4], r5
  FFF20ED0  6155              cmp     #5, r5
  FFF20ED2  1D                bne.s   loc_FFF20ED7  ; XREF OUT: 0xFFF20ED7:loc_FFF20ED7
  FFF20ED3  059CB001          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
loc_FFF20ED7:
  ; XREF IN: 0xFFF20ED2(Code_Near_Jump)
  FFF20ED7  6601              mov.l   #0, r1
  FFF20ED9  02                rts
