; ============================================================================
; Function: sub_FFF3FDAC
; Address:  0xFFF3FDAC - 0xFFF3FE06 (size=90 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1B7B8 (sub_FFF1B771) [Code_Near_Call]
;   <- 0xFFF1D2B7 (sub_FFF1CF3E) [Code_Near_Call]
; ============================================================================

sub_FFF3FDAC:
  ; XREF IN: 0xFFF1B7B8(Code_Near_Call), 0xFFF1D2B7(Code_Near_Call)
  FFF3FDAC  6605              mov.l   #0, r5
  FFF3FDAE  FB4278DA0000      mov.l   #byte_DA78, r4  ; XREF OUT: 0x0000DA78:byte_DA78
  FFF3FDB4  C345              mov.b   r5, [r4]
  FFF3FDB6  FB4279DA0000      mov.l   #byte_DA79, r4  ; XREF OUT: 0x0000DA79:byte_DA79
  FFF3FDBC  C345              mov.b   r5, [r4]
  FFF3FDBE  7FB8              clrpsw  i
loc_FFF3FDC0:
  ; XREF IN: 0xFFF3FDC5(Code_Near_Jump)
  FFF3FDC0  FD6A05            mvfc    psw, r5
  FFF3FDC3  7D05              btst    #10h, r5
  FFF3FDC5  21FB              bne.b   loc_FFF3FDC0  ; XREF OUT: 0xFFF3FDC0:loc_FFF3FDC0
  FFF3FDC7  FB5E208108        mov.l   #byte_88120, r5  ; XREF OUT: 0x00088120:byte_88120
  FFF3FDCC  6604              mov.l   #0, r4
  FFF3FDCE  FB2E008108        mov.l   #byte_88100, r2  ; XREF OUT: 0x00088100:byte_88100
  FFF3FDD3  FB3E007008        mov.l   #ICU_IR_BASE, r3  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF3FDD8  F8540A            mov.b   #0Ah, [r5]
  FFF3FDDB  805C              mov.b   r4, 1[r5]
  FFF3FDDD  80D4              mov.b   r4, 2[r5]
  FFF3FDDF  3C5441            mov.b   #41h, 4[r5] ; 'A'
  FFF3FDE2  90DC              mov.w   r4, 6[r5]
  FFF3FDE4  F959040006        mov.w   #600h, 8[r5]
  FFF3FDE9  F12901            bclr    #1, 1[r2].b
  FFF3FDEC  F1386F            bclr    #0, 6Fh[r3].b
  FFF3FDEF  5A354E03          movu.b  34Eh[r3], r5
  FFF3FDF3  7625F800          and     #0F8h, r5
  FFF3FDF7  6535              or      #3, r5
  FFF3FDF9  CB354E03          mov.b   r5, 34Eh[r3]
  FFF3FDFD  F2370D02          bset    #7, 20Dh[r3].b
  FFF3FE01  F021              bset    #1, [r2].b
  FFF3FE03  7FA8              setpsw  i
  FFF3FE05  02                rts
