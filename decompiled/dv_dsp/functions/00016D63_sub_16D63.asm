; ============================================================================
; Function: sub_16D63
; Address:  0x00016D63 - 0x00016D90 (size=45 bytes, chunks=1)
; ============================================================================

sub_16D63:
  00016D63  040428            bcc     locret_16D8E, T0 == #0  ; XREF OUT: 0x00016D8E:locret_16D8E
  00016D66  7C0001A4          sub     #1, T0, AR2
  00016D6A  52AE              mov     AR2, BRC0
  00016D6C  4A9C              rptblocal loc_16D8C  ; XREF OUT: 0x00016D8C:loc_16D8C
  00016D6E  3D0B              || mov #0, AR3
  00016D70  EC00B8            btst    @0, AR3, TC1
  00016D73  A023              mov     *AR1+, AC0
  00016D75  9E74              || xcc !TC1
  00016D77  100708            sftl    AC0, #8
  00016D7A  C001              mov     AC0, *AR0
  00016D7C  9E74              || xcc !TC1
  00016D7E  DF23A3            mov     uns(low_byte(*AR1+)), AR2
  00016D81  9E64              || xcc TC1
  00016D83  DA01AA            or      *AR0, AR2, AR2
  00016D86  9E64              || xcc TC1
  00016D88  CA03              mov     AR2, *AR0+
  00016D8A  9E64              || xcc TC1
loc_16D8C:
  ; XREF IN: 0x00016D6C(Data_Informational)
  00016D8C  401B              add     #1, AR3
locret_16D8E:
  ; XREF IN: 0x00016D63(Code_Near_Jump)
  00016D8E  4804              ret
