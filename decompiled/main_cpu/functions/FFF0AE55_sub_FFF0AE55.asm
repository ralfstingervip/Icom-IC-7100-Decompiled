; ============================================================================
; Function: sub_FFF0AE55
; Address:  0xFFF0AE55 - 0xFFF0AE9E (size=73 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF4382A (sub_FFF4382A) [Code_Near_Call]
;   -> 0xFFF357DF (sub_FFF357DF) [Code_Near_Call]
;   -> 0xFFF0ABDF (sub_FFF0ABDF) [Code_Near_Jump]
; ============================================================================

sub_FFF0AE55:
  ; XREF IN: 0xFFF7D8F8(Data_Offset)
  FFF0AE55  6602              mov.l   #0, r2
  FFF0AE57  2E34              bra.b   loc_FFF0AE8B  ; XREF OUT: 0xFFF0AE8B:loc_FFF0AE8B
loc_FFF0AE59:
  ; XREF IN: 0xFFF7D908(Data_Offset)
  FFF0AE59  7EA6              push.l  r6
  FFF0AE5B  EF16              mov.l   r1, r6
  FFF0AE5D  6611              mov.l   #1, r1
  FFF0AE5F  05CB8903          bsr.a   sub_FFF4382A  ; XREF OUT: 0xFFF4382A:sub_FFF4382A
  FFF0AE63  6101              cmp     #0, r1
  FFF0AE65  15                beq.s   loc_FFF0AE6A  ; XREF OUT: 0xFFF0AE6A:loc_FFF0AE6A
  FFF0AE66  F86400            mov.b   #0, [r6]
  FFF0AE69  09                bra.s   loc_FFF0AE72  ; XREF OUT: 0xFFF0AE72:loc_FFF0AE72
loc_FFF0AE6A:
  ; XREF IN: 0xFFF0AE65(Code_Near_Jump)
  FFF0AE6A  FB42B1D50000      mov.l   #byte_D5B1, r4  ; XREF OUT: 0x0000D5B1:byte_D5B1
  FFF0AE70  C046              mov.b   [r4], [r6]
loc_FFF0AE72:
  ; XREF IN: 0xFFF0AE69(Code_Near_Jump)
  FFF0AE72  716101            add     #1, r6, r1
  FFF0AE75  3F6601            rtsd    #4, r6-r6
loc_FFF0AE78:
  ; XREF IN: 0xFFF7D918(Data_Offset)
  FFF0AE78  6612              mov.l   #1, r2
  FFF0AE7A  2E11              bra.b   loc_FFF0AE8B  ; XREF OUT: 0xFFF0AE8B:loc_FFF0AE8B
loc_FFF0AE7C:
  ; XREF IN: 0xFFF7D928(Data_Offset)
  FFF0AE7C  6622              mov.l   #2, r2
  FFF0AE7E  2E0D              bra.b   loc_FFF0AE8B  ; XREF OUT: 0xFFF0AE8B:loc_FFF0AE8B
loc_FFF0AE80:
  ; XREF IN: 0xFFF7D938(Data_Offset)
  FFF0AE80  6632              mov.l   #3, r2
  FFF0AE82  09                bra.s   loc_FFF0AE8B  ; XREF OUT: 0xFFF0AE8B:loc_FFF0AE8B
loc_FFF0AE83:
  ; XREF IN: 0xFFF7D948(Data_Offset)
  FFF0AE83  6642              mov.l   #4, r2
  FFF0AE85  0E                bra.s   loc_FFF0AE8B  ; XREF OUT: 0xFFF0AE8B:loc_FFF0AE8B
loc_FFF0AE86:
  ; XREF IN: 0xFFF7D958(Data_Offset)
  FFF0AE86  6652              mov.l   #5, r2
  FFF0AE88  0B                bra.s   loc_FFF0AE8B  ; XREF OUT: 0xFFF0AE8B:loc_FFF0AE8B
loc_FFF0AE89:
  ; XREF IN: 0xFFF7D968(Data_Offset)
  FFF0AE89  6662              mov.l   #6, r2
loc_FFF0AE8B:
  ; XREF IN: 0xFFF0AE57(Code_Near_Jump), 0xFFF0AE7A(Code_Near_Jump), 0xFFF0AE7E(Code_Near_Jump), 0xFFF0AE82(Code_Near_Jump), 0xFFF0AE85(Code_Near_Jump), 0xFFF0AE88(Code_Near_Jump)
  FFF0AE8B  7EA6              push.l  r6
  FFF0AE8D  EF16              mov.l   r1, r6
  FFF0AE8F  5B21              movu.b  r2, r1
  FFF0AE91  054EA902          bsr.a   sub_FFF357DF  ; XREF OUT: 0xFFF357DF:sub_FFF357DF
  FFF0AE95  EF12              mov.l   r1, r2
  FFF0AE97  EF61              mov.l   r6, r1
  FFF0AE99  7EB6              pop     r6
  FFF0AE9B  3844FD            bra.w   sub_FFF0ABDF  ; XREF OUT: 0xFFF0ABDF:sub_FFF0ABDF
