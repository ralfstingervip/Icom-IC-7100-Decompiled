; ============================================================================
; Function: sub_FFF3B24C
; Address:  0xFFF3B24C - 0xFFF3B265 (size=25 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF6B22F (sub_FFF6B22F) [Code_Near_Call]
;   -> 0xFFF2B8AD (sub_FFF2B8AD) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Jump]
; ============================================================================

sub_FFF3B24C:
  ; XREF IN: 0xFFF869B8(Data_Offset)
  FFF3B24C  FB4222D90000      mov.l   #byte_D922, r4  ; XREF OUT: 0x0000D922:byte_D922
  FFF3B252  5845              movu.b  [r4], r5
  FFF3B254  6105              cmp     #0, r5
  FFF3B256  1D                bne.s   loc_FFF3B25B  ; XREF OUT: 0xFFF3B25B:loc_FFF3B25B
  FFF3B257  05D8FF02          bsr.a   sub_FFF6B22F  ; XREF OUT: 0xFFF6B22F:sub_FFF6B22F
loc_FFF3B25B:
  ; XREF IN: 0xFFF3B256(Code_Near_Jump)
  FFF3B25B  6601              mov.l   #0, r1
  FFF3B25D  055006FF          bsr.a   sub_FFF2B8AD  ; XREF OUT: 0xFFF2B8AD:sub_FFF2B8AD
  FFF3B261  048441FD          bra.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
