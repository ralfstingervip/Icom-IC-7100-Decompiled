; ============================================================================
; Function: sub_FFF1653F
; Address:  0xFFF1653F - 0xFFF16573 (size=52 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF146B0 (sub_FFF146B0) [Code_Near_Call]
;   -> 0xFFF14717 (sub_FFF14717) [Code_Near_Call]
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Call]
; ============================================================================

sub_FFF1653F:
  ; XREF IN: 0xFFF23F1A(Data_Offset)
  FFF1653F  FB4250050000      mov.l   #byte_550, r4  ; XREF OUT: 0x00000550:byte_550
  FFF16545  594597            movu.b  97h[r4], r5
  FFF16548  F9449804          mov.b   #4, 98h[r4]
  FFF1654C  6145              cmp     #4, r5
  FFF1654E  1E                bne.s   loc_FFF16554  ; XREF OUT: 0xFFF16554:loc_FFF16554
  FFF1654F  F9449962          mov.b   #62h, 99h[r4] ; 'b'
  FFF16553  0D                bra.s   loc_FFF16558  ; XREF OUT: 0xFFF16558:loc_FFF16558
loc_FFF16554:
  ; XREF IN: 0xFFF1654E(Code_Near_Jump)
  FFF16554  F9449961          mov.b   #61h, 99h[r4] ; 'a'
loc_FFF16558:
  ; XREF IN: 0xFFF16553(Code_Near_Jump)
  FFF16558  6605              mov.l   #0, r5
  FFF1655A  D7454D            mov.w   r5, 9Ah[r4]
  FFF1655D  C745A0            mov.b   r5, 0A0h[r4]
  FFF16560  C745A9            mov.b   r5, 0A9h[r4]
  FFF16563  C7459C            mov.b   r5, 9Ch[r4]
  FFF16566  394AE1            bsr.w   sub_FFF146B0  ; XREF OUT: 0xFFF146B0:sub_FFF146B0
  FFF16569  39AEE1            bsr.w   sub_FFF14717  ; XREF OUT: 0xFFF14717:sub_FFF14717
  FFF1656C  059C7803          bsr.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
  FFF16570  6601              mov.l   #0, r1
  FFF16572  02                rts
