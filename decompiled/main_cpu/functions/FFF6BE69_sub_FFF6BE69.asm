; ============================================================================
; Function: sub_FFF6BE69
; Address:  0xFFF6BE69 - 0xFFF6BE93 (size=42 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF39187 (sub_FFF39180) [Code_Near_Call]
; ============================================================================

sub_FFF6BE69:
  ; XREF IN: 0xFFF39187(Code_Near_Call)
  FFF6BE69  FB42581C0100      mov.l   #byte_11C58, r4  ; XREF OUT: 0x00011C58:byte_11C58
  FFF6BE6F  5845              movu.b  [r4], r5
  FFF6BE71  6601              mov.l   #0, r1
  FFF6BE73  6105              cmp     #0, r5
  FFF6BE75  211D              bne.b   loc_FFF6BE92  ; XREF OUT: 0xFFF6BE92:loc_FFF6BE92
  FFF6BE77  F84423            mov.b   #23h, [r4] ; '#'
  FFF6BE7A  FB1218210000      mov.l   #byte_2118, r1  ; XREF OUT: 0x00002118:byte_2118
  FFF6BE80  754390            mov.l   #-70h, r3
  FFF6BE83  6602              mov.l   #0, r2
  FFF6BE85  7F88              sstr.b
  FFF6BE87  FB42B61C0100      mov.l   #byte_11CB6, r4  ; XREF OUT: 0x00011CB6:byte_11CB6
  FFF6BE8D  F84400            mov.b   #0, [r4]
  FFF6BE90  6611              mov.l   #1, r1
loc_FFF6BE92:
  ; XREF IN: 0xFFF6BE75(Code_Near_Jump)
  FFF6BE92  02                rts
