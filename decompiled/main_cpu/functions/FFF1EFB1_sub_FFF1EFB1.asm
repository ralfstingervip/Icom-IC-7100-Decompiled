; ============================================================================
; Function: sub_FFF1EFB1
; Address:  0xFFF1EFB1 - 0xFFF1EFD2 (size=33 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF0E697 (sub_FFF0E697) [Code_Near_Call]
;   -> 0xFFF1D6DD (sub_FFF1D6DD) [Code_Near_Call]
;   -> 0xFFF42629 (sub_FFF42629) [Code_Near_Call]
; ============================================================================

sub_FFF1EFB1:
  ; XREF IN: 0xFFF1EF77(Data_Offset)
  FFF1EFB1  05E6F6FE          bsr.a   sub_FFF0E697  ; XREF OUT: 0xFFF0E697:sub_FFF0E697
  FFF1EFB5  6101              cmp     #0, r1
  FFF1EFB7  2118              bne.b   loc_FFF1EFCF  ; XREF OUT: 0xFFF1EFCF:loc_FFF1EFCF
  FFF1EFB9  3924E7            bsr.w   sub_FFF1D6DD  ; XREF OUT: 0xFFF1D6DD:sub_FFF1D6DD
  FFF1EFBC  6151              cmp     #5, r1
  FFF1EFBE  1A                bne.s   loc_FFF1EFC8  ; XREF OUT: 0xFFF1EFC8:loc_FFF1EFC8
  FFF1EFBF  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF1EFC5  F457              btst    #7, [r5].b
  FFF1EFC7  18                bne.s   loc_FFF1EFCF  ; XREF OUT: 0xFFF1EFCF:loc_FFF1EFCF
loc_FFF1EFC8:
  ; XREF IN: 0xFFF1EFBE(Code_Near_Jump)
  FFF1EFC8  05613602          bsr.a   sub_FFF42629  ; XREF OUT: 0xFFF42629:sub_FFF42629
  FFF1EFCC  6601              mov.l   #0, r1
  FFF1EFCE  02                rts
loc_FFF1EFCF:
  ; XREF IN: 0xFFF1EFB7(Code_Near_Jump), 0xFFF1EFC7(Code_Near_Jump)
  FFF1EFCF  6621              mov.l   #2, r1
  FFF1EFD1  02                rts
