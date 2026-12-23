; ============================================================================
; Function: sub_FFF06BE1
; Address:  0xFFF06BE1 - 0xFFF06C47 (size=102 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0C2E2 (sub_FFF0C2E0) [Code_Near_Call]
;   <- 0xFFF3CB5D (sub_FFF3CB54) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF06C47 (sub_FFF06C47) [Code_Near_Call]
; ============================================================================

sub_FFF06BE1:
  ; XREF IN: 0xFFF0C2E2(Code_Near_Call), 0xFFF3CB5D(Code_Near_Jump)
  FFF06BE1  6040              sub     #4, sp
  FFF06BE3  E301              mov.l   r1, 4+var_4[sp]
  FFF06BE5  C301              mov.b   r1, 4+var_4[sp]
  FFF06BE7  7FB8              clrpsw  i
loc_FFF06BE9:
  ; XREF IN: 0xFFF06BEE(Code_Near_Jump)
  FFF06BE9  FD6A05            mvfc    psw, r5
  FFF06BEC  7D05              btst    #10h, r5
  FFF06BEE  21FB              bne.b   loc_FFF06BE9  ; XREF OUT: 0xFFF06BE9:loc_FFF06BE9
  FFF06BF0  5801              movu.b  4+var_4[sp], r1
  FFF06BF2  395500            bsr.w   sub_FFF06C47  ; XREF OUT: 0xFFF06C47:sub_FFF06C47
  FFF06BF5  FB3E007008        mov.l   #ICU_IR_BASE, r3  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF06BFA  F2371B02          bset    #7, 21Bh[r3].b
  FFF06BFE  F2361B02          bset    #6, 21Bh[r3].b
  FFF06C02  F23A0802          bclr    #2, 208h[r3].b
  FFF06C06  F2380253          bclr    #0, 5302h[r3].b
  FFF06C0A  5A342203          movu.b  322h[r3], r4
  FFF06C0E  7624F800          and     #0F8h, r4
  FFF06C12  6534              or      #3, r4
  FFF06C14  CB342203          mov.b   r4, 322h[r3]
  FFF06C18  5A352253          movu.b  5322h[r3], r5
  FFF06C1C  FB4E01C008        mov.l   #byte_8C001, r4  ; XREF OUT: 0x0008C001:byte_8C001
  FFF06C21  7625F300          and     #0F3h, r5
  FFF06C25  CB352253          mov.b   r5, 5322h[r3]
  FFF06C29  F14260            bset    #2, 60h[r4].b
loc_FFF06C2C:
  ; XREF IN: 0xFFF06C32(Code_Near_Jump)
  FFF06C2C  F54260            btst    #2, 60h[r4].b
  FFF06C2F  FCDB52            scgeu.l r5
  FFF06C32  20FA              beq.b   loc_FFF06C2C  ; XREF OUT: 0xFFF06C2C:loc_FFF06C2C
  FFF06C34  03                nop
  FFF06C35  03                nop
  FFF06C36  03                nop
  FFF06C37  03                nop
  FFF06C38  F13842            bclr    #0, 42h[r3].b
  FFF06C3B  F2300253          bset    #0, 5302h[r3].b
  FFF06C3F  F23A0802          bclr    #2, 208h[r3].b
  FFF06C43  7FA8              setpsw  i
  FFF06C45  6701              rtsd    #1
