; ============================================================================
; Function: sub_FFF3B3D1
; Address:  0xFFF3B3D1 - 0xFFF3B3EA (size=25 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF54F9A (sub_FFF54F9A) [Code_Near_Call]
;   -> 0xFFF55093 (sub_FFF55093) [Code_Near_Call]
;   -> 0xFFF3B28F (sub_FFF3B27E) [Code_Near_Jump]
; ============================================================================

sub_FFF3B3D1:
  ; XREF IN: 0xFFF86B08(Data_Offset)
  FFF3B3D1  FB4222D90000      mov.l   #byte_D922, r4  ; XREF OUT: 0x0000D922:byte_D922
  FFF3B3D7  5845              movu.b  [r4], r5
  FFF3B3D9  6105              cmp     #0, r5
  FFF3B3DB  18                bne.s   loc_FFF3B3E3  ; XREF OUT: 0xFFF3B3E3:loc_FFF3B3E3
  FFF3B3DC  6641              mov.l   #4, r1
  FFF3B3DE  05BC9B01          bsr.a   sub_FFF54F9A  ; XREF OUT: 0xFFF54F9A:sub_FFF54F9A
  FFF3B3E2  0D                bra.s   loc_FFF3B3E7  ; XREF OUT: 0xFFF3B3E7:loc_FFF3B3E7
loc_FFF3B3E3:
  ; XREF IN: 0xFFF3B3DB(Code_Near_Jump)
  FFF3B3E3  05B09C01          bsr.a   sub_FFF55093  ; XREF OUT: 0xFFF55093:sub_FFF55093
loc_FFF3B3E7:
  ; XREF IN: 0xFFF3B3E2(Code_Near_Jump)
  FFF3B3E7  38A8FE            bra.w   loc_FFF3B28F  ; XREF OUT: 0xFFF3B28F:loc_FFF3B28F
