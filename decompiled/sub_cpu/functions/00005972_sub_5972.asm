; ============================================================================
; Function: sub_5972
; Address:  0x00005972 - 0x000059CC (size=90 bytes, chunks=1)
; Callers (1):
;   <- 0x00004942 (sub_48C0) [Code_Near_Call]
; ============================================================================

sub_5972:
  ; XREF IN: 0x00004942(Code_Near_Call)
  00005972  0C88              mov.b   r0l, r0l
  00005974  4736              beq     loc_59AC:8  ; XREF OUT: 0x000059AC:loc_59AC
  00005976  1899              sub.b   r1l, r1l
  00005978  6A89E1D2          mov.b   r1l, @0xFFFFE1D2:16  ; XREF OUT: 0xFFFFE1D2
  0000597C  6A89E1D3          mov.b   r1l, @0xFFFFE1D3:16  ; XREF OUT: 0xFFFFE1D3
  00005980  6A18E1DA7070      bset    #7, @0xFFFFE1DA:16  ; XREF OUT: 0xFFFFE1DA
  00005986  6A18E1D77230      bclr    #3, @0xFFFFE1D7:16  ; XREF OUT: 0xFFFFE1D7
  0000598C  0480              orc     #0x80, ccr
  0000598E  7A0100FF0564      mov.l   #(dword_FF0562+2), er1  ; XREF OUT: 0x00FF0564
  00005994  6818              mov.b   @er1, r0l  ; XREF OUT: 0x00FF0564
  00005996  F884              mov.b   #0x84, r0l
  00005998  6898              mov.b   r0l, @er1  ; XREF OUT: 0x00FF0564
  0000599A  7A0000FF0562      mov.l   #dword_FF0562, er0  ; XREF OUT: 0x00FF0562:dword_FF0562
  000059A0  7D007040          bset    #4, @er0  ; XREF OUT: 0x00FF0562:dword_FF0562
  000059A4  7D007060          bset    #6, @er0  ; XREF OUT: 0x00FF0562:dword_FF0562
  000059A8  067F              andc    #0x7F, ccr
  000059AA  5470              rts
loc_59AC:
  ; XREF IN: 0x00005974(Code_Near_Jump)
  000059AC  0480              orc     #0x80, ccr
  000059AE  7A0000FF0562      mov.l   #dword_FF0562, er0  ; XREF OUT: 0x00FF0562:dword_FF0562
  000059B4  7D007240          bclr    #4, @er0  ; XREF OUT: 0x00FF0562:dword_FF0562
  000059B8  7D007260          bclr    #6, @er0  ; XREF OUT: 0x00FF0562:dword_FF0562
  000059BC  067F              andc    #0x7F, ccr
  000059BE  6A18E1DA7270      bclr    #7, @0xFFFFE1DA:16  ; XREF OUT: 0xFFFFE1DA
  000059C4  6A18E1D77230      bclr    #3, @0xFFFFE1D7:16  ; XREF OUT: 0xFFFFE1D7
  000059CA  5470              rts
