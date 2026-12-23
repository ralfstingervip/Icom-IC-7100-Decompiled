; ============================================================================
; Function: sub_FFF2D1AC
; Address:  0xFFF2D1AC - 0xFFF2D217 (size=107 bytes, chunks=1)
; Callees (6):
;   -> 0xFFF2B094 (sub_FFF2B094) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF2AF36 (sub_FFF2AF36) [Code_Near_Call]
;   -> 0xFFF2AF64 (sub_FFF2AF64) [Code_Near_Call]
;   -> 0xFFF2AE7B (sub_FFF2AE7B) [Code_Near_Call]
;   -> 0xFFF2D037 (sub_FFF2D037) [Code_Near_Call]
; ============================================================================

sub_FFF2D1AC:
  ; XREF IN: 0xFFF85BFC(Data_Offset)
  FFF2D1AC  6E69              pushm   r6-r9
  FFF2D1AE  FB5252B10000      mov.l   #byte_B152, r5  ; XREF OUT: 0x0000B152:byte_B152
  FFF2D1B4  EF29              mov.l   r2, r9
  FFF2D1B6  EF16              mov.l   r1, r6
  FFF2D1B8  B0D1              movu.b  2[r5], r1
  FFF2D1BA  B05A              movu.b  1[r5], r2
  FFF2D1BC  EF18              mov.l   r1, r8
  FFF2D1BE  EF27              mov.l   r2, r7
  FFF2D1C0  05D4DEFF          bsr.a   sub_FFF2B094  ; XREF OUT: 0xFFF2B094:sub_FFF2B094
  FFF2D1C4  FB1296D50000      mov.l   #byte_D596, r1  ; XREF OUT: 0x0000D596:byte_D596
  FFF2D1CA  754310            mov.l   #10h, r3
  FFF2D1CD  EF62              mov.l   r6, r2
  FFF2D1CF  052CE404          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF2D1D3  6101              cmp     #0, r1
  FFF2D1D5  203A              beq.b   loc_FFF2D20F  ; XREF OUT: 0xFFF2D20F:loc_FFF2D20F
  FFF2D1D7  FB1296D50000      mov.l   #byte_D596, r1  ; XREF OUT: 0x0000D596:byte_D596
  FFF2D1DD  754310            mov.l   #10h, r3
  FFF2D1E0  EF62              mov.l   r6, r2
  FFF2D1E2  7F8F              smovf
  FFF2D1E4  EF81              mov.l   r8, r1
  FFF2D1E6  EF72              mov.l   r7, r2
  FFF2D1E8  054EDDFF          bsr.a   sub_FFF2AF36  ; XREF OUT: 0xFFF2AF36:sub_FFF2AF36
  FFF2D1EC  EF16              mov.l   r1, r6
  FFF2D1EE  EF81              mov.l   r8, r1
  FFF2D1F0  EF72              mov.l   r7, r2
  FFF2D1F2  0572DDFF          bsr.a   sub_FFF2AF64  ; XREF OUT: 0xFFF2AF64:sub_FFF2AF64
  FFF2D1F6  6040              sub     #4, sp
  FFF2D1F8  C301              mov.b   r1, 4+var_4[sp]
  FFF2D1FA  FB324DD50000      mov.l   #byte_D54D, r3  ; XREF OUT: 0x0000D54D:byte_D54D
  FFF2D200  EF81              mov.l   r8, r1
  FFF2D202  EF72              mov.l   r7, r2
  FFF2D204  EF64              mov.l   r6, r4
  FFF2D206  0575DCFF          bsr.a   sub_FFF2AE7B  ; XREF OUT: 0xFFF2AE7B:sub_FFF2AE7B
  FFF2D20A  6240              add     #4, sp
  FFF2D20C  392BFE            bsr.w   sub_FFF2D037  ; XREF OUT: 0xFFF2D037:sub_FFF2D037
loc_FFF2D20F:
  ; XREF IN: 0xFFF2D1D5(Code_Near_Jump)
  FFF2D20F  F89404            mov.b   #4, [r9]
  FFF2D212  6611              mov.l   #1, r1
  FFF2D214  3F6904            rtsd    #10h, r6-r9
