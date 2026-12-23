; ============================================================================
; Function: sub_FFF3B3A9
; Address:  0xFFF3B3A9 - 0xFFF3B3BD (size=20 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF54F9A (sub_FFF54F9A) [Code_Near_Call]
;   -> 0xFFF3B28F (sub_FFF3B27E) [Code_Near_Jump]
; ============================================================================

sub_FFF3B3A9:
  ; XREF IN: 0xFFF86AD8(Data_Offset)
  FFF3B3A9  FB4222D90000      mov.l   #byte_D922, r4  ; XREF OUT: 0x0000D922:byte_D922
  FFF3B3AF  5845              movu.b  [r4], r5
  FFF3B3B1  6105              cmp     #0, r5
  FFF3B3B3  1F                bne.s   loc_FFF3B3BA  ; XREF OUT: 0xFFF3B3BA:loc_FFF3B3BA
  FFF3B3B4  6621              mov.l   #2, r1
  FFF3B3B6  05E49B01          bsr.a   sub_FFF54F9A  ; XREF OUT: 0xFFF54F9A:sub_FFF54F9A
loc_FFF3B3BA:
  ; XREF IN: 0xFFF3B3B3(Code_Near_Jump)
  FFF3B3BA  38D5FE            bra.w   loc_FFF3B28F  ; XREF OUT: 0xFFF3B28F:loc_FFF3B28F
