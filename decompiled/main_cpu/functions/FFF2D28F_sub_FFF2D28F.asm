; ============================================================================
; Function: sub_FFF2D28F
; Address:  0xFFF2D28F - 0xFFF2D2CA (size=59 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF15617 (sub_FFF15617) [Code_Near_Call]
; ============================================================================

sub_FFF2D28F:
  ; XREF IN: 0xFFF85C40(Data_Offset)
  FFF2D28F  FB2252B10000      mov.l   #byte_B152, r2  ; XREF OUT: 0x0000B152:byte_B152
  FFF2D295  5825              movu.b  [r2], r5
  FFF2D297  FB42585BF8FF      mov.l   #unk_FFF85B58, r4  ; XREF OUT: 0xFFF85B58:unk_FFF85B58
  FFF2D29D  751524            mul     #24h, r5 ; '$'
  FFF2D2A0  B02A              movu.b  1[r2], r2
  FFF2D2A2  4B54              add     r5, r4
  FFF2D2A4  6012              sub     #1, r2
  FFF2D2A6  F54A05            push.l  14h[r4]
  FFF2D2A9  6040              sub     #4, sp
  FFF2D2AB  C1400D            mov.b   0Dh[r4], 8+var_8[sp]
  FFF2D2AE  594F04            movu.b  4[r4], r15
  FFF2D2B1  EF25              mov.l   r2, r5
  FFF2D2B3  FB328ED10000      mov.l   #byte_D18E, r3  ; XREF OUT: 0x0000D18E:byte_D18E
  FFF2D2B9  751546            mul     #46h, r5 ; 'F'
  FFF2D2BC  B341              movu.b  0Ch[r4], r1
  FFF2D2BE  4B53              add     r5, r3
  FFF2D2C0  EFF4              mov.l   r15, r4
  FFF2D2C2  5B22              movu.b  r2, r2
  FFF2D2C4  055383FE          bsr.a   sub_FFF15617  ; XREF OUT: 0xFFF15617:sub_FFF15617
  FFF2D2C8  6702              rtsd    #2
