; ============================================================================
; Function: sub_FFF0FED0
; Address:  0xFFF0FED0 - 0xFFF0FF15 (size=69 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0FC90 (sub_FFF0FC3C) [Code_Near_Call]
;   <- 0xFFF2C3D8 (sub_FFF2C2D2) [Code_Near_Call]
; ============================================================================

sub_FFF0FED0:
  ; XREF IN: 0xFFF0FC90(Code_Near_Call), 0xFFF2C3D8(Code_Near_Call)
  FFF0FED0  7EA6              push.l  r6
  FFF0FED2  B205              movu.b  arg_0[sp], r5
  FFF0FED4  EF16              mov.l   r1, r6
  FFF0FED6  5F2F              movu.w  r2, r15
  FFF0FED8  5F31              movu.w  r3, r1
  FFF0FEDA  EF43              mov.l   r4, r3
  FFF0FEDC  5C64              movu.w  [r6], r4
  FFF0FEDE  6105              cmp     #0, r5
  FFF0FEE0  2016              beq.b   loc_FFF0FEF6  ; XREF OUT: 0xFFF0FEF6:loc_FFF0FEF6
  FFF0FEE2  4B43              add     r4, r3
  FFF0FEE4  5F32              movu.w  r3, r2
  FFF0FEE6  EF23              mov.l   r2, r3
  FFF0FEE8  4742              cmp     r4, r2
  FFF0FEEA  2906              blt.b   loc_FFF0FEF0  ; XREF OUT: 0xFFF0FEF0:loc_FFF0FEF0
  FFF0FEEC  4713              cmp     r1, r3
  FFF0FEEE  2B1B              ble.b   loc_FFF0FF09  ; XREF OUT: 0xFFF0FF09:loc_FFF0FF09
loc_FFF0FEF0:
  ; XREF IN: 0xFFF0FEEA(Code_Near_Jump)
  FFF0FEF0  EF12              mov.l   r1, r2
  FFF0FEF2  EF13              mov.l   r1, r3
  FFF0FEF4  2E15              bra.b   loc_FFF0FF09  ; XREF OUT: 0xFFF0FF09:loc_FFF0FF09
loc_FFF0FEF6:
  ; XREF IN: 0xFFF0FEE0(Code_Near_Jump)
  FFF0FEF6  FF0234            sub     r3, r4, r2
  FFF0FEF9  5F22              movu.w  r2, r2
  FFF0FEFB  EF23              mov.l   r2, r3
  FFF0FEFD  4742              cmp     r4, r2
  FFF0FEFF  2A06              bgt.b   loc_FFF0FF05  ; XREF OUT: 0xFFF0FF05:loc_FFF0FF05
  FFF0FF01  47F3              cmp     r15, r3
  FFF0FF03  2806              bge.b   loc_FFF0FF09  ; XREF OUT: 0xFFF0FF09:loc_FFF0FF09
loc_FFF0FF05:
  ; XREF IN: 0xFFF0FEFF(Code_Near_Jump)
  FFF0FF05  EFF2              mov.l   r15, r2
  FFF0FF07  EFF3              mov.l   r15, r3
loc_FFF0FF09:
  ; XREF IN: 0xFFF0FEEE(Code_Near_Jump), 0xFFF0FEF4(Code_Near_Jump), 0xFFF0FF03(Code_Near_Jump)
  FFF0FF09  6601              mov.l   #0, r1
  FFF0FF0B  4743              cmp     r4, r3
  FFF0FF0D  15                beq.s   loc_FFF0FF12  ; XREF OUT: 0xFFF0FF12:loc_FFF0FF12
  FFF0FF0E  D362              mov.w   r2, [r6]
  FFF0FF10  6611              mov.l   #1, r1
loc_FFF0FF12:
  ; XREF IN: 0xFFF0FF0D(Code_Near_Jump)
  FFF0FF12  3F6601            rtsd    #4, r6-r6
