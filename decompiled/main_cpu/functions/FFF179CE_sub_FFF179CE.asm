; ============================================================================
; Function: sub_FFF179CE
; Address:  0xFFF179CE - 0xFFF17A50 (size=130 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF176AB (sub_FFF1769D) [Code_Near_Call]
; ============================================================================

sub_FFF179CE:
  ; XREF IN: 0xFFF176AB(Code_Near_Call)
  FFF179CE  6040              sub     #4, sp
  FFF179D0  FBF2B5A80000      mov.l   #byte_A8B5, r15  ; XREF OUT: 0x0000A8B5:byte_A8B5
  FFF179D6  C0F0              mov.b   [r15], 4+var_4[sp]
  FFF179D8  FB12EA360000      mov.l   #byte_36EA, r1  ; XREF OUT: 0x000036EA:byte_36EA
  FFF179DE  B81C              movu.w  2[r1], r4
  FFF179E0  F403              btst    #3, [sp].b
  FFF179E2  2017              beq.b   loc_FFF179F9  ; XREF OUT: 0xFFF179F9:loc_FFF179F9
  FFF179E4  FB22D02C0000      mov.l   #byte_2CD0, r2  ; XREF OUT: 0x00002CD0:byte_2CD0
  FFF179EA  06C424            cmp     [r2].uw, r4
  FFF179ED  295F              blt.b   loc_FFF17A4C  ; XREF OUT: 0xFFF17A4C:loc_FFF17A4C
  FFF179EF  5805              movu.b  4+var_4[sp], r5
  FFF179F1  7625C700          and     #0C7h, r5
  FFF179F5  C305              mov.b   r5, 4+var_4[sp]
  FFF179F7  2E55              bra.b   loc_FFF17A4C  ; XREF OUT: 0xFFF17A4C:loc_FFF17A4C
loc_FFF179F9:
  ; XREF IN: 0xFFF179E2(Code_Near_Jump)
  FFF179F9  F405              btst    #5, [sp].b
  FFF179FB  FCDB52            scgeu.l r5
  FFF179FE  EF52              mov.l   r5, r2
  FFF17A00  EF53              mov.l   r5, r3
  FFF17A02  F404              btst    #4, [sp].b
  FFF17A04  FCDB52            scgeu.l r5
  FFF17A07  5753              or      r5, r3
  FFF17A09  2020              beq.b   loc_FFF17A29  ; XREF OUT: 0xFFF17A29:loc_FFF17A29
  FFF17A0B  6102              cmp     #0, r2
  FFF17A0D  12                beq.s   loc_FFF17A17  ; XREF OUT: 0xFFF17A17:loc_FFF17A17
  FFF17A0E  FB22D02C0000      mov.l   #byte_2CD0, r2  ; XREF OUT: 0x00002CD0:byte_2CD0
  FFF17A14  5C25              movu.w  [r2], r5
  FFF17A16  09                bra.s   loc_FFF17A1F  ; XREF OUT: 0xFFF17A1F:loc_FFF17A1F
loc_FFF17A17:
  ; XREF IN: 0xFFF17A0D(Code_Near_Jump)
  FFF17A17  FB52D22C0000      mov.l   #byte_2CD2, r5  ; XREF OUT: 0x00002CD2:byte_2CD2
  FFF17A1D  5C55              movu.w  [r5], r5
loc_FFF17A1F:
  ; XREF IN: 0xFFF17A16(Code_Near_Jump)
  FFF17A1F  4754              cmp     r5, r4
  FFF17A21  292B              blt.b   loc_FFF17A4C  ; XREF OUT: 0xFFF17A4C:loc_FFF17A4C
  FFF17A23  F003              bset    #3, [sp].b
  FFF17A25  F00A              bclr    #2, [sp].b
  FFF17A27  2E22              bra.b   loc_FFF17A49  ; XREF OUT: 0xFFF17A49:loc_FFF17A49
loc_FFF17A29:
  ; XREF IN: 0xFFF17A09(Code_Near_Jump)
  FFF17A29  F407              btst    #7, [sp].b
  FFF17A2B  FCDB52            scgeu.l r5
  FFF17A2E  EF53              mov.l   r5, r3
  FFF17A30  EF54              mov.l   r5, r4
  FFF17A32  F406              btst    #6, [sp].b
  FFF17A34  FCDB52            scgeu.l r5
  FFF17A37  5754              or      r5, r4
  FFF17A39  2013              beq.b   loc_FFF17A4C  ; XREF OUT: 0xFFF17A4C:loc_FFF17A4C
  FFF17A3B  6103              cmp     #0, r3
  FFF17A3D  16                beq.s   loc_FFF17A43  ; XREF OUT: 0xFFF17A43:loc_FFF17A43
  FFF17A3E  F00F              bclr    #7, [sp].b
  FFF17A40  F005              bset    #5, [sp].b
  FFF17A42  0D                bra.s   loc_FFF17A47  ; XREF OUT: 0xFFF17A47:loc_FFF17A47
loc_FFF17A43:
  ; XREF IN: 0xFFF17A3D(Code_Near_Jump)
  FFF17A43  F00E              bclr    #6, [sp].b
  FFF17A45  F004              bset    #4, [sp].b
loc_FFF17A47:
  ; XREF IN: 0xFFF17A42(Code_Near_Jump)
  FFF17A47  F002              bset    #2, [sp].b
loc_FFF17A49:
  ; XREF IN: 0xFFF17A27(Code_Near_Jump)
  FFF17A49  3D1100            mov.w   #0, 2[r1]
loc_FFF17A4C:
  ; XREF IN: 0xFFF179ED(Code_Near_Jump), 0xFFF179F7(Code_Near_Jump), 0xFFF17A21(Code_Near_Jump), 0xFFF17A39(Code_Near_Jump)
  FFF17A4C  C00F              mov.b   4+var_4[sp], [r15]
  FFF17A4E  6701              rtsd    #1
