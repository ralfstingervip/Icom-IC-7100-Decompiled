; ============================================================================
; Function: sub_FFF21231
; Address:  0xFFF21231 - 0xFFF21262 (size=49 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF21231:
  ; XREF IN: 0xFFF7F2CC(Data_Offset)
  FFF21231  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF21237  B645              movu.b  18h[r4], r5
  FFF21239  6105              cmp     #0, r5
  FFF2123B  2110              bne.b   loc_FFF2124B  ; XREF OUT: 0xFFF2124B:loc_FFF2124B
  FFF2123D  FB220EEDF1FF      mov.l   #sub_FFF1ED0E, r2  ; XREF OUT: 0xFFF1ED0E:sub_FFF1ED0E
  FFF21243  FB129710F2FF      mov.l   #sub_FFF21097, r1  ; XREF OUT: 0xFFF21097:sub_FFF21097
  FFF21249  2E0E              bra.b   loc_FFF21257  ; XREF OUT: 0xFFF21257:loc_FFF21257
loc_FFF2124B:
  ; XREF IN: 0xFFF2123B(Code_Near_Jump)
  FFF2124B  FB22C110F2FF      mov.l   #sub_FFF210C1, r2  ; XREF OUT: 0xFFF210C1:sub_FFF210C1
  FFF21251  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
loc_FFF21257:
  ; XREF IN: 0xFFF21249(Code_Near_Jump)
  FFF21257  6604              mov.l   #0, r4
  FFF21259  75437D            mov.l   #7Dh, r3 ; '}'
  FFF2125C  39F4D9            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF2125F  6611              mov.l   #1, r1
  FFF21261  02                rts
