; ============================================================================
; Function: sub_FFF2D43A
; Address:  0xFFF2D43A - 0xFFF2D46A (size=48 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF15617 (sub_FFF15617) [Code_Near_Call]
; ============================================================================

sub_FFF2D43A:
  ; XREF IN: 0xFFF85CAC(Data_Offset)
  FFF2D43A  FB5252B10000      mov.l   #byte_B152, r5  ; XREF OUT: 0x0000B152:byte_B152
  FFF2D440  5855              movu.b  [r5], r5
  FFF2D442  FB42585BF8FF      mov.l   #unk_FFF85B58, r4  ; XREF OUT: 0xFFF85B58:unk_FFF85B58
  FFF2D448  751524            mul     #24h, r5 ; '$'
  FFF2D44B  4B54              add     r5, r4
  FFF2D44D  F54A05            push.l  14h[r4]
  FFF2D450  6040              sub     #4, sp
  FFF2D452  C1400D            mov.b   0Dh[r4], 8+var_8[sp]
  FFF2D455  B145              movu.b  4[r4], r5
  FFF2D457  B341              movu.b  0Ch[r4], r1
  FFF2D459  FB32B7C00000      mov.l   #byte_C0B7, r3  ; XREF OUT: 0x0000C0B7:byte_C0B7
  FFF2D45F  754210            mov.l   #10h, r2
  FFF2D462  EF54              mov.l   r5, r4
  FFF2D464  05B381FE          bsr.a   sub_FFF15617  ; XREF OUT: 0xFFF15617:sub_FFF15617
  FFF2D468  6702              rtsd    #2
