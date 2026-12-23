; ============================================================================
; Function: sub_1655A
; Address:  0x0001655A - 0x00016594 (size=58 bytes, chunks=1)
; ============================================================================

sub_1655A:
  0001655A  9080              mov     XAR0, AC0
  0001655C  2242              mov     T0, AC2
  0001655E  2253              mov     T1, AC3
  00016560  76FFF892          bfxtr   #0FFF8h, AC2, AR1
  00016564  7DFFFF19          and     #0FFFFh, AR1, AC1
  00016568  2410              add     AC1, AC0
  0001656A  3729              || not AC2, AR1
  0001656C  900B              mov     AC0, XAR3
  0001656E  7A00000A          mov     #0 << #16, AC0
  00016572  180719            and     #7, AR1, AC1
  00016575  7E52D900          or      #52D9h, AC0, AC0
  00016579  2410              add     AC1, AC0
  0001657B  900A              mov     AC0, XAR2
  0001657D  102701            sftl    AC2, #1, AC0
  00016580  A941              mov     *AR2, AR1
  00016582  370A              || not AC0, AR2
  00016584  180E5A            and     #0Eh, AR2, T1
  00016587  5C34              sftl    AC3, T1, AC0
  00016589  3799              || not AR1
  0001658B  D96199            and     *AR3, AR1, AR1
  0001658E  2A09              or      AC0, AR1
  00016590  C961              mov     AR1, *AR3
  00016592  4804              ret
