; ============================================================================
; Function: sub_FFF23499
; Address:  0xFFF23499 - 0xFFF234F5 (size=92 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF17B95 (sub_FFF17B95) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF23499:
  ; XREF IN: 0xFFF7F4FC(Data_Offset)
  FFF23499  FB42FBAA0000      mov.l   #byte_AAFB, r4  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF2349F  5844              movu.b  [r4], r4
  FFF234A1  FB525BA80000      mov.l   #byte_A85B, r5  ; XREF OUT: 0x0000A85B:byte_A85B
  FFF234A7  6214              add     #1, r4
  FFF234A9  C354              mov.b   r4, [r5]
  FFF234AB  6611              mov.l   #1, r1
  FFF234AD  05E846FF          bsr.a   sub_FFF17B95  ; XREF OUT: 0xFFF17B95:sub_FFF17B95
  FFF234B1  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF234B7  5845              movu.b  [r4], r5
  FFF234B9  6111              cmp     #1, r1
  FFF234BB  211D              bne.b   loc_FFF234D8  ; XREF OUT: 0xFFF234D8:loc_FFF234D8
  FFF234BD  FB12F534F2FF      mov.l   #sub_FFF234F5, r1  ; XREF OUT: 0xFFF234F5:sub_FFF234F5
  FFF234C3  FB22FA34F2FF      mov.l   #loc_FFF234FA, r2  ; XREF OUT: 0xFFF234FA:loc_FFF234FA
  FFF234C9  6604              mov.l   #0, r4
  FFF234CB  75437D            mov.l   #7Dh, r3 ; '}'
  FFF234CE  755530            cmp     #30h, r5 ; '0'
  FFF234D1  211E              bne.b   loc_FFF234EF  ; XREF OUT: 0xFFF234EF:loc_FFF234EF
  FFF234D3  7543C8            mov.l   #-38h, r3
  FFF234D6  2E19              bra.b   loc_FFF234EF  ; XREF OUT: 0xFFF234EF:loc_FFF234EF
loc_FFF234D8:
  ; XREF IN: 0xFFF234BB(Code_Near_Jump)
  FFF234D8  755530            cmp     #30h, r5 ; '0'
  FFF234DB  2111              bne.b   loc_FFF234EC  ; XREF OUT: 0xFFF234EC:loc_FFF234EC
  FFF234DD  6602              mov.l   #0, r2
  FFF234DF  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF234E5  6614              mov.l   #1, r4
  FFF234E7  EF23              mov.l   r2, r3
  FFF234E9  3967B7            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
loc_FFF234EC:
  ; XREF IN: 0xFFF234DB(Code_Near_Jump)
  FFF234EC  6621              mov.l   #2, r1
  FFF234EE  02                rts
loc_FFF234EF:
  ; XREF IN: 0xFFF234D1(Code_Near_Jump), 0xFFF234D6(Code_Near_Jump)
  FFF234EF  3961B7            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF234F2  6611              mov.l   #1, r1
  FFF234F4  02                rts
