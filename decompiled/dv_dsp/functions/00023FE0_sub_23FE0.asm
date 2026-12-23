; ============================================================================
; Function: sub_23FE0
; Address:  0x00023FE0 - 0x0002400E (size=46 bytes, chunks=1)
; ============================================================================

sub_23FE0:
  00023FE0  5066              psh     T2
  00023FE2  4663              bset    FRCT
  00023FE4  2286              mov     AR0, T2
  00023FE6  4617              bset    SMUL
  00023FE8  5340              || mov T0, hi(AC0)
  00023FEA  5808              mpy     T2, AC0
  00023FEC  2559              || add T1, AR1
  00023FEE  3C06              mov     #0, T2
  00023FF0  9E80              xccpart AC0 == #0
  00023FF2  4616              bclr    SMUL
  00023FF4  4662              bclr    FRCT
  00023FF6  100920            mant    AC0, AC0
  00023FF9  9F90              xccpart AC0 != #0
  00023FFB  2469              add     T2, AR1
  00023FFD  440B              mov     hi(AC0), AR3
  00023FFF  4404              mov     hi(AC0), T0
  00024001  E64100            mov     #0, *AR2
  00024004  9E0B              || xcc AR3 == #0
  00024006  C941              mov     AR1, *AR2
  00024008  9E1B              || xcc AR3 != #0
  0002400A  5062              pop     T2
  0002400C  4804              ret
