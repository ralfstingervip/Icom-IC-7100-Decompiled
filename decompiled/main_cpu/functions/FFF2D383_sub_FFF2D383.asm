; ============================================================================
; Function: sub_FFF2D383
; Address:  0xFFF2D383 - 0xFFF2D3B0 (size=45 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF15617 (sub_FFF15617) [Code_Near_Call]
; ============================================================================

sub_FFF2D383:
  ; XREF IN: 0xFFF85CD0(Data_Offset)
  FFF2D383  FB5252B10000      mov.l   #byte_B152, r5  ; XREF OUT: 0x0000B152:byte_B152
  FFF2D389  5855              movu.b  [r5], r5
  FFF2D38B  FB42585BF8FF      mov.l   #unk_FFF85B58, r4  ; XREF OUT: 0xFFF85B58:unk_FFF85B58
  FFF2D391  751524            mul     #24h, r5 ; '$'
  FFF2D394  4B54              add     r5, r4
  FFF2D396  F54A05            push.l  14h[r4]
  FFF2D399  6040              sub     #4, sp
  FFF2D39B  C1400D            mov.b   0Dh[r4], 8+var_8[sp]
  FFF2D39E  B341              movu.b  0Ch[r4], r1
  FFF2D3A0  FB32591C0100      mov.l   #byte_11C59, r3  ; XREF OUT: 0x00011C59:byte_11C59
  FFF2D3A6  66F4              mov.l   #0Fh, r4
  FFF2D3A8  6602              mov.l   #0, r2
  FFF2D3AA  056D82FE          bsr.a   sub_FFF15617  ; XREF OUT: 0xFFF15617:sub_FFF15617
  FFF2D3AE  6702              rtsd    #2
