; ============================================================================
; Function: sub_16D3D
; Address:  0x00016D3D - 0x00016D63 (size=38 bytes, chunks=1)
; ============================================================================

sub_16D3D:
  00016D3D  040421            bcc     locret_16D61, T0 == #0  ; XREF OUT: 0x00016D61:locret_16D61
  00016D40  7C0001A4          sub     #1, T0, AR2
  00016D44  52AE              mov     AR2, BRC0
  00016D46  4A95              rptblocal loc_16D5F  ; XREF OUT: 0x00016D5F:loc_16D5F
  00016D48  3D0B              || mov #0, AR3
  00016D4A  EC00B8            btst    @0, AR3, TC1
  00016D4D  DF21A1            mov     uns(high_byte(*AR1)), AR2
  00016D50  9E74              || xcc !TC1
  00016D52  CA03              mov     AR2, *AR0+
  00016D54  9E74              || xcc !TC1
  00016D56  DF23A3            mov     uns(low_byte(*AR1+)), AR2
  00016D59  9E64              || xcc TC1
  00016D5B  CA03              mov     AR2, *AR0+
  00016D5D  9E64              || xcc TC1
loc_16D5F:
  ; XREF IN: 0x00016D46(Data_Informational)
  00016D5F  401B              add     #1, AR3
locret_16D61:
  ; XREF IN: 0x00016D3D(Code_Near_Jump)
  00016D61  4804              ret
