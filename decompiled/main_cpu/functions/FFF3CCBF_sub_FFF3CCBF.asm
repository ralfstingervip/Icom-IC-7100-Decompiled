; ============================================================================
; Function: sub_FFF3CCBF
; Address:  0xFFF3CCBF - 0xFFF3CCE6 (size=39 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF1A89B (sub_FFF1A89B) [Code_Near_Call]
;   -> 0xFFF1A79B (sub_FFF1A79B) [Code_Near_Call]
; ============================================================================

sub_FFF3CCBF:
  ; XREF IN: 0xFFF838D0(Data_Offset), 0xFFF838F0(Data_Offset)
  FFF3CCBF  FB420BC40000      mov.l   #byte_C40B, r4  ; XREF OUT: 0x0000C40B:byte_C40B
  FFF3CCC5  B04D              movu.b  1[r4], r5
  FFF3CCC7  6125              cmp     #2, r5
  FFF3CCC9  1E                bne.s   loc_FFF3CCCF  ; XREF OUT: 0xFFF3CCCF:loc_FFF3CCCF
  FFF3CCCA  B0C5              movu.b  2[r4], r5
  FFF3CCCC  6105              cmp     #0, r5
  FFF3CCCE  11                beq.s   loc_FFF3CCD7  ; XREF OUT: 0xFFF3CCD7:loc_FFF3CCD7
loc_FFF3CCCF:
  ; XREF IN: 0xFFF3CCC9(Code_Near_Jump)
  FFF3CCCF  6601              mov.l   #0, r1
  FFF3CCD1  C341              mov.b   r1, [r4]
  FFF3CCD3  05C8DBFD          bsr.a   sub_FFF1A89B  ; XREF OUT: 0xFFF1A89B:sub_FFF1A89B
loc_FFF3CCD7:
  ; XREF IN: 0xFFF3CCCE(Code_Near_Jump)
  FFF3CCD7  05C4DAFD          bsr.a   sub_FFF1A79B  ; XREF OUT: 0xFFF1A79B:sub_FFF1A79B
  FFF3CCDB  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF3CCE1  F057              bset    #7, [r5].b
  FFF3CCE3  F056              bset    #6, [r5].b
  FFF3CCE5  02                rts
