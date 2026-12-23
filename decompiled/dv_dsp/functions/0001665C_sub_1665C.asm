; ============================================================================
; Function: sub_1665C
; Address:  0x0001665C - 0x0001668A (size=46 bytes, chunks=1)
; Callers (3):
;   <- 0x00013FA6 (sub_13EEE) [Code_Near_Call]
;   <- 0x0001423F (sub_14201) [Code_Near_Call]
;   <- 0x00014852 (sub_1483C) [Code_Near_Call]
; ============================================================================

sub_1665C:
  ; XREF IN: 0x00013FA6(Code_Near_Call), 0x0001423F(Code_Near_Call), 0x00014852(Code_Near_Call)
  0001665C  9081              mov     XAR0, AC1
  0001665E  2243              mov     T0, AC3
  00016660  3639              not     AC3, AR1
  00016662  7A00000A          mov     #0 << #16, AC0
  00016666  180F29            and     #0Fh, AR1, AC2
  00016669  7E526600          or      #5266h, AC0, AC0
  0001666D  76FFF093          bfxtr   #0FFF0h, AC3, AR1
  00016671  2420              add     AC2, AC0
  00016673  7DFFFF29          and     #0FFFFh, AR1, AC2
  00016677  2421              add     AC2, AC1
  00016679  901B              mov     AC1, XAR3
  0001667B  A961              mov     *AR3, AR1
  0001667D  900B              mov     AC0, XAR3
  0001667F  D96199            and     *AR3, AR1, AR1
  00016682  3C04              mov     #0, T0
  00016684  3C14              mov     #1, T0
  00016686  9E99              xccpart AR1 != #0
  00016688  4804              ret
