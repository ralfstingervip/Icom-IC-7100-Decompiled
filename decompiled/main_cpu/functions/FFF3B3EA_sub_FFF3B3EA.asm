; ============================================================================
; Function: sub_FFF3B3EA
; Address:  0xFFF3B3EA - 0xFFF3B40E (size=36 bytes, chunks=1)
; Callees (5):
;   -> 0xFFF36D10 (sub_FFF36D10) [Code_Near_Call]
;   -> 0xFFF2B87B (sub_FFF2B87B) [Code_Near_Call]
;   -> 0xFFF4BC42 (sub_FFF4BC42) [Code_Near_Call]
;   -> 0xFFF2B8AD (sub_FFF2B8AD) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Jump]
; ============================================================================

sub_FFF3B3EA:
  ; XREF IN: 0xFFF86B20(Data_Offset)
  FFF3B3EA  FB4222D90000      mov.l   #byte_D922, r4  ; XREF OUT: 0x0000D922:byte_D922
  FFF3B3F0  5845              movu.b  [r4], r5
  FFF3B3F2  6105              cmp     #0, r5
  FFF3B3F4  2110              bne.b   loc_FFF3B404  ; XREF OUT: 0xFFF3B404:loc_FFF3B404
  FFF3B3F6  051AB9FF          bsr.a   sub_FFF36D10  ; XREF OUT: 0xFFF36D10:sub_FFF36D10
  FFF3B3FA  6601              mov.l   #0, r1
  FFF3B3FC  057F04FF          bsr.a   sub_FFF2B87B  ; XREF OUT: 0xFFF2B87B:sub_FFF2B87B
  FFF3B400  05420801          bsr.a   sub_FFF4BC42  ; XREF OUT: 0xFFF4BC42:sub_FFF4BC42
loc_FFF3B404:
  ; XREF IN: 0xFFF3B3F4(Code_Near_Jump)
  FFF3B404  6601              mov.l   #0, r1
  FFF3B406  05A704FF          bsr.a   sub_FFF2B8AD  ; XREF OUT: 0xFFF2B8AD:sub_FFF2B8AD
  FFF3B40A  04DB3FFD          bra.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
