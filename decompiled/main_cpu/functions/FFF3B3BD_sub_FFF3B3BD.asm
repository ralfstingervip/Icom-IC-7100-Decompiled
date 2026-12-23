; ============================================================================
; Function: sub_FFF3B3BD
; Address:  0xFFF3B3BD - 0xFFF3B3D1 (size=20 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF54F9A (sub_FFF54F9A) [Code_Near_Call]
;   -> 0xFFF3B28F (sub_FFF3B27E) [Code_Near_Jump]
; ============================================================================

sub_FFF3B3BD:
  ; XREF IN: 0xFFF86AF0(Data_Offset)
  FFF3B3BD  FB4222D90000      mov.l   #byte_D922, r4  ; XREF OUT: 0x0000D922:byte_D922
  FFF3B3C3  5845              movu.b  [r4], r5
  FFF3B3C5  6105              cmp     #0, r5
  FFF3B3C7  1F                bne.s   loc_FFF3B3CE  ; XREF OUT: 0xFFF3B3CE:loc_FFF3B3CE
  FFF3B3C8  6631              mov.l   #3, r1
  FFF3B3CA  05D09B01          bsr.a   sub_FFF54F9A  ; XREF OUT: 0xFFF54F9A:sub_FFF54F9A
loc_FFF3B3CE:
  ; XREF IN: 0xFFF3B3C7(Code_Near_Jump)
  FFF3B3CE  38C1FE            bra.w   loc_FFF3B28F  ; XREF OUT: 0xFFF3B28F:loc_FFF3B28F
