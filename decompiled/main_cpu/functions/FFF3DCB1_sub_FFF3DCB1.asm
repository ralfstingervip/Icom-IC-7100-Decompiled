; ============================================================================
; Function: sub_FFF3DCB1
; Address:  0xFFF3DCB1 - 0xFFF3DCE6 (size=53 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF05FDF (sub_FFF05F65) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF40486 (sub_FFF40486) [Code_Near_Call]
;   -> 0xFFF02929 (sub_FFF02929) [Code_Near_Call]
; ============================================================================

sub_FFF3DCB1:
  ; XREF IN: 0xFFF05FDF(Code_Near_Call)
  FFF3DCB1  6E67              pushm   r6-r7
  FFF3DCB3  FB6E11C008        mov.l   #byte_8C011, r6  ; XREF OUT: 0x0008C011:byte_8C011
  FFF3DCB8  EF17              mov.l   r1, r7
  FFF3DCBA  6611              mov.l   #1, r1
  FFF3DCBC  F56140            btst    #1, 40h[r6].b
  FFF3DCBF  2124              bne.b   loc_FFF3DCE3  ; XREF OUT: 0xFFF3DCE3:loc_FFF3DCE3
  FFF3DCC1  754199            mov.l   #-67h, r1
  FFF3DCC4  F16A20            bclr    #2, 20h[r6].b
  FFF3DCC7  05BF2700          bsr.a   sub_FFF40486  ; XREF OUT: 0xFFF40486:sub_FFF40486
  FFF3DCCB  FB4E007008        mov.l   #ICU_IR_BASE, r4  ; XREF OUT: 0x00087000:ICU_IR_BASE
loc_FFF3DCD0:
  ; XREF IN: 0xFFF3DCD6(Code_Near_Jump)
  FFF3DCD0  F5407A            btst    #0, 7Ah[r4].b
  FFF3DCD3  FCDB52            scgeu.l r5
  FFF3DCD6  20FA              beq.b   loc_FFF3DCD0  ; XREF OUT: 0xFFF3DCD0:loc_FFF3DCD0
  FFF3DCD8  05514CFC          bsr.a   sub_FFF02929  ; XREF OUT: 0xFFF02929:sub_FFF02929
  FFF3DCDC  C371              mov.b   r1, [r7]
  FFF3DCDE  6601              mov.l   #0, r1
  FFF3DCE0  F16220            bset    #2, 20h[r6].b
loc_FFF3DCE3:
  ; XREF IN: 0xFFF3DCBF(Code_Near_Jump)
  FFF3DCE3  3F6702            rtsd    #8, r6-r7
