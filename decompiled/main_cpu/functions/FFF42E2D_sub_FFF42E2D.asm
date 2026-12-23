; ============================================================================
; Function: sub_FFF42E2D
; Address:  0xFFF42E2D - 0xFFF42F41 (size=276 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF42F6F (sub_FFF42F64) [Code_Near_Jump]
;   <- 0xFFF42F7D (sub_FFF42F7B) [Code_Near_Jump]
; ============================================================================

sub_FFF42E2D:
  ; XREF IN: 0xFFF42F6F(Code_Near_Jump), 0xFFF42F7D(Code_Near_Jump)
  FFF42E2D  60C0              sub     #0Ch, sp
  FFF42E2F  FB32E1DA0000      mov.l   #byte_DAE1, r3  ; XREF OUT: 0x0000DAE1:byte_DAE1
  FFF42E35  5835              movu.b  [r3], r5
  FFF42E37  5B14              movu.b  r1, r4
  FFF42E39  6602              mov.l   #0, r2
  FFF42E3B  E301              mov.l   r1, 0Ch+var_C[sp]
  FFF42E3D  C304              mov.b   r4, 0Ch+var_C[sp]
  FFF42E3F  8102              mov.b   r2, 0Ch+var_8[sp]
  FFF42E41  6105              cmp     #0, r5
  FFF42E43  1F                bne.s   loc_FFF42E4A  ; XREF OUT: 0xFFF42E4A:loc_FFF42E4A
  FFF42E44  6612              mov.l   #1, r2
  FFF42E46  8102              mov.b   r2, 0Ch+var_8[sp]
  FFF42E48  C332              mov.b   r2, [r3]
loc_FFF42E4A:
  ; XREF IN: 0xFFF42E43(Code_Near_Jump)
  FFF42E4A  FB12E2DA0000      mov.l   #byte_DAE2, r1  ; XREF OUT: 0x0000DAE2:byte_DAE2
  FFF42E50  4414              cmp     [r1], r4
  FFF42E52  15                beq.s   loc_FFF42E57  ; XREF OUT: 0xFFF42E57:loc_FFF42E57
  FFF42E53  6612              mov.l   #1, r2
  FFF42E55  8102              mov.b   r2, 0Ch+var_8[sp]
loc_FFF42E57:
  ; XREF IN: 0xFFF42E52(Code_Near_Jump)
  FFF42E57  C314              mov.b   r4, [r1]
  FFF42E59  6104              cmp     #0, r4
  FFF42E5B  2141              bne.b   loc_FFF42E9C  ; XREF OUT: 0xFFF42E9C:loc_FFF42E9C
  FFF42E5D  6102              cmp     #0, r2
  FFF42E5F  2032              beq.b   loc_FFF42E91  ; XREF OUT: 0xFFF42E91:loc_FFF42E91
  FFF42E61  FB5E708208        mov.l   #SCI6_BASE, r5  ; XREF OUT: 0x00088270:SCI6_BASE
  FFF42E66  F15E02            bclr    #6, 2[r5].b
  FFF42E69  FB5E007008        mov.l   #ICU_IR_BASE, r5  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF42E6E  F25F1D02          bclr    #7, 21Dh[r5].b
  FFF42E72  F25E1D02          bclr    #6, 21Dh[r5].b
  FFF42E76  FB5E06C008        mov.l   #byte_8C006, r5  ; XREF OUT: 0x0008C006:byte_8C006
  FFF42E7B  F15A20            bclr    #2, 20h[r5].b
  FFF42E7E  FB42E0DA0000      mov.l   #byte_DAE0, r4  ; XREF OUT: 0x0000DAE0:byte_DAE0
  FFF42E84  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF42E8A  F056              bset    #6, [r5].b
  FFF42E8C  F84400            mov.b   #0, [r4]
  FFF42E8F  F055              bset    #5, [r5].b
loc_FFF42E91:
  ; XREF IN: 0xFFF42E5F(Code_Near_Jump)
  FFF42E91  FB22E3DA0000      mov.l   #byte_DAE3, r2  ; XREF OUT: 0x0000DAE3:byte_DAE3
  FFF42E97  F82400            mov.b   #0, [r2]
  FFF42E9A  2E6F              bra.b   loc_FFF42F09  ; XREF OUT: 0xFFF42F09:loc_FFF42F09
loc_FFF42E9C:
  ; XREF IN: 0xFFF42E5B(Code_Near_Jump)
  FFF42E9C  6102              cmp     #0, r2
  FFF42E9E  206B              beq.b   loc_FFF42F09  ; XREF OUT: 0xFFF42F09:loc_FFF42F09
  FFF42EA0  FB5E06C008        mov.l   #byte_8C006, r5  ; XREF OUT: 0x0008C006:byte_8C006
  FFF42EA5  F15220            bset    #2, 20h[r5].b
  FFF42EA8  FD6A03            mvfc    psw, r3
  FFF42EAB  6605              mov.l   #0, r5
  FFF42EAD  7D03              btst    #10h, r3
  FFF42EAF  13                beq.s   loc_FFF42EB2  ; XREF OUT: 0xFFF42EB2:loc_FFF42EB2
  FFF42EB0  6615              mov.l   #1, r5
loc_FFF42EB2:
  ; XREF IN: 0xFFF42EAF(Code_Near_Jump)
  FFF42EB2  8205              mov.b   r5, 0Ch+var_4[sp]
  FFF42EB4  7FB8              clrpsw  i
loc_FFF42EB6:
  ; XREF IN: 0xFFF42EBB(Code_Near_Jump)
  FFF42EB6  FD6A05            mvfc    psw, r5
  FFF42EB9  7D05              btst    #10h, r5
  FFF42EBB  21FB              bne.b   loc_FFF42EB6  ; XREF OUT: 0xFFF42EB6:loc_FFF42EB6
  FFF42EBD  FB4E708208        mov.l   #SCI6_BASE, r4  ; XREF OUT: 0x00088270:SCI6_BASE
  FFF42EC2  B145              movu.b  4[r4], r5
  FFF42EC4  FD74C538          tst     #38h, r5 ; '8'
  FFF42EC8  2012              beq.b   loc_FFF42EDA  ; XREF OUT: 0xFFF42EDA:loc_FFF42EDA
  FFF42ECA  B145              movu.b  4[r4], r5
  FFF42ECC  7625C700          and     #0C7h, r5
  FFF42ED0  8145              mov.b   r5, 4[r4]
loc_FFF42ED2:
  ; XREF IN: 0xFFF42ED8(Code_Near_Jump)
  FFF42ED2  B145              movu.b  4[r4], r5
  FFF42ED4  FD74C538          tst     #38h, r5 ; '8'
  FFF42ED8  21FA              bne.b   loc_FFF42ED2  ; XREF OUT: 0xFFF42ED2:loc_FFF42ED2
loc_FFF42EDA:
  ; XREF IN: 0xFFF42EC8(Code_Near_Jump)
  FFF42EDA  B205              movu.b  0Ch+var_4[sp], r5
  FFF42EDC  6105              cmp     #0, r5
  FFF42EDE  13                beq.s   loc_FFF42EE1  ; XREF OUT: 0xFFF42EE1:loc_FFF42EE1
  FFF42EDF  7FA8              setpsw  i
loc_FFF42EE1:
  ; XREF IN: 0xFFF42EDE(Code_Near_Jump)
  FFF42EE1  FB5E007008        mov.l   #ICU_IR_BASE, r5  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF42EE6  F158EF            bclr    #0, 0EFh[r5].b
  FFF42EE9  F2571D02          bset    #7, 21Dh[r5].b
  FFF42EED  FB22E3DA0000      mov.l   #byte_DAE3, r2  ; XREF OUT: 0x0000DAE3:byte_DAE3
  FFF42EF3  F158EE            bclr    #0, 0EEh[r5].b
  FFF42EF6  F2561D02          bset    #6, 21Dh[r5].b
  FFF42EFA  F14602            bset    #6, 2[r4].b
  FFF42EFD  F82401            mov.b   #1, [r2]
  FFF42F00  FB5202DA0000      mov.l   #byte_DA02, r5  ; XREF OUT: 0x0000DA02:byte_DA02
  FFF42F06  3C5800            mov.b   #0, 8[r5]
loc_FFF42F09:
  ; XREF IN: 0xFFF42E9A(Code_Near_Jump), 0xFFF42E9E(Code_Near_Jump)
  FFF42F09  FB22E3DA0000      mov.l   #byte_DAE3, r2  ; XREF OUT: 0x0000DAE3:byte_DAE3
  FFF42F0F  5823              movu.b  [r2], r3
  FFF42F11  6103              cmp     #0, r3
  FFF42F13  202C              beq.b   loc_FFF42F3F  ; XREF OUT: 0xFFF42F3F:loc_FFF42F3F
  FFF42F15  FB4202DA0000      mov.l   #byte_DA02, r4  ; XREF OUT: 0x0000DA02:byte_DA02
  FFF42F1B  B245              movu.b  8[r4], r5
  FFF42F1D  755532            cmp     #32h, r5 ; '2'
  FFF42F20  231F              bltu.b  loc_FFF42F3F  ; XREF OUT: 0xFFF42F3F:loc_FFF42F3F
  FFF42F22  6013              sub     #1, r3
  FFF42F24  C323              mov.b   r3, [r2]
  FFF42F26  5B33              movu.b  r3, r3
  FFF42F28  6103              cmp     #0, r3
  FFF42F2A  2115              bne.b   loc_FFF42F3F  ; XREF OUT: 0xFFF42F3F:loc_FFF42F3F
  FFF42F2C  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF42F32  F056              bset    #6, [r5].b
  FFF42F34  FB42E0DA0000      mov.l   #byte_DAE0, r4  ; XREF OUT: 0x0000DAE0:byte_DAE0
  FFF42F3A  F055              bset    #5, [r5].b
  FFF42F3C  F84401            mov.b   #1, [r4]
loc_FFF42F3F:
  ; XREF IN: 0xFFF42F13(Code_Near_Jump), 0xFFF42F20(Code_Near_Jump), 0xFFF42F2A(Code_Near_Jump)
  FFF42F3F  6703              rtsd    #3
