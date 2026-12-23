; ============================================================================
; Function: sub_FFF23230
; Address:  0xFFF23230 - 0xFFF23260 (size=48 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF23230:
  ; XREF IN: 0xFFF7F46C(Data_Offset)
  FFF23230  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF23236  F5574A            btst    #7, 4Ah[r5].b
  FFF23239  2115              bne.b   loc_FFF2324E  ; XREF OUT: 0xFFF2324E:loc_FFF2324E
  FFF2323B  FB226032F2FF      mov.l   #sub_FFF23260, r2  ; XREF OUT: 0xFFF23260:sub_FFF23260
  FFF23241  6604              mov.l   #0, r4
  FFF23243  754325            mov.l   #25h, r3 ; '%'
  FFF23246  EF21              mov.l   r2, r1
  FFF23248  3908BA            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF2324B  6611              mov.l   #1, r1
  FFF2324D  02                rts
loc_FFF2324E:
  ; XREF IN: 0xFFF23239(Code_Near_Jump)
  FFF2324E  6602              mov.l   #0, r2
  FFF23250  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF23256  6614              mov.l   #1, r4
  FFF23258  EF23              mov.l   r2, r3
  FFF2325A  39F6B9            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF2325D  6621              mov.l   #2, r1
  FFF2325F  02                rts
