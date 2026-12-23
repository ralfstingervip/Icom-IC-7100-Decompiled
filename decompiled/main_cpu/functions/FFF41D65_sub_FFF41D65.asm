; ============================================================================
; Function: sub_FFF41D65
; Address:  0xFFF41D65 - 0xFFF41D93 (size=46 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF125FB (sub_FFF125FB) [Code_Near_Call]
; ============================================================================

sub_FFF41D65:
  ; XREF IN: 0xFFF875D8(Data_Offset)
  FFF41D65  7EA6              push.l  r6
  FFF41D67  EF16              mov.l   r1, r6
  FFF41D69  059208FD          bsr.a   sub_FFF125FB  ; XREF OUT: 0xFFF125FB:sub_FFF125FB
  FFF41D6D  6101              cmp     #0, r1
  FFF41D6F  201D              beq.b   loc_FFF41D8C  ; XREF OUT: 0xFFF41D8C:loc_FFF41D8C
  FFF41D71  FB522C040000      mov.l   #byte_42C, r5  ; XREF OUT: 0x0000042C:byte_42C
  FFF41D77  F55702            btst    #7, 2[r5].b
  FFF41D7A  200F              beq.b   loc_FFF41D89  ; XREF OUT: 0xFFF41D89:loc_FFF41D89
  FFF41D7C  FB42FCD90000      mov.l   #byte_D9FC, r4  ; XREF OUT: 0x0000D9FC:byte_D9FC
  FFF41D82  5845              movu.b  [r4], r5
  FFF41D84  755528            cmp     #28h, r5 ; '('
  FFF41D87  2907              blt.b   loc_FFF41D8E  ; XREF OUT: 0xFFF41D8E:loc_FFF41D8E
loc_FFF41D89:
  ; XREF IN: 0xFFF41D7A(Code_Near_Jump)
  FFF41D89  6656              mov.l   #5, r6
  FFF41D8B  0B                bra.s   loc_FFF41D8E  ; XREF OUT: 0xFFF41D8E:loc_FFF41D8E
loc_FFF41D8C:
  ; XREF IN: 0xFFF41D6F(Code_Near_Jump)
  FFF41D8C  6666              mov.l   #6, r6
loc_FFF41D8E:
  ; XREF IN: 0xFFF41D87(Code_Near_Jump), 0xFFF41D8B(Code_Near_Jump)
  FFF41D8E  5B61              movu.b  r6, r1
  FFF41D90  3F6601            rtsd    #4, r6-r6
