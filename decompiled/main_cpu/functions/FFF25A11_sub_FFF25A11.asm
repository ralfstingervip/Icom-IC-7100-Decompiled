; ============================================================================
; Function: sub_FFF25A11
; Address:  0xFFF25A11 - 0xFFF25A4F (size=62 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2664F (sub_FFF2652E) [Code_Near_Call]
; ============================================================================

sub_FFF25A11:
  ; XREF IN: 0xFFF2664F(Code_Near_Call)
  FFF25A11  FB32B3C20000      mov.l   #byte_C2B3, r3  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF25A17  593589            movu.b  89h[r3], r5
  FFF25A1A  6604              mov.l   #0, r4
  FFF25A1C  6105              cmp     #0, r5
  FFF25A1E  2018              beq.b   loc_FFF25A36  ; XREF OUT: 0xFFF25A36:loc_FFF25A36
  FFF25A20  FB32EAD50000      mov.l   #byte_D5EA, r3  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF25A26  B235              movu.b  8[r3], r5
  FFF25A28  64F5              and     #0Fh, r5
  FFF25A2A  6185              cmp     #8, r5
  FFF25A2C  1A                bne.s   loc_FFF25A36  ; XREF OUT: 0xFFF25A36:loc_FFF25A36
  FFF25A2D  B3BD              movu.b  0Fh[r3], r5
  FFF25A2F  64F5              and     #0Fh, r5
  FFF25A31  6185              cmp     #8, r5
  FFF25A33  1B                bne.s   loc_FFF25A36  ; XREF OUT: 0xFFF25A36:loc_FFF25A36
  FFF25A34  6614              mov.l   #1, r4
loc_FFF25A36:
  ; XREF IN: 0xFFF25A1E(Code_Near_Jump), 0xFFF25A2C(Code_Near_Jump), 0xFFF25A33(Code_Near_Jump)
  FFF25A36  5B11              movu.b  r1, r1
  FFF25A38  FB52F0B10000      mov.l   #byte_B1F0, r5  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF25A3E  6101              cmp     #0, r1
  FFF25A40  18                bne.s   loc_FFF25A48  ; XREF OUT: 0xFFF25A48:loc_FFF25A48
  FFF25A41  7C04              btst    #0, r4
  FFF25A43  FCF55256          bmgeu   #5, 56h[r5].b
  FFF25A47  02                rts
loc_FFF25A48:
  ; XREF IN: 0xFFF25A40(Code_Near_Jump)
  FFF25A48  7C04              btst    #0, r4
  FFF25A4A  FCE55229          bmgeu   #1, 29h[r5].b
  FFF25A4E  02                rts
