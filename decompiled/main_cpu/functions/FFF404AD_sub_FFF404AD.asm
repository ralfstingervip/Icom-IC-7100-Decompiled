; ============================================================================
; Function: sub_FFF404AD
; Address:  0xFFF404AD - 0xFFF404D4 (size=39 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF41F4E (sub_FFF4184B) [Code_Near_Call]
; ============================================================================

sub_FFF404AD:
  ; XREF IN: 0xFFF41F4E(Code_Near_Call)
  FFF404AD  6040              sub     #4, sp
  FFF404AF  E301              mov.l   r1, 4+var_4[sp]
  FFF404B1  D301              mov.w   r1, 4+var_4[sp]
  FFF404B3  7FB8              clrpsw  i
loc_FFF404B5:
  ; XREF IN: 0xFFF404BA(Code_Near_Jump)
  FFF404B5  FD6A05            mvfc    psw, r5
  FFF404B8  7D05              btst    #10h, r5
  FFF404BA  21FB              bne.b   loc_FFF404B5  ; XREF OUT: 0xFFF404B5:loc_FFF404B5
  FFF404BC  FB3E408108        mov.l   #byte_88140, r3  ; XREF OUT: 0x00088140:byte_88140
  FFF404C1  B8BC              movu.w  6[r3], r4
  FFF404C3  FB5E007008        mov.l   #ICU_IR_BASE, r5  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF404C8  06C804            add     [sp].uw, r4
  FFF404CB  913C              mov.w   r4, 0Ah[r3]
  FFF404CD  F1587B            bclr    #0, 7Bh[r5].b
  FFF404D0  7FA8              setpsw  i
  FFF404D2  6701              rtsd    #1
