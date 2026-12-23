; ============================================================================
; Function: sub_FFF52AC2
; Address:  0xFFF52AC2 - 0xFFF52B27 (size=101 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF52B49 (sub_FFF52B27) [Code_Near_Call]
;   <- 0xFFF52D17 (sub_FFF52CFE) [Code_Near_Call]
; ============================================================================

sub_FFF52AC2:
  ; XREF IN: 0xFFF52B49(Code_Near_Call), 0xFFF52D17(Code_Near_Call)
  FFF52AC2  60C0              sub     #0Ch, sp
  FFF52AC4  E301              mov.l   r1, 0Ch+var_C[sp]
  FFF52AC6  C301              mov.b   r1, 0Ch+var_C[sp]
  FFF52AC8  FB520C0F0000      mov.l   #byte_F0C, r5  ; XREF OUT: 0x00000F0C:byte_F0C
  FFF52ACE  5B11              movu.b  r1, r1
  FFF52AD0  E5500401          mov.l   10h[r5], 0Ch+var_8[sp]
  FFF52AD4  E5500502          mov.l   14h[r5], 0Ch+var_4[sp]
  FFF52AD8  FB4E007008        mov.l   #ICU_IR_BASE, r4  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF52ADD  FB3E688208        mov.l   #SCI5_BASE, r3  ; XREF OUT: 0x00088268:SCI5_BASE
  FFF52AE2  6101              cmp     #0, r1
  FFF52AE4  2027              beq.b   loc_FFF52B0B  ; XREF OUT: 0xFFF52B0B:loc_FFF52B0B
  FFF52AE6  B65D              movu.b  19h[r5], r5
  FFF52AE8  6105              cmp     #0, r5
  FFF52AEA  2021              beq.b   loc_FFF52B0B  ; XREF OUT: 0xFFF52B0B:loc_FFF52B0B
  FFF52AEC  7FB8              clrpsw  i
loc_FFF52AEE:
  ; XREF IN: 0xFFF52AF3(Code_Near_Jump)
  FFF52AEE  FD6A05            mvfc    psw, r5
  FFF52AF1  7D05              btst    #10h, r5
  FFF52AF3  21FB              bne.b   loc_FFF52AEE  ; XREF OUT: 0xFFF52AEE:loc_FFF52AEE
  FFF52AF5  A885              mov.l   0Ch+var_4[sp], r5
  FFF52AF7  F85601            mov.l   #1, [r5]
  FFF52AFA  A80D              mov.l   0Ch+var_8[sp], r5
  FFF52AFC  F148EC            bclr    #0, 0ECh[r4].b
  FFF52AFF  F13702            bset    #7, 2[r3].b
  FFF52B02  F2441D02          bset    #4, 21Dh[r4].b
  FFF52B06  C45303            mov.b   [r5], 3[r3]
  FFF52B09  2E1A              bra.b   loc_FFF52B23  ; XREF OUT: 0xFFF52B23:loc_FFF52B23
loc_FFF52B0B:
  ; XREF IN: 0xFFF52AE4(Code_Near_Jump), 0xFFF52AEA(Code_Near_Jump)
  FFF52B0B  7FB8              clrpsw  i
loc_FFF52B0D:
  ; XREF IN: 0xFFF52B12(Code_Near_Jump)
  FFF52B0D  FD6A05            mvfc    psw, r5
  FFF52B10  7D05              btst    #10h, r5
  FFF52B12  21FB              bne.b   loc_FFF52B0D  ; XREF OUT: 0xFFF52B0D:loc_FFF52B0D
  FFF52B14  A885              mov.l   0Ch+var_4[sp], r5
  FFF52B16  F85600            mov.l   #0, [r5]
  FFF52B19  F13F02            bclr    #7, 2[r3].b
  FFF52B1C  F148EC            bclr    #0, 0ECh[r4].b
  FFF52B1F  F24C1D02          bclr    #4, 21Dh[r4].b
loc_FFF52B23:
  ; XREF IN: 0xFFF52B09(Code_Near_Jump)
  FFF52B23  7FA8              setpsw  i
  FFF52B25  6703              rtsd    #3
