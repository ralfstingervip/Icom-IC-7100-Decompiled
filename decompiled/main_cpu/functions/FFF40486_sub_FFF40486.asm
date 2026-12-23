; ============================================================================
; Function: sub_FFF40486
; Address:  0xFFF40486 - 0xFFF404AD (size=39 bytes, chunks=1)
; Callers (11):
;   <- 0xFFF3DCC7 (sub_FFF3DCB1) [Code_Near_Call]
;   <- 0xFFF3DD28 (sub_FFF3DD13) [Code_Near_Call]
;   <- 0xFFF3DD4B (sub_FFF3DD13) [Code_Near_Call]
;   <- 0xFFF3DDB3 (sub_FFF3DD13) [Code_Near_Call]
;   <- 0xFFF3DE06 (sub_FFF3DDF2) [Code_Near_Call]
;   <- 0xFFF3DE3F (sub_FFF3DE2B) [Code_Near_Call]
;   <- 0xFFF3DE8D (sub_FFF3DEA3) [Code_Near_Call]
;   <- 0xFFF3E092 (sub_FFF3E084) [Code_Near_Call]
;   <- 0xFFF3E0BF (sub_FFF3E084) [Code_Near_Call]
;   <- 0xFFF3E14D (sub_FFF3E140) [Code_Near_Call]
;   <- 0xFFF3E17D (sub_FFF3E140) [Code_Near_Call]
; ============================================================================

sub_FFF40486:
  ; XREF IN: 0xFFF3DCC7(Code_Near_Call), 0xFFF3DD28(Code_Near_Call), 0xFFF3DD4B(Code_Near_Call), 0xFFF3DDB3(Code_Near_Call), 0xFFF3DE06(Code_Near_Call), 0xFFF3DE3F(Code_Near_Call), 0xFFF3DE8D(Code_Near_Call), 0xFFF3E092(Code_Near_Call), ... (+3)
  FFF40486  6040              sub     #4, sp
  FFF40488  E301              mov.l   r1, 4+var_4[sp]
  FFF4048A  D301              mov.w   r1, 4+var_4[sp]
  FFF4048C  7FB8              clrpsw  i
loc_FFF4048E:
  ; XREF IN: 0xFFF40493(Code_Near_Jump)
  FFF4048E  FD6A05            mvfc    psw, r5
  FFF40491  7D05              btst    #10h, r5
  FFF40493  21FB              bne.b   loc_FFF4048E  ; XREF OUT: 0xFFF4048E:loc_FFF4048E
  FFF40495  FB3E408108        mov.l   #byte_88140, r3  ; XREF OUT: 0x00088140:byte_88140
  FFF4049A  B8BC              movu.w  6[r3], r4
  FFF4049C  FB5E007008        mov.l   #ICU_IR_BASE, r5  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF404A1  06C804            add     [sp].uw, r4
  FFF404A4  9134              mov.w   r4, 8[r3]
  FFF404A6  F1587A            bclr    #0, 7Ah[r5].b
  FFF404A9  7FA8              setpsw  i
  FFF404AB  6701              rtsd    #1
