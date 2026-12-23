; ============================================================================
; Function: sub_FFF36DF5
; Address:  0xFFF36DF5 - 0xFFF36E17 (size=34 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF071ED (sub_FFF070F8) [Code_Near_Call]
;   <- 0xFFF0BD70 (sub_FFF0BD6A) [Code_Near_Call]
;   <- 0xFFF2109F (sub_FFF21097) [Code_Near_Call]
;   <- 0xFFF210CD (sub_FFF210C1) [Code_Near_Call]
;   <- 0xFFF239CD (sub_FFF239AC) [Code_Near_Call]
;   <- 0xFFF4DCCF (sub_FFF4DCCF) [Code_Near_Call]
;   <- 0xFFF68569 (sub_FFF68513) [Code_Near_Call]
; ============================================================================

sub_FFF36DF5:
  ; XREF IN: 0xFFF071ED(Code_Near_Call), 0xFFF0BD70(Code_Near_Call), 0xFFF2109F(Code_Near_Call), 0xFFF210CD(Code_Near_Call), 0xFFF239CD(Code_Near_Call), 0xFFF4DCCF(Code_Near_Call), 0xFFF68569(Code_Near_Call)
  FFF36DF5  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF36DFB  594534            movu.b  34h[r4], r5
  FFF36DFE  6601              mov.l   #0, r1
  FFF36E00  6865              shlr    #6, r5
  FFF36E02  5B55              movu.b  r5, r5
  FFF36E04  6105              cmp     #0, r5
  FFF36E06  2010              beq.b   loc_FFF36E16  ; XREF OUT: 0xFFF36E16:loc_FFF36E16
  FFF36E08  FB52CFB10000      mov.l   #byte_B1CF, r5  ; XREF OUT: 0x0000B1CF:byte_B1CF
  FFF36E0E  F457              btst    #7, [r5].b
  FFF36E10  16                beq.s   loc_FFF36E16  ; XREF OUT: 0xFFF36E16:loc_FFF36E16
  FFF36E11  F456              btst    #6, [r5].b
  FFF36E13  1B                bne.s   loc_FFF36E16  ; XREF OUT: 0xFFF36E16:loc_FFF36E16
  FFF36E14  6611              mov.l   #1, r1
loc_FFF36E16:
  ; XREF IN: 0xFFF36E06(Code_Near_Jump), 0xFFF36E10(Code_Near_Jump), 0xFFF36E13(Code_Near_Jump)
  FFF36E16  02                rts
