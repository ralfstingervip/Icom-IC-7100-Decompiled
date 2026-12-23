; ============================================================================
; Function: sub_FFF34A3D
; Address:  0xFFF34A3D - 0xFFF34A4E (size=17 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Jump]
; ============================================================================

sub_FFF34A3D:
  ; XREF IN: 0xFFF7FDD4(Data_Offset)
  FFF34A3D  6603              mov.l   #0, r3
  FFF34A3F  FB22294AF3FF      mov.l   #sub_FFF34A29, r2  ; XREF OUT: 0xFFF34A29:sub_FFF34A29
  FFF34A45  EF34              mov.l   r3, r4
  FFF34A47  754152            mov.l   #52h, r1 ; 'R'
  FFF34A4A  0423C5FD          bra.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
