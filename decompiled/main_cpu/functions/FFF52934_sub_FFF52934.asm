; ============================================================================
; Function: sub_FFF52934
; Address:  0xFFF52934 - 0xFFF52999 (size=101 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF52B3A (sub_FFF52B27) [Code_Near_Call]
;   <- 0xFFF52C56 (sub_FFF52C3D) [Code_Near_Call]
; ============================================================================

sub_FFF52934:
  ; XREF IN: 0xFFF52B3A(Code_Near_Call), 0xFFF52C56(Code_Near_Call)
  FFF52934  60C0              sub     #0Ch, sp
  FFF52936  E301              mov.l   r1, 0Ch+var_C[sp]
  FFF52938  C301              mov.b   r1, 0Ch+var_C[sp]
  FFF5293A  FB52EC0E0000      mov.l   #byte_EEC, r5  ; XREF OUT: 0x00000EEC:byte_EEC
  FFF52940  5B11              movu.b  r1, r1
  FFF52942  E5500401          mov.l   10h[r5], 0Ch+var_8[sp]
  FFF52946  E5500502          mov.l   14h[r5], 0Ch+var_4[sp]
  FFF5294A  FB4E007008        mov.l   #ICU_IR_BASE, r4  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF5294F  FB3E708208        mov.l   #SCI6_BASE, r3  ; XREF OUT: 0x00088270:SCI6_BASE
  FFF52954  6101              cmp     #0, r1
  FFF52956  2027              beq.b   loc_FFF5297D  ; XREF OUT: 0xFFF5297D:loc_FFF5297D
  FFF52958  B65D              movu.b  19h[r5], r5
  FFF5295A  6105              cmp     #0, r5
  FFF5295C  2021              beq.b   loc_FFF5297D  ; XREF OUT: 0xFFF5297D:loc_FFF5297D
  FFF5295E  7FB8              clrpsw  i
loc_FFF52960:
  ; XREF IN: 0xFFF52965(Code_Near_Jump)
  FFF52960  FD6A05            mvfc    psw, r5
  FFF52963  7D05              btst    #10h, r5
  FFF52965  21FB              bne.b   loc_FFF52960  ; XREF OUT: 0xFFF52960:loc_FFF52960
  FFF52967  A885              mov.l   0Ch+var_4[sp], r5
  FFF52969  F85601            mov.l   #1, [r5]
  FFF5296C  A80D              mov.l   0Ch+var_8[sp], r5
  FFF5296E  F148F0            bclr    #0, 0F0h[r4].b
  FFF52971  F13702            bset    #7, 2[r3].b
  FFF52974  F2401E02          bset    #0, 21Eh[r4].b
  FFF52978  C45303            mov.b   [r5], 3[r3]
  FFF5297B  2E1A              bra.b   loc_FFF52995  ; XREF OUT: 0xFFF52995:loc_FFF52995
loc_FFF5297D:
  ; XREF IN: 0xFFF52956(Code_Near_Jump), 0xFFF5295C(Code_Near_Jump)
  FFF5297D  7FB8              clrpsw  i
loc_FFF5297F:
  ; XREF IN: 0xFFF52984(Code_Near_Jump)
  FFF5297F  FD6A05            mvfc    psw, r5
  FFF52982  7D05              btst    #10h, r5
  FFF52984  21FB              bne.b   loc_FFF5297F  ; XREF OUT: 0xFFF5297F:loc_FFF5297F
  FFF52986  A885              mov.l   0Ch+var_4[sp], r5
  FFF52988  F85600            mov.l   #0, [r5]
  FFF5298B  F13F02            bclr    #7, 2[r3].b
  FFF5298E  F148F0            bclr    #0, 0F0h[r4].b
  FFF52991  F2481E02          bclr    #0, 21Eh[r4].b
loc_FFF52995:
  ; XREF IN: 0xFFF5297B(Code_Near_Jump)
  FFF52995  7FA8              setpsw  i
  FFF52997  6703              rtsd    #3
