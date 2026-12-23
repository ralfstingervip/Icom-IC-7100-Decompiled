; ============================================================================
; Function: sub_FFF07C70
; Address:  0xFFF07C70 - 0xFFF07CB4 (size=68 bytes, chunks=1)
; Callees (8):
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF0589B (sub_FFF0589B) [Code_Near_Call]
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF3EB9F (sub_FFF3EB9F) [Code_Near_Call]
;   -> 0xFFF3A18B (sub_FFF3A18B) [Code_Near_Call]
;   -> 0xFFF3C4FD (sub_FFF3C4FD) [Code_Near_Call]
;   -> 0xFFF3C50C (sub_FFF3C50C) [Code_Near_Call]
; ============================================================================

sub_FFF07C70:
  ; XREF IN: 0xFFF7D5A4(Data_Offset)
  FFF07C70  7EA6              push.l  r6
  FFF07C72  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF07C78  5A45B105          movu.b  5B1h[r4], r5
  FFF07C7C  6626              mov.l   #2, r6
  FFF07C7E  6105              cmp     #0, r5
  FFF07C80  212F              bne.b   loc_FFF07CAF  ; XREF OUT: 0xFFF07CAF:loc_FFF07CAF
  FFF07C82  0528B903          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF07C86  6101              cmp     #0, r1
  FFF07C88  2127              bne.b   loc_FFF07CAF  ; XREF OUT: 0xFFF07CAF:loc_FFF07CAF
  FFF07C8A  0511DCFF          bsr.a   sub_FFF0589B  ; XREF OUT: 0xFFF0589B:sub_FFF0589B
  FFF07C8E  6101              cmp     #0, r1
  FFF07C90  11                beq.s   loc_FFF07C99  ; XREF OUT: 0xFFF07C99:loc_FFF07C99
  FFF07C91  05A36C03          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF07C95  057D6D03          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
loc_FFF07C99:
  ; XREF IN: 0xFFF07C90(Code_Near_Jump)
  FFF07C99  05066F03          bsr.a   sub_FFF3EB9F  ; XREF OUT: 0xFFF3EB9F:sub_FFF3EB9F
  FFF07C9D  6101              cmp     #0, r1
  FFF07C9F  2110              bne.b   loc_FFF07CAF  ; XREF OUT: 0xFFF07CAF:loc_FFF07CAF
  FFF07CA1  05EA2403          bsr.a   sub_FFF3A18B  ; XREF OUT: 0xFFF3A18B:sub_FFF3A18B
  FFF07CA5  05584803          bsr.a   sub_FFF3C4FD  ; XREF OUT: 0xFFF3C4FD:sub_FFF3C4FD
  FFF07CA9  05634803          bsr.a   sub_FFF3C50C  ; XREF OUT: 0xFFF3C50C:sub_FFF3C50C
  FFF07CAD  6606              mov.l   #0, r6
loc_FFF07CAF:
  ; XREF IN: 0xFFF07C80(Code_Near_Jump), 0xFFF07C88(Code_Near_Jump), 0xFFF07C9F(Code_Near_Jump)
  FFF07CAF  EF61              mov.l   r6, r1
  FFF07CB1  3F6601            rtsd    #4, r6-r6
