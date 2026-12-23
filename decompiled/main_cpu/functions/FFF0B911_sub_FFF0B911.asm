; ============================================================================
; Function: sub_FFF0B911
; Address:  0xFFF0B911 - 0xFFF0B941 (size=48 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF0B8D1 (sub_FFF0B8D1) [Code_Near_Call]
; ============================================================================

sub_FFF0B911:
  ; XREF IN: 0xFFF7DD18(Data_Offset)
  FFF0B911  FB32C3890000      mov.l   #byte_89C3, r3  ; XREF OUT: 0x000089C3:byte_89C3
  FFF0B917  B0BD              movu.b  3[r3], r5
  FFF0B919  EF14              mov.l   r1, r4
  FFF0B91B  FD2045            mov.b   r5, [r4+]
  FFF0B91E  B0BD              movu.b  3[r3], r5
  FFF0B920  6105              cmp     #0, r5
  FFF0B922  2112              bne.b   loc_FFF0B934  ; XREF OUT: 0xFFF0B934:loc_FFF0B934
  FFF0B924  FB523C8A0000      mov.l   #byte_8A3C, r5  ; XREF OUT: 0x00008A3C:byte_8A3C
  FFF0B92A  F456              btst    #6, [r5].b
  FFF0B92C  FCDB52            scgeu.l r5
  FFF0B92F  FD2045            mov.b   r5, [r4+]
  FFF0B932  2E0C              bra.b   loc_FFF0B93E  ; XREF OUT: 0xFFF0B93E:loc_FFF0B93E
loc_FFF0B934:
  ; XREF IN: 0xFFF0B922(Code_Near_Jump)
  FFF0B934  6125              cmp     #2, r5
  FFF0B936  18                bne.s   loc_FFF0B93E  ; XREF OUT: 0xFFF0B93E:loc_FFF0B93E
  FFF0B937  EF41              mov.l   r4, r1
  FFF0B939  3998FF            bsr.w   sub_FFF0B8D1  ; XREF OUT: 0xFFF0B8D1:sub_FFF0B8D1
  FFF0B93C  EF14              mov.l   r1, r4
loc_FFF0B93E:
  ; XREF IN: 0xFFF0B932(Code_Near_Jump), 0xFFF0B936(Code_Near_Jump)
  FFF0B93E  EF41              mov.l   r4, r1
  FFF0B940  02                rts
