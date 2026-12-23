; ============================================================================
; Function: sub_FFF0A0CE
; Address:  0xFFF0A0CE - 0xFFF0A0F0 (size=34 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF2BE08 (sub_FFF2BE08) [Code_Near_Call]
; ============================================================================

sub_FFF0A0CE:
  ; XREF IN: 0xFFF7DC84(Data_Offset)
  FFF0A0CE  FB42C3890000      mov.l   #byte_89C3, r4  ; XREF OUT: 0x000089C3:byte_89C3
  FFF0A0D4  B0CD              movu.b  3[r4], r5
  FFF0A0D6  6621              mov.l   #2, r1
  FFF0A0D8  6115              cmp     #1, r5
  FFF0A0DA  2A15              bgt.b   loc_FFF0A0EF  ; XREF OUT: 0xFFF0A0EF:loc_FFF0A0EF
  FFF0A0DC  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF0A0E2  CB457F01          mov.b   r5, 17Fh[r4]
  FFF0A0E6  754163            mov.l   #63h, r1 ; 'c'
  FFF0A0E9  051F1D02          bsr.a   sub_FFF2BE08  ; XREF OUT: 0xFFF2BE08:sub_FFF2BE08
  FFF0A0ED  6601              mov.l   #0, r1
loc_FFF0A0EF:
  ; XREF IN: 0xFFF0A0DA(Code_Near_Jump)
  FFF0A0EF  02                rts
