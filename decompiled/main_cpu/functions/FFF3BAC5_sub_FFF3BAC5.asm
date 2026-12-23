; ============================================================================
; Function: sub_FFF3BAC5
; Address:  0xFFF3BAC5 - 0xFFF3BAE0 (size=27 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF2B87B (sub_FFF2B87B) [Code_Near_Call]
;   -> 0xFFF3BAA5 (sub_FFF3BAA5) [Code_Near_Jump]
; ============================================================================

sub_FFF3BAC5:
  ; XREF IN: 0xFFF86910(Data_Offset)
  FFF3BAC5  FB4222D90000      mov.l   #byte_D922, r4  ; XREF OUT: 0x0000D922:byte_D922
  FFF3BACB  5845              movu.b  [r4], r5
  FFF3BACD  6105              cmp     #0, r5
  FFF3BACF  210F              bne.b   loc_FFF3BADE  ; XREF OUT: 0xFFF3BADE:loc_FFF3BADE
  FFF3BAD1  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF3BAD7  5941F7            movu.b  0F7h[r4], r1
  FFF3BADA  05A1FDFE          bsr.a   sub_FFF2B87B  ; XREF OUT: 0xFFF2B87B:sub_FFF2B87B
loc_FFF3BADE:
  ; XREF IN: 0xFFF3BACF(Code_Near_Jump)
  FFF3BADE  2EC7              bra.b   sub_FFF3BAA5  ; XREF OUT: 0xFFF3BAA5:sub_FFF3BAA5
