; ============================================================================
; Function: sub_199FF
; Address:  0x000199FF - 0x00019A1C (size=29 bytes, chunks=1)
; ============================================================================

sub_199FF:
  000199FF  4EFF              aadd    #-1, SP
  00019A01  3351              || abs T1, AC1
  00019A03  C100              mov     AC1, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  00019A05  3340              || abs T0, AC0
  00019A07  4682              bclr    SXMD
  00019A09  4D0F              || rpt #0Fh
  00019A0B  DE0003            subc    IER0, AC0  ; XREF OUT: 0x00000000:MMR_IER0
  00019A0E  4683              bset    SXMD
  00019A10  2245              mov     T0, T1
  00019A12  4404              mov     hi(AC0), T0
  00019A14  6155              bcc     loc_19A18, T1 >= #0  ; XREF OUT: 0x00019A18:loc_19A18
  00019A16  3444              neg     T0
loc_19A18:
  ; XREF IN: 0x00019A14(Code_Near_Jump)
  00019A18  4E01              aadd    #1, SP
  00019A1A  4804              ret
