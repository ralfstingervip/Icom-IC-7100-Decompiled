; ============================================================================
; Function: sub_FFF07C12
; Address:  0xFFF07C12 - 0xFFF07C70 (size=94 bytes, chunks=1)
; Callees (7):
;   -> 0xFFF0589B (sub_FFF0589B) [Code_Near_Call]
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF3A18B (sub_FFF3A18B) [Code_Near_Call]
;   -> 0xFFF423A3 (sub_FFF423A3) [Code_Near_Call]
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF3EBF0 (sub_FFF3EBF0) [Code_Near_Call]
; ============================================================================

sub_FFF07C12:
  ; XREF IN: 0xFFF7D594(Data_Offset)
  FFF07C12  7EA6              push.l  r6
  FFF07C14  0587DCFF          bsr.a   sub_FFF0589B  ; XREF OUT: 0xFFF0589B:sub_FFF0589B
  FFF07C18  6626              mov.l   #2, r6
  FFF07C1A  6101              cmp     #0, r1
  FFF07C1C  200C              beq.b   loc_FFF07C28  ; XREF OUT: 0xFFF07C28:loc_FFF07C28
  FFF07C1E  05166D03          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF07C22  05F06D03          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF07C26  2E43              bra.b   loc_FFF07C69  ; XREF OUT: 0xFFF07C69:loc_FFF07C69
loc_FFF07C28:
  ; XREF IN: 0xFFF07C1C(Code_Near_Jump)
  FFF07C28  05632503          bsr.a   sub_FFF3A18B  ; XREF OUT: 0xFFF3A18B:sub_FFF3A18B
  FFF07C2C  6101              cmp     #0, r1
  FFF07C2E  213B              bne.b   loc_FFF07C69  ; XREF OUT: 0xFFF07C69:loc_FFF07C69
  FFF07C30  0573A703          bsr.a   sub_FFF423A3  ; XREF OUT: 0xFFF423A3:sub_FFF423A3
  FFF07C34  6101              cmp     #0, r1
  FFF07C36  2133              bne.b   loc_FFF07C69  ; XREF OUT: 0xFFF07C69:loc_FFF07C69
  FFF07C38  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF07C3E  5A45B105          movu.b  5B1h[r4], r5
  FFF07C42  6105              cmp     #0, r5
  FFF07C44  2127              bne.b   loc_FFF07C6B  ; XREF OUT: 0xFFF07C6B:loc_FFF07C6B
  FFF07C46  0564B903          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF07C4A  6101              cmp     #0, r1
  FFF07C4C  211F              bne.b   loc_FFF07C6B  ; XREF OUT: 0xFFF07C6B:loc_FFF07C6B
  FFF07C4E  05E66C03          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF07C52  FB42AED50000      mov.l   #byte_D5AE, r4  ; XREF OUT: 0x0000D5AE:byte_D5AE
  FFF07C58  5845              movu.b  [r4], r5
  FFF07C5A  6105              cmp     #0, r5
  FFF07C5C  FCD040            sceq.b  [r4]
  FFF07C5F  05916F03          bsr.a   sub_FFF3EBF0  ; XREF OUT: 0xFFF3EBF0:sub_FFF3EBF0
  FFF07C63  6101              cmp     #0, r1
  FFF07C65  1E                bne.s   loc_FFF07C6B  ; XREF OUT: 0xFFF07C6B:loc_FFF07C6B
  FFF07C66  6606              mov.l   #0, r6
  FFF07C68  0B                bra.s   loc_FFF07C6B  ; XREF OUT: 0xFFF07C6B:loc_FFF07C6B
loc_FFF07C69:
  ; XREF IN: 0xFFF07C26(Code_Near_Jump), 0xFFF07C2E(Code_Near_Jump), 0xFFF07C36(Code_Near_Jump)
  FFF07C69  6616              mov.l   #1, r6
loc_FFF07C6B:
  ; XREF IN: 0xFFF07C44(Code_Near_Jump), 0xFFF07C4C(Code_Near_Jump), 0xFFF07C65(Code_Near_Jump), 0xFFF07C68(Code_Near_Jump)
  FFF07C6B  EF61              mov.l   r6, r1
  FFF07C6D  3F6601            rtsd    #4, r6-r6
