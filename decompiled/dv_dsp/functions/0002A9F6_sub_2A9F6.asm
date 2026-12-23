; ============================================================================
; Function: sub_2A9F6
; Address:  0x0002A9F6 - 0x0002AA2C (size=54 bytes, chunks=1)
; Callers (2):
;   <- 0x00028BBF (sub_28B54) [Code_Near_Call]
;   <- 0x0002B453 (sub_2B420) [Code_Near_Call]
; ============================================================================

sub_2A9F6:
  ; XREF IN: 0x00028BBF(Code_Near_Call), 0x0002B453(Code_Near_Call)
  0002A9F6  7A08000A          mov     #800h << #16, AC0
  0002A9FA  5341              || mov T0, hi(AC1)
  0002A9FC  2410              add     AC1, AC0
  0002A9FE  100500            sfts    AC0, #0
  0002AA01  7A73CA1A          mov     #73CAh << #16, AC1
  0002AA05  2610              sub     AC1, AC0
  0002AA07  7AC0A80A          mov     #-3F58h << #16, AC0
  0002AA0B  4505              || mov hi(AC0), T1
  0002AA0D  100700            sftl    AC0, #0
  0002AA10  5804              mpy     T1, AC0
  0002AA12  100538            sfts    AC0, #-8
  0002AA15  540B              round   AC0
  0002AA17  4404              mov     hi(AC0), T0
  0002AA19  3D49              || mov #4, AR1
  0002AA1B  124890            cmp     T0 >= AR1, TC1
  0002AA1E  76FFC498          mov     #-3Ch, AR1
  0002AA22  9EF4              xccpart !TC1
  0002AA24  2E94              max     AR1, T0
  0002AA26  3C34              mov     #3, T0
  0002AA28  9EE4              xccpart TC1
  0002AA2A  4804              ret
