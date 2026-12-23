; ============================================================================
; Function: sub_FFF0B961
; Address:  0xFFF0B961 - 0xFFF0B991 (size=48 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF0B941 (sub_FFF0B941) [Code_Near_Call]
; ============================================================================

sub_FFF0B961:
  ; XREF IN: 0xFFF7DD28(Data_Offset)
  FFF0B961  FB32C3890000      mov.l   #byte_89C3, r3  ; XREF OUT: 0x000089C3:byte_89C3
  FFF0B967  B0BD              movu.b  3[r3], r5
  FFF0B969  EF14              mov.l   r1, r4
  FFF0B96B  FD2045            mov.b   r5, [r4+]
  FFF0B96E  B0BD              movu.b  3[r3], r5
  FFF0B970  6105              cmp     #0, r5
  FFF0B972  2112              bne.b   loc_FFF0B984  ; XREF OUT: 0xFFF0B984:loc_FFF0B984
  FFF0B974  FB523C8A0000      mov.l   #byte_8A3C, r5  ; XREF OUT: 0x00008A3C:byte_8A3C
  FFF0B97A  F455              btst    #5, [r5].b
  FFF0B97C  FCDB52            scgeu.l r5
  FFF0B97F  FD2045            mov.b   r5, [r4+]
  FFF0B982  2E0C              bra.b   loc_FFF0B98E  ; XREF OUT: 0xFFF0B98E:loc_FFF0B98E
loc_FFF0B984:
  ; XREF IN: 0xFFF0B972(Code_Near_Jump)
  FFF0B984  6125              cmp     #2, r5
  FFF0B986  18                bne.s   loc_FFF0B98E  ; XREF OUT: 0xFFF0B98E:loc_FFF0B98E
  FFF0B987  EF41              mov.l   r4, r1
  FFF0B989  39B8FF            bsr.w   sub_FFF0B941  ; XREF OUT: 0xFFF0B941:sub_FFF0B941
  FFF0B98C  EF14              mov.l   r1, r4
loc_FFF0B98E:
  ; XREF IN: 0xFFF0B982(Code_Near_Jump), 0xFFF0B986(Code_Near_Jump)
  FFF0B98E  EF41              mov.l   r4, r1
  FFF0B990  02                rts
