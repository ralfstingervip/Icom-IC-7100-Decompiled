; ============================================================================
; Function: sub_FFF226B7
; Address:  0xFFF226B7 - 0xFFF226E4 (size=45 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF22661 (sub_FFF22661) [Code_Near_Call]
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
;   -> 0xFFF226EA (sub_FFF226EA) [Code_Near_Call]
; ============================================================================

sub_FFF226B7:
  ; XREF IN: 0xFFF7F394(Data_Offset)
  FFF226B7  39AAFF            bsr.w   sub_FFF22661  ; XREF OUT: 0xFFF22661:sub_FFF22661
  FFF226BA  6641              mov.l   #4, r1
  FFF226BC  051435FE          bsr.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
  FFF226C0  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF226C6  5845              movu.b  [r4], r5
  FFF226C8  755530            cmp     #30h, r5 ; '0'
  FFF226CB  2113              bne.b   loc_FFF226DE  ; XREF OUT: 0xFFF226DE:loc_FFF226DE
  FFF226CD  FB22E426F2FF      mov.l   #sub_FFF226E4, r2  ; XREF OUT: 0xFFF226E4:sub_FFF226E4
  FFF226D3  6624              mov.l   #2, r4
  FFF226D5  754325            mov.l   #25h, r3 ; '%'
  FFF226D8  EF21              mov.l   r2, r1
  FFF226DA  3976C5            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF226DD  0C                bra.s   loc_FFF226E1  ; XREF OUT: 0xFFF226E1:loc_FFF226E1
loc_FFF226DE:
  ; XREF IN: 0xFFF226CB(Code_Near_Jump)
  FFF226DE  390C00            bsr.w   sub_FFF226EA  ; XREF OUT: 0xFFF226EA:sub_FFF226EA
loc_FFF226E1:
  ; XREF IN: 0xFFF226DD(Code_Near_Jump)
  FFF226E1  6601              mov.l   #0, r1
  FFF226E3  02                rts
