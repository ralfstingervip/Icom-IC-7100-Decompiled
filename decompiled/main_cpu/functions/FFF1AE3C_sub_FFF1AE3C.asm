; ============================================================================
; Function: sub_FFF1AE3C
; Address:  0xFFF1AE3C - 0xFFF1AE70 (size=52 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2BF89 (sub_FFF2BEFF) [Code_Near_Call]
; ============================================================================

sub_FFF1AE3C:
  ; XREF IN: 0xFFF2BF89(Code_Near_Call)
  FFF1AE3C  ED0F01            mov.l   arg_0[sp], r15
  FFF1AE3F  5F11              movu.w  r1, r1
  FFF1AE41  5F22              movu.w  r2, r2
  FFF1AE43  5F33              movu.w  r3, r3
  FFF1AE45  5F44              movu.w  r4, r4
  FFF1AE47  EF15              mov.l   r1, r5
  FFF1AE49  610F              cmp     #0, r15
  FFF1AE4B  2013              beq.b   loc_FFF1AE5E  ; XREF OUT: 0xFFF1AE5E:loc_FFF1AE5E
  FFF1AE4D  4B41              add     r4, r1
  FFF1AE4F  4751              cmp     r5, r1
  FFF1AE51  2906              blt.b   loc_FFF1AE57  ; XREF OUT: 0xFFF1AE57:loc_FFF1AE57
  FFF1AE53  4731              cmp     r3, r1
  FFF1AE55  2B04              ble.b   loc_FFF1AE59  ; XREF OUT: 0xFFF1AE59:loc_FFF1AE59
loc_FFF1AE57:
  ; XREF IN: 0xFFF1AE51(Code_Near_Jump)
  FFF1AE57  EF31              mov.l   r3, r1
loc_FFF1AE59:
  ; XREF IN: 0xFFF1AE55(Code_Near_Jump)
  FFF1AE59  FC1321            max     r2, r1
  FFF1AE5C  2E11              bra.b   loc_FFF1AE6D  ; XREF OUT: 0xFFF1AE6D:loc_FFF1AE6D
loc_FFF1AE5E:
  ; XREF IN: 0xFFF1AE4B(Code_Near_Jump)
  FFF1AE5E  4341              sub     r4, r1
  FFF1AE60  4751              cmp     r5, r1
  FFF1AE62  2A06              bgt.b   loc_FFF1AE68  ; XREF OUT: 0xFFF1AE68:loc_FFF1AE68
  FFF1AE64  4721              cmp     r2, r1
  FFF1AE66  2804              bge.b   loc_FFF1AE6A  ; XREF OUT: 0xFFF1AE6A:loc_FFF1AE6A
loc_FFF1AE68:
  ; XREF IN: 0xFFF1AE62(Code_Near_Jump)
  FFF1AE68  EF21              mov.l   r2, r1
loc_FFF1AE6A:
  ; XREF IN: 0xFFF1AE66(Code_Near_Jump)
  FFF1AE6A  FC1731            min     r3, r1
loc_FFF1AE6D:
  ; XREF IN: 0xFFF1AE5C(Code_Near_Jump)
  FFF1AE6D  5F11              movu.w  r1, r1
  FFF1AE6F  02                rts
