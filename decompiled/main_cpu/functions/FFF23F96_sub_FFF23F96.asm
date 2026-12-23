; ============================================================================
; Function: sub_FFF23F96
; Address:  0xFFF23F96 - 0xFFF23FCF (size=57 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF158B3 (sub_FFF158B3) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF23F96:
  ; XREF IN: 0xFFF7F98C(Data_Offset)
  FFF23F96  7EA6              push.l  r6
  FFF23F98  FB4240050000      mov.l   #byte_540, r4  ; XREF OUT: 0x00000540:byte_540
  FFF23F9E  B0C5              movu.b  2[r4], r5
  FFF23FA0  6105              cmp     #0, r5
  FFF23FA2  19                bne.s   loc_FFF23FAB  ; XREF OUT: 0xFFF23FAB:loc_FFF23FAB
  FFF23FA3  051019FF          bsr.a   sub_FFF158B3  ; XREF OUT: 0xFFF158B3:sub_FFF158B3
  FFF23FA7  6101              cmp     #0, r1
  FFF23FA9  200F              beq.b   loc_FFF23FB8  ; XREF OUT: 0xFFF23FB8:loc_FFF23FB8
loc_FFF23FAB:
  ; XREF IN: 0xFFF23FA2(Code_Near_Jump)
  FFF23FAB  FB4240050000      mov.l   #byte_540, r4  ; XREF OUT: 0x00000540:byte_540
  FFF23FB1  B0C5              movu.b  2[r4], r5
  FFF23FB3  6616              mov.l   #1, r6
  FFF23FB5  6115              cmp     #1, r5
  FFF23FB7  1B                bne.s   loc_FFF23FBA  ; XREF OUT: 0xFFF23FBA:loc_FFF23FBA
loc_FFF23FB8:
  ; XREF IN: 0xFFF23FA9(Code_Near_Jump)
  FFF23FB8  6646              mov.l   #4, r6
loc_FFF23FBA:
  ; XREF IN: 0xFFF23FB7(Code_Near_Jump)
  FFF23FBA  FB227A3BF2FF      mov.l   #sub_FFF23B7A, r2  ; XREF OUT: 0xFFF23B7A:sub_FFF23B7A
  FFF23FC0  6604              mov.l   #0, r4
  FFF23FC2  754325            mov.l   #25h, r3 ; '%'
  FFF23FC5  EF21              mov.l   r2, r1
  FFF23FC7  3989AC            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF23FCA  EF61              mov.l   r6, r1
  FFF23FCC  3F6601            rtsd    #4, r6-r6
