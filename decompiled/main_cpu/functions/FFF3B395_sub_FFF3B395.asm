; ============================================================================
; Function: sub_FFF3B395
; Address:  0xFFF3B395 - 0xFFF3B3A9 (size=20 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF54F9A (sub_FFF54F9A) [Code_Near_Call]
;   -> 0xFFF3B28F (sub_FFF3B27E) [Code_Near_Jump]
; ============================================================================

sub_FFF3B395:
  ; XREF IN: 0xFFF86AC0(Data_Offset)
  FFF3B395  FB4222D90000      mov.l   #byte_D922, r4  ; XREF OUT: 0x0000D922:byte_D922
  FFF3B39B  5845              movu.b  [r4], r5
  FFF3B39D  6105              cmp     #0, r5
  FFF3B39F  1F                bne.s   loc_FFF3B3A6  ; XREF OUT: 0xFFF3B3A6:loc_FFF3B3A6
  FFF3B3A0  6611              mov.l   #1, r1
  FFF3B3A2  05F89B01          bsr.a   sub_FFF54F9A  ; XREF OUT: 0xFFF54F9A:sub_FFF54F9A
loc_FFF3B3A6:
  ; XREF IN: 0xFFF3B39F(Code_Near_Jump)
  FFF3B3A6  38E9FE            bra.w   loc_FFF3B28F  ; XREF OUT: 0xFFF3B28F:loc_FFF3B28F
