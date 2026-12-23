; ============================================================================
; Function: sub_FFF1EF1E
; Address:  0xFFF1EF1E - 0xFFF1EF3F (size=33 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1EF0A (sub_FFF1EEDF) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF0E697 (sub_FFF0E697) [Code_Near_Call]
;   -> 0xFFF1D6DD (sub_FFF1D6DD) [Code_Near_Call]
;   -> 0xFFF426A9 (sub_FFF426A9) [Code_Near_Call]
; ============================================================================

sub_FFF1EF1E:
  ; XREF IN: 0xFFF1EF0A(Code_Near_Call), 0xFFF1EEF5(Data_Offset)
  FFF1EF1E  0579F7FE          bsr.a   sub_FFF0E697  ; XREF OUT: 0xFFF0E697:sub_FFF0E697
  FFF1EF22  6101              cmp     #0, r1
  FFF1EF24  2118              bne.b   loc_FFF1EF3C  ; XREF OUT: 0xFFF1EF3C:loc_FFF1EF3C
  FFF1EF26  39B7E7            bsr.w   sub_FFF1D6DD  ; XREF OUT: 0xFFF1D6DD:sub_FFF1D6DD
  FFF1EF29  6151              cmp     #5, r1
  FFF1EF2B  1A                bne.s   loc_FFF1EF35  ; XREF OUT: 0xFFF1EF35:loc_FFF1EF35
  FFF1EF2C  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF1EF32  F457              btst    #7, [r5].b
  FFF1EF34  18                bne.s   loc_FFF1EF3C  ; XREF OUT: 0xFFF1EF3C:loc_FFF1EF3C
loc_FFF1EF35:
  ; XREF IN: 0xFFF1EF2B(Code_Near_Jump)
  FFF1EF35  05743702          bsr.a   sub_FFF426A9  ; XREF OUT: 0xFFF426A9:sub_FFF426A9
  FFF1EF39  6601              mov.l   #0, r1
  FFF1EF3B  02                rts
loc_FFF1EF3C:
  ; XREF IN: 0xFFF1EF24(Code_Near_Jump), 0xFFF1EF34(Code_Near_Jump)
  FFF1EF3C  6621              mov.l   #2, r1
  FFF1EF3E  02                rts
