; ============================================================================
; Function: sub_FFF23770
; Address:  0xFFF23770 - 0xFFF23791 (size=33 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF238D4 (sub_FFF238D4) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF23770:
  ; XREF IN: 0xFFF7F59C(Data_Offset)
  FFF23770  FB52A9D50000      mov.l   #byte_D5A9, r5  ; XREF OUT: 0x0000D5A9:byte_D5A9
  FFF23776  F456              btst    #6, [r5].b
  FFF23778  1D                bne.s   loc_FFF2377D  ; XREF OUT: 0xFFF2377D:loc_FFF2377D
  FFF23779  395B01            bsr.w   sub_FFF238D4  ; XREF OUT: 0xFFF238D4:sub_FFF238D4
  FFF2377C  0B                bra.s   loc_FFF2377F  ; XREF OUT: 0xFFF2377F:loc_FFF2377F
loc_FFF2377D:
  ; XREF IN: 0xFFF23778(Code_Near_Jump)
  FFF2377D  F053              bset    #3, [r5].b
loc_FFF2377F:
  ; XREF IN: 0xFFF2377C(Code_Near_Jump)
  FFF2377F  6602              mov.l   #0, r2
  FFF23781  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF23787  6614              mov.l   #1, r4
  FFF23789  EF23              mov.l   r2, r3
  FFF2378B  39C5B4            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF2378E  6611              mov.l   #1, r1
  FFF23790  02                rts
