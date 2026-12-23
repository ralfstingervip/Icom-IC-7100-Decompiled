; ============================================================================
; Function: sub_FFF52E06
; Address:  0xFFF52E06 - 0xFFF52E56 (size=80 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF503BE (sub_FFF503AE) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF52E75 (sub_FFF52E75) [Code_Near_Call]
; ============================================================================

sub_FFF52E06:
  ; XREF IN: 0xFFF503BE(Code_Near_Call)
  FFF52E06  6040              sub     #4, sp
  FFF52E08  E301              mov.l   r1, 4+var_4[sp]
  FFF52E0A  C301              mov.b   r1, 4+var_4[sp]
  FFF52E0C  7FB8              clrpsw  i
loc_FFF52E0E:
  ; XREF IN: 0xFFF52E13(Code_Near_Jump)
  FFF52E0E  FD6A05            mvfc    psw, r5
  FFF52E11  7D05              btst    #10h, r5
  FFF52E13  21FB              bne.b   loc_FFF52E0E  ; XREF OUT: 0xFFF52E0E:loc_FFF52E0E
  FFF52E15  396000            bsr.w   sub_FFF52E75  ; XREF OUT: 0xFFF52E75:sub_FFF52E75
  FFF52E18  6101              cmp     #0, r1
  FFF52E1A  2017              beq.b   loc_FFF52E31  ; XREF OUT: 0xFFF52E31:loc_FFF52E31
  FFF52E1C  5805              movu.b  4+var_4[sp], r5
  FFF52E1E  FB4260EB0000      mov.l   #byte_EB60, r4  ; XREF OUT: 0x0000EB60:byte_EB60
  FFF52E24  6105              cmp     #0, r5
  FFF52E26  16                beq.s   loc_FFF52E2C  ; XREF OUT: 0xFFF52E2C:loc_FFF52E2C
  FFF52E27  F84401            mov.b   #1, [r4]
  FFF52E2A  2E28              bra.b   loc_FFF52E52  ; XREF OUT: 0xFFF52E52:loc_FFF52E52
loc_FFF52E2C:
  ; XREF IN: 0xFFF52E26(Code_Near_Jump)
  FFF52E2C  3C4101            mov.b   #1, 1[r4]
  FFF52E2F  2E23              bra.b   loc_FFF52E52  ; XREF OUT: 0xFFF52E52:loc_FFF52E52
loc_FFF52E31:
  ; XREF IN: 0xFFF52E1A(Code_Near_Jump)
  FFF52E31  FB3E688208        mov.l   #SCI5_BASE, r3  ; XREF OUT: 0x00088268:SCI5_BASE
  FFF52E36  FB5E007008        mov.l   #ICU_IR_BASE, r5  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF52E3B  F13F02            bclr    #7, 2[r3].b
  FFF52E3E  F158EC            bclr    #0, 0ECh[r5].b
  FFF52E41  F25C1D02          bclr    #4, 21Dh[r5].b
  FFF52E45  5805              movu.b  4+var_4[sp], r5
  FFF52E47  754411            mov.l   #11h, r4
  FFF52E4A  6105              cmp     #0, r5
  FFF52E4C  1C                bne.s   loc_FFF52E50  ; XREF OUT: 0xFFF52E50:loc_FFF52E50
  FFF52E4D  754413            mov.l   #13h, r4
loc_FFF52E50:
  ; XREF IN: 0xFFF52E4C(Code_Near_Jump)
  FFF52E50  80BC              mov.b   r4, 3[r3]
loc_FFF52E52:
  ; XREF IN: 0xFFF52E2A(Code_Near_Jump), 0xFFF52E2F(Code_Near_Jump)
  FFF52E52  7FA8              setpsw  i
  FFF52E54  6701              rtsd    #1
