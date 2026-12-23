; ============================================================================
; Function: sub_FFF1F192
; Address:  0xFFF1F192 - 0xFFF1F1B1 (size=31 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF1F192:
  ; XREF IN: 0xFFF7F264(Data_Offset)
  FFF1F192  FB22C9F1F1FF      mov.l   #sub_FFF1F1C9, r2  ; XREF OUT: 0xFFF1F1C9:sub_FFF1F1C9
  FFF1F198  FB12B1F1F1FF      mov.l   #sub_FFF1F1B1, r1  ; XREF OUT: 0xFFF1F1B1:sub_FFF1F1B1
  FFF1F19E  6604              mov.l   #0, r4
  FFF1F1A0  7543C8            mov.l   #-38h, r3
  FFF1F1A3  39ADFA            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF1F1A6  6611              mov.l   #1, r1
  FFF1F1A8  FB425C060000      mov.l   #byte_65C, r4  ; XREF OUT: 0x0000065C:byte_65C
  FFF1F1AE  8341              mov.b   r1, 0Ch[r4]
  FFF1F1B0  02                rts
