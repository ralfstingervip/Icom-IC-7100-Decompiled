; ============================================================================
; Function: sub_FFF3EC46
; Address:  0xFFF3EC46 - 0xFFF3EC8D (size=71 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF08231 (sub_FFF081E9) [Code_Near_Call]
;   <- 0xFFF082B0 (sub_FFF08244) [Code_Near_Call]
;   <- 0xFFF2189F (sub_FFF21865) [Code_Near_Call]
;   <- 0xFFF21914 (sub_FFF21865) [Code_Near_Call]
;   <- 0xFFF21A09 (sub_FFF219FD) [Code_Near_Call]
;   <- 0xFFF21BEC (sub_FFF21BD0) [Code_Near_Call]
;   <- 0xFFF2293A (sub_FFF228EB) [Code_Near_Call]
; Callees (8):
;   -> 0xFFF3EC1D (sub_FFF3EC1D) [Code_Near_Call]
;   -> 0xFFF3EADF (sub_FFF3EADF) [Code_Near_Call]
;   -> 0xFFF3E8D8 (sub_FFF3E8D8) [Code_Near_Call]
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF3ED2C (sub_FFF3ED2C) [Code_Near_Call]
;   -> 0xFFF3EF3B (sub_FFF3EF3B) [Code_Near_Call]
;   -> 0xFFF06EFF (sub_FFF06EFF) [Code_Near_Jump]
; ============================================================================

sub_FFF3EC46:
  ; XREF IN: 0xFFF08231(Code_Near_Call), 0xFFF082B0(Code_Near_Call), 0xFFF2189F(Code_Near_Call), 0xFFF21914(Code_Near_Call), 0xFFF21A09(Code_Near_Call), 0xFFF21BEC(Code_Near_Call), 0xFFF2293A(Code_Near_Call)
  FFF3EC46  FB42BED30000      mov.l   #byte_D3BE, r4  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3EC4C  5B11              movu.b  r1, r1
  FFF3EC4E  F446              btst    #6, [r4].b
  FFF3EC50  FCDB52            scgeu.l r5
  FFF3EC53  4715              cmp     r1, r5
  FFF3EC55  2037              beq.b   loc_FFF3EC8C  ; XREF OUT: 0xFFF3EC8C:loc_FFF3EC8C
  FFF3EC57  6101              cmp     #0, r1
  FFF3EC59  10                beq.s   loc_FFF3EC61  ; XREF OUT: 0xFFF3EC61:loc_FFF3EC61
  FFF3EC5A  39C3FF            bsr.w   sub_FFF3EC1D  ; XREF OUT: 0xFFF3EC1D:sub_FFF3EC1D
  FFF3EC5D  6101              cmp     #0, r1
  FFF3EC5F  212D              bne.b   loc_FFF3EC8C  ; XREF OUT: 0xFFF3EC8C:loc_FFF3EC8C
loc_FFF3EC61:
  ; XREF IN: 0xFFF3EC59(Code_Near_Jump)
  FFF3EC61  FB42BED30000      mov.l   #byte_D3BE, r4  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3EC67  FCF84F            bnot    #6, [r4].b
  FFF3EC6A  F5474A            btst    #7, 4Ah[r4].b
  FFF3EC6D  1A                bne.s   loc_FFF3EC77  ; XREF OUT: 0xFFF3EC77:loc_FFF3EC77
  FFF3EC6E  F5464A            btst    #6, 4Ah[r4].b
  FFF3EC71  1E                bne.s   loc_FFF3EC77  ; XREF OUT: 0xFFF3EC77:loc_FFF3EC77
  FFF3EC72  6611              mov.l   #1, r1
  FFF3EC74  396BFE            bsr.w   sub_FFF3EADF  ; XREF OUT: 0xFFF3EADF:sub_FFF3EADF
loc_FFF3EC77:
  ; XREF IN: 0xFFF3EC6D(Code_Near_Jump), 0xFFF3EC71(Code_Near_Jump)
  FFF3EC77  3961FC            bsr.w   sub_FFF3E8D8  ; XREF OUT: 0xFFF3E8D8:sub_FFF3E8D8
  FFF3EC7A  39BAFC            bsr.w   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF3EC7D  3995FD            bsr.w   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF3EC80  39AC00            bsr.w   sub_FFF3ED2C  ; XREF OUT: 0xFFF3ED2C:sub_FFF3ED2C
  FFF3EC83  6601              mov.l   #0, r1
  FFF3EC85  39B602            bsr.w   sub_FFF3EF3B  ; XREF OUT: 0xFFF3EF3B:sub_FFF3EF3B
  FFF3EC88  047782FC          bra.a   sub_FFF06EFF  ; XREF OUT: 0xFFF06EFF:sub_FFF06EFF
loc_FFF3EC8C:
  ; XREF IN: 0xFFF3EC55(Code_Near_Jump), 0xFFF3EC5F(Code_Near_Jump)
  FFF3EC8C  02                rts
