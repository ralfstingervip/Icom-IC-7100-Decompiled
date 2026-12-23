; ============================================================================
; Function: sub_FFF3C6BF
; Address:  0xFFF3C6BF - 0xFFF3C6FB (size=60 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF4F9DB (sub_FFF4F9DB) [Code_Near_Call]
; ============================================================================

sub_FFF3C6BF:
  ; XREF IN: 0xFFF86B3C(Data_Offset)
  FFF3C6BF  6E67              pushm   r6-r7
  FFF3C6C1  6040              sub     #4, sp
  FFF3C6C3  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF3C6C9  5A45B105          movu.b  5B1h[r4], r5
  FFF3C6CD  EF17              mov.l   r1, r7
  FFF3C6CF  6606              mov.l   #0, r6
  FFF3C6D1  6105              cmp     #0, r5
  FFF3C6D3  211E              bne.b   loc_FFF3C6F1  ; XREF OUT: 0xFFF3C6F1:loc_FFF3C6F1
  FFF3C6D5  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF3C6DB  F457              btst    #7, [r5].b
  FFF3C6DD  2114              bne.b   loc_FFF3C6F1  ; XREF OUT: 0xFFF3C6F1:loc_FFF3C6F1
  FFF3C6DF  05FC3201          bsr.a   sub_FFF4F9DB  ; XREF OUT: 0xFFF4F9DB:sub_FFF4F9DB
  FFF3C6E3  E301              mov.l   r1, 4+var_4[sp]
  FFF3C6E5  5805              movu.b  4+var_4[sp], r5
  FFF3C6E7  6105              cmp     #0, r5
  FFF3C6E9  210D              bne.b   loc_FFF3C6F6  ; XREF OUT: 0xFFF3C6F6:loc_FFF3C6F6
  FFF3C6EB  F87400            mov.b   #0, [r7]
  FFF3C6EE  6616              mov.l   #1, r6
  FFF3C6F0  0E                bra.s   loc_FFF3C6F6  ; XREF OUT: 0xFFF3C6F6:loc_FFF3C6F6
loc_FFF3C6F1:
  ; XREF IN: 0xFFF3C6D3(Code_Near_Jump), 0xFFF3C6DD(Code_Near_Jump)
  FFF3C6F1  6616              mov.l   #1, r6
  FFF3C6F3  F87402            mov.b   #2, [r7]
loc_FFF3C6F6:
  ; XREF IN: 0xFFF3C6E9(Code_Near_Jump), 0xFFF3C6F0(Code_Near_Jump)
  FFF3C6F6  EF61              mov.l   r6, r1
  FFF3C6F8  3F6703            rtsd    #0Ch, r6-r7
