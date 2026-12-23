; ============================================================================
; Function: sub_FFF2D084
; Address:  0xFFF2D084 - 0xFFF2D0AE (size=42 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF15617 (sub_FFF15617) [Code_Near_Call]
; ============================================================================

sub_FFF2D084:
  ; XREF IN: 0xFFF85D60(Data_Offset), 0xFFF85D84(Data_Offset), 0xFFF85DA8(Data_Offset)
  FFF2D084  FBF252B10000      mov.l   #byte_B152, r15  ; XREF OUT: 0x0000B152:byte_B152
  FFF2D08A  58F5              movu.b  [r15], r5
  FFF2D08C  FB22585BF8FF      mov.l   #unk_FFF85B58, r2  ; XREF OUT: 0xFFF85B58:unk_FFF85B58
  FFF2D092  751524            mul     #24h, r5 ; '$'
  FFF2D095  4B52              add     r5, r2
  FFF2D097  F52A05            push.l  14h[r2]
  FFF2D09A  6040              sub     #4, sp
  FFF2D09C  C1200D            mov.b   0Dh[r2], 8+var_8[sp]
  FFF2D09F  B124              movu.b  4[r2], r4
  FFF2D0A1  A8A3              mov.l   8[r2], r3
  FFF2D0A3  B321              movu.b  0Ch[r2], r1
  FFF2D0A5  59F201            movu.b  1[r15], r2
  FFF2D0A8  056F85FE          bsr.a   sub_FFF15617  ; XREF OUT: 0xFFF15617:sub_FFF15617
  FFF2D0AC  6702              rtsd    #2
