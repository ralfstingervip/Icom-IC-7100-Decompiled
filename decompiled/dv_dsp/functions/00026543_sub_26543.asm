; ============================================================================
; Function: sub_26543
; Address:  0x00026543 - 0x00026577 (size=52 bytes, chunks=1)
; Callers (1):
;   <- 0x0002369F (sub_23560) [Code_Near_Call]
; ============================================================================

sub_26543:
  ; XREF IN: 0x0002369F(Code_Near_Call)
  00026543  043A2D            bcc     loc_26573, AR2 <= #0  ; XREF OUT: 0x00026573:loc_26573
  00026546  421A              sub     #1, AR2
  00026548  52AE              mov     AR2, BRC0
  0002654A  5240              mov     T0, hi(AC0)
  0002654C  5CC5              sfts    AC0, T1, AC3
  0002654E  4693              bset    SATD
  00026550  4A9A              rptblocal loc_2656E  ; XREF OUT: 0x0002656E:loc_2656E
  00026552  3D00              || mov #0, AC0
  00026554  B233              mov     *AR1(short(#1)) << #16, AC2
  00026556  4505              || mov hi(AC0), T1
  00026558  ED2318            mov     dbl(*AR1+), AC1
  0002655B  4763              || bset FRCT
  0002655D  5656              mas     T1, AC1
  0002655F  10A700            sftl    AC2, #0
  00026562  4762              || bclr FRCT
  00026564  58A4              mpy     T1, AC2
  00026566  10A531            sfts    AC2, #-15
  00026569  2621              sub     AC2, AC1
  0002656B  ED0150            add     dbl(*AR0), AC1
loc_2656E:
  ; XREF IN: 0x00026550(Data_Informational)
  0002656E  EB0318            mov     AC1, dbl(*AR0+)
  00026571  2530              || add AC3, AC0
loc_26573:
  ; XREF IN: 0x00026543(Code_Near_Jump)
  00026573  4692              bclr    SATD
  00026575  4804              ret
