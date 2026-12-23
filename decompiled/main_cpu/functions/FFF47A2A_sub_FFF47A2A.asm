; ============================================================================
; Function: sub_FFF47A2A
; Address:  0xFFF47A2A - 0xFFF47A5E (size=52 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF46549 (sub_FFF46159) [Code_Near_Call]
; ============================================================================

sub_FFF47A2A:
  ; XREF IN: 0xFFF46549(Code_Near_Call)
  FFF47A2A  7EA6              push.l  r6
  FFF47A2C  FB6235E40000      mov.l   #byte_E435, r6  ; XREF OUT: 0x0000E435:byte_E435
  FFF47A32  5F2F              movu.w  r2, r15
  FFF47A34  5862              movu.b  [r6], r2
  FFF47A36  6603              mov.l   #0, r3
  FFF47A38  2E1F              bra.b   loc_FFF47A57  ; XREF OUT: 0xFFF47A57:loc_FFF47A57
loc_FFF47A3A:
  ; XREF IN: 0xFFF47A59(Code_Near_Jump)
  FFF47A3A  FD3815            movu.b  [r1+], r5
  FFF47A3D  FB42A7E10000      mov.l   #byte_E1A7, r4  ; XREF OUT: 0x0000E1A7:byte_E1A7
  FFF47A43  FE0245            mov.b   r5, [r2, r4]
  FFF47A46  6212              add     #1, r2
  FFF47A48  C362              mov.b   r2, [r6]
  FFF47A4A  5B22              movu.b  r2, r2
  FFF47A4C  755263            cmp     #63h, r2 ; 'c'
  FFF47A4F  2B06              ble.b   loc_FFF47A55  ; XREF OUT: 0xFFF47A55:loc_FFF47A55
  FFF47A51  6602              mov.l   #0, r2
  FFF47A53  C362              mov.b   r2, [r6]
loc_FFF47A55:
  ; XREF IN: 0xFFF47A4F(Code_Near_Jump)
  FFF47A55  6213              add     #1, r3
loc_FFF47A57:
  ; XREF IN: 0xFFF47A38(Code_Near_Jump)
  FFF47A57  47F3              cmp     r15, r3
  FFF47A59  29E1              blt.b   loc_FFF47A3A  ; XREF OUT: 0xFFF47A3A:loc_FFF47A3A
  FFF47A5B  3F6601            rtsd    #4, r6-r6
