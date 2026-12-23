; ============================================================================
; Function: sub_FFF22F86
; Address:  0xFFF22F86 - 0xFFF22F99 (size=19 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF22F86:
  ; XREF IN: 0xFFF7F61C(Data_Offset)
  FFF22F86  FB22992FF2FF      mov.l   #sub_FFF22F99, r2  ; XREF OUT: 0xFFF22F99:sub_FFF22F99
  FFF22F8C  6604              mov.l   #0, r4
  FFF22F8E  754325            mov.l   #25h, r3 ; '%'
  FFF22F91  EF21              mov.l   r2, r1
  FFF22F93  39BDBC            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF22F96  6611              mov.l   #1, r1
  FFF22F98  02                rts
