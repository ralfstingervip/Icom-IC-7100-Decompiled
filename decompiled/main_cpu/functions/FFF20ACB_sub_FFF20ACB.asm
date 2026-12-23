; ============================================================================
; Function: sub_FFF20ACB
; Address:  0xFFF20ACB - 0xFFF20AE5 (size=26 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF20E56 (sub_FFF20E56) [Code_Near_Call]
; ============================================================================

sub_FFF20ACB:
  ; XREF IN: 0xFFF20AA1(Data_Offset)
  FFF20ACB  FB42BED30000      mov.l   #byte_D3BE, r4  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF20AD1  594549            movu.b  49h[r4], r5
  FFF20AD4  6601              mov.l   #0, r1
  FFF20AD6  6865              shlr    #6, r5
  FFF20AD8  5B55              movu.b  r5, r5
  FFF20ADA  6125              cmp     #2, r5
  FFF20ADC  13                beq.s   loc_FFF20ADF  ; XREF OUT: 0xFFF20ADF:loc_FFF20ADF
  FFF20ADD  6621              mov.l   #2, r1
loc_FFF20ADF:
  ; XREF IN: 0xFFF20ADC(Code_Near_Jump)
  FFF20ADF  397703            bsr.w   sub_FFF20E56  ; XREF OUT: 0xFFF20E56:sub_FFF20E56
  FFF20AE2  6641              mov.l   #4, r1
  FFF20AE4  02                rts
