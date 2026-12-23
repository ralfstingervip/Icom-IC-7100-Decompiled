; ============================================================================
; Function: isr_vec_225
; Address:  0xFFF42DFF - 0xFFF42E2D (size=46 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF00384 (non-func) [Code_Near_Jump]
; ============================================================================

isr_vec_225:
  ; XREF IN: 0xFFF00384(Code_Near_Jump)
  FFF42DFF  FB4E007008        mov.l   #ICU_IR_BASE, r4  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF42E04  FB5E508208        mov.l   #SCI2_BASE, r5  ; XREF OUT: 0x00088250:SCI2_BASE
  FFF42E09  F148E1            bclr    #0, 0E1h[r4].b
  FFF42E0C  F55702            btst    #7, 2[r5].b
  FFF42E0F  211D              bne.b   loc_FFF42E2C  ; XREF OUT: 0xFFF42E2C:loc_FFF42E2C
  FFF42E11  F15402            bset    #4, 2[r5].b
  FFF42E14  F15602            bset    #6, 2[r5].b
  FFF42E17  F15A02            bclr    #2, 2[r5].b
  FFF42E1A  F148DF            bclr    #0, 0DFh[r4].b
  FFF42E1D  F2471B02          bset    #7, 21Bh[r4].b
  FFF42E21  F148DE            bclr    #0, 0DEh[r4].b
  FFF42E24  F2461B02          bset    #6, 21Bh[r4].b
  FFF42E28  F2491C02          bclr    #1, 21Ch[r4].b
loc_FFF42E2C:
  ; XREF IN: 0xFFF42E0F(Code_Near_Jump)
  FFF42E2C  02                rts
