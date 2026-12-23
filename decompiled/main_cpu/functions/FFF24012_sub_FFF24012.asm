; ============================================================================
; Function: sub_FFF24012
; Address:  0xFFF24012 - 0xFFF24031 (size=31 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF15BD4 (sub_FFF15BD4) [Code_Near_Call]
;   -> 0xFFF1D881 (sub_FFF1D881) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF24012:
  ; XREF IN: 0xFFF7F994(Data_Offset)
  FFF24012  05C21BFF          bsr.a   sub_FFF15BD4  ; XREF OUT: 0xFFF15BD4:sub_FFF15BD4
  FFF24016  6101              cmp     #0, r1
  FFF24018  1F                bne.s   loc_FFF2401F  ; XREF OUT: 0xFFF2401F:loc_FFF2401F
  FFF24019  396898            bsr.w   sub_FFF1D881  ; XREF OUT: 0xFFF1D881:sub_FFF1D881
  FFF2401C  6601              mov.l   #0, r1
  FFF2401E  02                rts
loc_FFF2401F:
  ; XREF IN: 0xFFF24018(Code_Near_Jump)
  FFF2401F  6602              mov.l   #0, r2
  FFF24021  FB12FD3FF2FF      mov.l   #sub_FFF23FFD, r1  ; XREF OUT: 0xFFF23FFD:sub_FFF23FFD
  FFF24027  EF24              mov.l   r2, r4
  FFF24029  EF23              mov.l   r2, r3
  FFF2402B  3925AC            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF2402E  6611              mov.l   #1, r1
  FFF24030  02                rts
