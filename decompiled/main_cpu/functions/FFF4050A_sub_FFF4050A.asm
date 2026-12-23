; ============================================================================
; Function: sub_FFF4050A
; Address:  0xFFF4050A - 0xFFF40572 (size=104 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF412B2 (sub_FFF411F8) [Code_Near_Call]
;   <- 0xFFF412F8 (sub_FFF411F8) [Code_Near_Call]
;   <- 0xFFF418B2 (sub_FFF4184B) [Code_Near_Call]
;   <- 0xFFF4191F (sub_FFF4184B) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF405E0 (sub_FFF405E0) [Code_Near_Call]
; ============================================================================

sub_FFF4050A:
  ; XREF IN: 0xFFF412B2(Code_Near_Call), 0xFFF412F8(Code_Near_Call), 0xFFF418B2(Code_Near_Call), 0xFFF4191F(Code_Near_Call)
  FFF4050A  60C0              sub     #0Ch, sp
  FFF4050C  FB5E468108        mov.l   #byte_88146, r5  ; XREF OUT: 0x00088146:byte_88146
  FFF40511  E301              mov.l   r1, 0Ch+var_C[sp]
  FFF40513  C301              mov.b   r1, 0Ch+var_C[sp]
  FFF40515  5C51              movu.w  [r5], r1
  FFF40517  A00A              mov.l   r2, 0Ch+var_8[sp]
  FFF40519  9082              mov.w   r2, 0Ch+var_8[sp]
  FFF4051B  9101              mov.w   r1, 0Ch+var_4[sp]
  FFF4051D  39C300            bsr.w   sub_FFF405E0  ; XREF OUT: 0xFFF405E0:sub_FFF405E0
  FFF40520  7FB8              clrpsw  i
loc_FFF40522:
  ; XREF IN: 0xFFF40527(Code_Near_Jump)
  FFF40522  FD6A05            mvfc    psw, r5
  FFF40525  7D05              btst    #10h, r5
  FFF40527  21FB              bne.b   loc_FFF40522  ; XREF OUT: 0xFFF40522:loc_FFF40522
  FFF40529  FB5E007008        mov.l   #ICU_IR_BASE, r5  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF4052E  EF52              mov.l   r5, r2
  FFF40530  F5507D            btst    #0, 7Dh[r5].b
  FFF40533  2010              beq.b   loc_FFF40543  ; XREF OUT: 0xFFF40543:loc_FFF40543
  FFF40535  FB5214370000      mov.l   #byte_3714, r5  ; XREF OUT: 0x00003714:byte_3714
  FFF4053B  6614              mov.l   #1, r4
  FFF4053D  C354              mov.b   r4, [r5]
  FFF4053F  81D4              mov.b   r4, 6[r5]
  FFF40541  8354              mov.b   r4, 0Ch[r5]
loc_FFF40543:
  ; XREF IN: 0xFFF40533(Code_Near_Jump)
  FFF40543  FB3E408108        mov.l   #byte_88140, r3  ; XREF OUT: 0x00088140:byte_88140
  FFF40548  B8BC              movu.w  6[r3], r4
  FFF4054A  9104              mov.w   r4, 0Ch+var_4[sp]
  FFF4054C  7245FF7F          add     #7FFFh, r4, r5
  FFF40550  91BD              mov.w   r5, 0Eh[r3]
  FFF40552  F1287D            bclr    #0, 7Dh[r2].b
  FFF40555  7FA8              setpsw  i
  FFF40557  5805              movu.b  0Ch+var_C[sp], r5
  FFF40559  FB4214370000      mov.l   #byte_3714, r4  ; XREF OUT: 0x00003714:byte_3714
  FFF4055F  6365              mul     #6, r5
  FFF40561  4B54              add     r5, r4
  FFF40563  B905              movu.w  0Ch+var_4[sp], r5
  FFF40565  F84400            mov.b   #0, [r4]
  FFF40568  904D              mov.w   r5, 2[r4]
  FFF4056A  06C90502          add     0Ch+var_8[sp].uw, r5
  FFF4056E  90C5              mov.w   r5, 4[r4]
  FFF40570  6703              rtsd    #3
