; ============================================================================
; Function: sub_FFF1FC64
; Address:  0xFFF1FC64 - 0xFFF1FC8A (size=38 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF28801 (sub_FFF28801) [Code_Near_Call]
;   -> 0xFFF6BD78 (sub_FFF6BD78) [Code_Near_Call]
; ============================================================================

sub_FFF1FC64:
  ; XREF IN: 0xFFF7F794(Data_Offset)
  FFF1FC64  FB52D81A0100      mov.l   #byte_11AD8, r5  ; XREF OUT: 0x00011AD8:byte_11AD8
  FFF1FC6A  F457              btst    #7, [r5].b
  FFF1FC6C  2012              beq.b   loc_FFF1FC7E  ; XREF OUT: 0xFFF1FC7E:loc_FFF1FC7E
  FFF1FC6E  F456              btst    #6, [r5].b
  FFF1FC70  210E              bne.b   loc_FFF1FC7E  ; XREF OUT: 0xFFF1FC7E:loc_FFF1FC7E
  FFF1FC72  6602              mov.l   #0, r2
  FFF1FC74  EF21              mov.l   r2, r1
  FFF1FC76  058B8B00          bsr.a   sub_FFF28801  ; XREF OUT: 0xFFF28801:sub_FFF28801
  FFF1FC7A  05FEC004          bsr.a   sub_FFF6BD78  ; XREF OUT: 0xFFF6BD78:sub_FFF6BD78
loc_FFF1FC7E:
  ; XREF IN: 0xFFF1FC6C(Code_Near_Jump), 0xFFF1FC70(Code_Near_Jump)
  FFF1FC7E  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF1FC84  F456              btst    #6, [r5].b
  FFF1FC86  FCDB10            sceq.l  r1
  FFF1FC89  02                rts
