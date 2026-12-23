; ============================================================================
; Function: sub_FFF25B4E
; Address:  0xFFF25B4E - 0xFFF25BA3 (size=85 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF26660 (sub_FFF2652E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF36708 (sub_FFF36708) [Code_Near_Call]
; ============================================================================

sub_FFF25B4E:
  ; XREF IN: 0xFFF26660(Code_Near_Call)
  FFF25B4E  7EA6              push.l  r6
  FFF25B50  EF16              mov.l   r1, r6
  FFF25B52  6040              sub     #4, sp
  FFF25B54  FB5200D60000      mov.l   #byte_D600, r5  ; XREF OUT: 0x0000D600:byte_D600
  FFF25B5A  C050              mov.b   [r5], 4+var_4[sp]
  FFF25B5C  FB52E9D50000      mov.l   #byte_D5E9, r5  ; XREF OUT: 0x0000D5E9:byte_D5E9
  FFF25B62  5851              movu.b  [r5], r1
  FFF25B64  05A40B01          bsr.a   sub_FFF36708  ; XREF OUT: 0xFFF36708:sub_FFF36708
  FFF25B68  6240              add     #4, sp
  FFF25B6A  FB22E5B6F9FF      mov.l   #unk_FFF9B6E5, r2  ; XREF OUT: 0xFFF9B6E5:unk_FFF9B6E5
  FFF25B70  5B66              movu.b  r6, r6
  FFF25B72  FEC123            movu.b  [r1, r2], r3
  FFF25B75  FB22F0B10000      mov.l   #byte_B1F0, r2  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF25B7B  6106              cmp     #0, r6
  FFF25B7D  2113              bne.b   loc_FFF25B90  ; XREF OUT: 0xFFF25B90:loc_FFF25B90
  FFF25B7F  592529            movu.b  29h[r2], r5
  FFF25B82  6473              and     #7, r3
  FFF25B84  7625F800          and     #0F8h, r5
  FFF25B88  5735              or      r3, r5
  FFF25B8A  C72529            mov.b   r5, 29h[r2]
  FFF25B8D  3F6601            rtsd    #4, r6-r6
loc_FFF25B90:
  ; XREF IN: 0xFFF25B7D(Code_Near_Jump)
  FFF25B90  59242A            movu.b  2Ah[r2], r4
  FFF25B93  6473              and     #7, r3
  FFF25B95  7624C700          and     #0C7h, r4
  FFF25B99  6C33              shll    #3, r3
  FFF25B9B  5734              or      r3, r4
  FFF25B9D  C7242A            mov.b   r4, 2Ah[r2]
  FFF25BA0  3F6601            rtsd    #4, r6-r6
