; ============================================================================
; Function: sub_FFF07EF7
; Address:  0xFFF07EF7 - 0xFFF07F4C (size=85 bytes, chunks=1)
; Callees (11):
;   -> 0xFFF0801F (sub_FFF0801F) [Code_Near_Call]
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF22226 (sub_FFF22226) [Code_Near_Call]
;   -> 0xFFF2A711 (sub_FFF2A711) [Code_Near_Call]
;   -> 0xFFF3C4DD (sub_FFF3C4DD) [Code_Near_Call]
;   -> 0xFFF3C4FD (sub_FFF3C4FD) [Code_Near_Call]
;   -> 0xFFF3C50C (sub_FFF3C50C) [Code_Near_Call]
;   -> 0xFFF3C51B (sub_FFF3C51B) [Code_Near_Call]
;   -> 0xFFF3C566 (sub_FFF3C566) [Code_Near_Call]
;   -> 0xFFF3C582 (sub_FFF3C582) [Code_Near_Call]
;   -> 0xFFF3C5A8 (sub_FFF3C5A8) [Code_Near_Call]
; ============================================================================

sub_FFF07EF7:
  ; XREF IN: 0xFFF7D5D4(Data_Offset)
  FFF07EF7  7EA6              push.l  r6
  FFF07EF9  392601            bsr.w   sub_FFF0801F  ; XREF OUT: 0xFFF0801F:sub_FFF0801F
  FFF07EFC  6626              mov.l   #2, r6
  FFF07EFE  6101              cmp     #0, r1
  FFF07F00  15                beq.s   loc_FFF07F05  ; XREF OUT: 0xFFF07F05:loc_FFF07F05
  FFF07F01  6616              mov.l   #1, r6
  FFF07F03  2E44              bra.b   loc_FFF07F47  ; XREF OUT: 0xFFF07F47:loc_FFF07F47
loc_FFF07F05:
  ; XREF IN: 0xFFF07F00(Code_Near_Jump)
  FFF07F05  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF07F0B  5A45B105          movu.b  5B1h[r4], r5
  FFF07F0F  6105              cmp     #0, r5
  FFF07F11  2136              bne.b   loc_FFF07F47  ; XREF OUT: 0xFFF07F47:loc_FFF07F47
  FFF07F13  0597B603          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF07F17  6101              cmp     #0, r1
  FFF07F19  212E              bne.b   loc_FFF07F47  ; XREF OUT: 0xFFF07F47:loc_FFF07F47
  FFF07F1B  050BA301          bsr.a   sub_FFF22226  ; XREF OUT: 0xFFF22226:sub_FFF22226
  FFF07F1F  6602              mov.l   #0, r2
  FFF07F21  05F02702          bsr.a   sub_FFF2A711  ; XREF OUT: 0xFFF2A711:sub_FFF2A711
  FFF07F25  6101              cmp     #0, r1
  FFF07F27  2120              bne.b   loc_FFF07F47  ; XREF OUT: 0xFFF07F47:loc_FFF07F47
  FFF07F29  05B44503          bsr.a   sub_FFF3C4DD  ; XREF OUT: 0xFFF3C4DD:sub_FFF3C4DD
  FFF07F2D  05D04503          bsr.a   sub_FFF3C4FD  ; XREF OUT: 0xFFF3C4FD:sub_FFF3C4FD
  FFF07F31  05DB4503          bsr.a   sub_FFF3C50C  ; XREF OUT: 0xFFF3C50C:sub_FFF3C50C
  FFF07F35  05E64503          bsr.a   sub_FFF3C51B  ; XREF OUT: 0xFFF3C51B:sub_FFF3C51B
  FFF07F39  052D4603          bsr.a   sub_FFF3C566  ; XREF OUT: 0xFFF3C566:sub_FFF3C566
  FFF07F3D  05454603          bsr.a   sub_FFF3C582  ; XREF OUT: 0xFFF3C582:sub_FFF3C582
  FFF07F41  05674603          bsr.a   sub_FFF3C5A8  ; XREF OUT: 0xFFF3C5A8:sub_FFF3C5A8
  FFF07F45  6606              mov.l   #0, r6
loc_FFF07F47:
  ; XREF IN: 0xFFF07F03(Code_Near_Jump), 0xFFF07F11(Code_Near_Jump), 0xFFF07F19(Code_Near_Jump), 0xFFF07F27(Code_Near_Jump)
  FFF07F47  EF61              mov.l   r6, r1
  FFF07F49  3F6601            rtsd    #4, r6-r6
