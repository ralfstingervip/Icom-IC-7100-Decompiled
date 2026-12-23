; ============================================================================
; Function: sub_FFF2D68E
; Address:  0xFFF2D68E - 0xFFF2D6C1 (size=51 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF2DBDA (sub_FFF2DBDA) [Code_Near_Call]
;   -> 0xFFF2D037 (sub_FFF2D037) [Code_Near_Call]
; ============================================================================

sub_FFF2D68E:
  ; XREF IN: 0xFFF85BBC(Data_Offset)
  FFF2D68E  7EA6              push.l  r6
  FFF2D690  6040              sub     #4, sp
  FFF2D692  EF16              mov.l   r1, r6
  FFF2D694  05A01201          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF2D698  057A1301          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF2D69C  EF01              mov.l   sp, r1
  FFF2D69E  6613              mov.l   #1, r3
  FFF2D6A0  EF62              mov.l   r6, r2
  FFF2D6A2  393805            bsr.w   sub_FFF2DBDA  ; XREF OUT: 0xFFF2DBDA:sub_FFF2DBDA
  FFF2D6A5  FB32C1D50000      mov.l   #byte_D5C1, r3  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF2D6AB  71350A            add     #0Ah, r3, r5
  FFF2D6AE  EC54              mov.l   [r5], r4
  FFF2D6B0  EC05              mov.l   4+var_4[sp], r5
  FFF2D6B2  4754              cmp     r5, r4
  FFF2D6B4  10                beq.s   loc_FFF2D6BC  ; XREF OUT: 0xFFF2D6BC:loc_FFF2D6BC
  FFF2D6B5  62A3              add     #0Ah, r3
  FFF2D6B7  E335              mov.l   r5, [r3]
  FFF2D6B9  397EF9            bsr.w   sub_FFF2D037  ; XREF OUT: 0xFFF2D037:sub_FFF2D037
loc_FFF2D6BC:
  ; XREF IN: 0xFFF2D6B4(Code_Near_Jump)
  FFF2D6BC  6611              mov.l   #1, r1
  FFF2D6BE  3F6602            rtsd    #8, r6-r6
