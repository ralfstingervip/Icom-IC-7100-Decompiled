; ============================================================================
; Function: sub_FFF23B13
; Address:  0xFFF23B13 - 0xFFF23B50 (size=61 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF39EE5 (sub_FFF39EE5) [Code_Near_Call]
;   -> 0xFFF436F6 (sub_FFF436F6) [Code_Near_Call]
; ============================================================================

sub_FFF23B13:
  ; XREF IN: 0xFFF7F934(Data_Offset)
  FFF23B13  6611              mov.l   #1, r1
  FFF23B15  0B                bra.s   loc_FFF23B18  ; XREF OUT: 0xFFF23B18:loc_FFF23B18
loc_FFF23B16:
  ; XREF IN: 0xFFF7F93C(Data_Offset)
  FFF23B16  6601              mov.l   #0, r1
loc_FFF23B18:
  ; XREF IN: 0xFFF23B15(Code_Near_Jump)
  FFF23B18  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF23B1E  F55732            btst    #7, 32h[r5].b
  FFF23B21  2026              beq.b   loc_FFF23B47  ; XREF OUT: 0xFFF23B47:loc_FFF23B47
  FFF23B23  FB32B3C20000      mov.l   #byte_C2B3, r3  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF23B29  5A343E01          movu.b  13Eh[r3], r4
  FFF23B2D  6104              cmp     #0, r4
  FFF23B2F  2013              beq.b   loc_FFF23B42  ; XREF OUT: 0xFFF23B42:loc_FFF23B42
  FFF23B31  FB42C0D50000      mov.l   #byte_D5C0, r4  ; XREF OUT: 0x0000D5C0:byte_D5C0
  FFF23B37  F84401            mov.b   #1, [r4]
  FFF23B3A  7C01              btst    #0, r1
  FFF23B3C  FCF15231          bmgeu   #4, 31h[r5].b
  FFF23B40  2E0D              bra.b   loc_FFF23B4D  ; XREF OUT: 0xFFF23B4D:loc_FFF23B4D
loc_FFF23B42:
  ; XREF IN: 0xFFF23B2F(Code_Near_Jump)
  FFF23B42  05A36301          bsr.a   sub_FFF39EE5  ; XREF OUT: 0xFFF39EE5:sub_FFF39EE5
  FFF23B46  0F                bra.s   loc_FFF23B4D  ; XREF OUT: 0xFFF23B4D:loc_FFF23B4D
loc_FFF23B47:
  ; XREF IN: 0xFFF23B21(Code_Near_Jump)
  FFF23B47  5B11              movu.b  r1, r1
  FFF23B49  05ADFB01          bsr.a   sub_FFF436F6  ; XREF OUT: 0xFFF436F6:sub_FFF436F6
loc_FFF23B4D:
  ; XREF IN: 0xFFF23B40(Code_Near_Jump), 0xFFF23B46(Code_Near_Jump)
  FFF23B4D  6601              mov.l   #0, r1
  FFF23B4F  02                rts
