; ============================================================================
; Function: sub_FFF70822
; Address:  0xFFF70822 - 0xFFF708E5 (size=195 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF7128A (sub_FFF71245) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF7095B (sub_FFF7095B) [Code_Near_Call]
;   -> 0xFFF70245 (sub_FFF70245) [Code_Near_Call]
; ============================================================================

sub_FFF70822:
  ; XREF IN: 0xFFF7128A(Code_Near_Call)
  FFF70822  6E67              pushm   r6-r7
  FFF70824  6040              sub     #4, sp
  FFF70826  FB3E000008        mov.l   #SYSTEM_BASE, r3  ; XREF OUT: 0x00080000:SYSTEM_BASE
  FFF7082B  A93D              mov.l   14h[r3], r5
  FFF7082D  FB72B02B0100      mov.l   #byte_12BB0, r7  ; XREF OUT: 0x00012BB0:byte_12BB0
  FFF70833  7B75              bclr    #17h, r5
  FFF70835  FBF28ED2F9FF      mov.l   #unk_FFF9D28E, r15  ; XREF OUT: 0xFFF9D28E:unk_FFF9D28E
  FFF7083B  A13D              mov.l   r5, 14h[r3]
  FFF7083D  FA34808287        mov.b   #-79h, 8280h[r3]
  FFF70842  F87401            mov.b   #1, [r7]
  FFF70845  FB6E408208        mov.l   #SCI0_BASE, r6  ; XREF OUT: 0x00088240:SCI0_BASE
  FFF7084A  3C62F0            mov.b   #-10h, 2[r6]
  FFF7084D  F56504            btst    #5, 4[r6].b
  FFF70850  11                beq.s   loc_FFF70859  ; XREF OUT: 0xFFF70859:loc_FFF70859
  FFF70851  F16D04            bclr    #5, 4[r6].b
loc_FFF70854:
  ; XREF IN: 0xFFF70857(Code_Near_Jump)
  FFF70854  F56504            btst    #5, 4[r6].b
  FFF70857  21FD              bne.b   loc_FFF70854  ; XREF OUT: 0xFFF70854:loc_FFF70854
loc_FFF70859:
  ; XREF IN: 0xFFF70850(Code_Near_Jump)
  FFF70859  F56404            btst    #4, 4[r6].b
  FFF7085C  11                beq.s   loc_FFF70865  ; XREF OUT: 0xFFF70865:loc_FFF70865
  FFF7085D  F16C04            bclr    #4, 4[r6].b
loc_FFF70860:
  ; XREF IN: 0xFFF70863(Code_Near_Jump)
  FFF70860  F56404            btst    #4, 4[r6].b
  FFF70863  21FD              bne.b   loc_FFF70860  ; XREF OUT: 0xFFF70860:loc_FFF70860
loc_FFF70865:
  ; XREF IN: 0xFFF7085C(Code_Near_Jump)
  FFF70865  F56304            btst    #3, 4[r6].b
  FFF70868  11                beq.s   loc_FFF70871  ; XREF OUT: 0xFFF70871:loc_FFF70871
  FFF70869  F16B04            bclr    #3, 4[r6].b
loc_FFF7086C:
  ; XREF IN: 0xFFF7086F(Code_Near_Jump)
  FFF7086C  F56304            btst    #3, 4[r6].b
  FFF7086F  21FD              bne.b   loc_FFF7086C  ; XREF OUT: 0xFFF7086C:loc_FFF7086C
loc_FFF70871:
  ; XREF IN: 0xFFF70868(Code_Near_Jump)
  FFF70871  3C63FF            mov.b   #-1, 3[r6]
loc_FFF70874:
  ; XREF IN: 0xFFF708D3(Code_Near_Jump)
  FFF70874  5F11              movu.w  r1, r1
  FFF70876  6101              cmp     #0, r1
  FFF70878  2142              bne.b   loc_FFF708BA  ; XREF OUT: 0xFFF708BA:loc_FFF708BA
  FFF7087A  39E100            bsr.w   sub_FFF7095B  ; XREF OUT: 0xFFF7095B:sub_FFF7095B
loc_FFF7087D:
  ; XREF IN: 0xFFF70880(Code_Near_Jump)
  FFF7087D  F56604            btst    #6, 4[r6].b
  FFF70880  20FD              beq.b   loc_FFF7087D  ; XREF OUT: 0xFFF7087D:loc_FFF7087D
  FFF70882  B16C              movu.b  5[r6], r4
  FFF70884  3C63FF            mov.b   #-1, 3[r6]
  FFF70887  800C              mov.b   r4, 4+var_3[sp]
  FFF70889  FBF28ED2F9FF      mov.l   #unk_FFF9D28E, r15  ; XREF OUT: 0xFFF9D28E:unk_FFF9D28E
  FFF7088F  FEC4F5            movu.b  [r4, r15], r5
  FFF70892  800D              mov.b   r5, 4+var_3[sp]
loc_FFF70894:
  ; XREF IN: 0xFFF70897(Code_Near_Jump)
  FFF70894  F56604            btst    #6, 4[r6].b
  FFF70897  20FD              beq.b   loc_FFF70894  ; XREF OUT: 0xFFF70894:loc_FFF70894
  FFF70899  FB5E007008        mov.l   #ICU_IR_BASE, r5  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF7089E  F158D7            bclr    #0, 0D7h[r5].b
  FFF708A1  B16C              movu.b  5[r6], r4
  FFF708A3  C304              mov.b   r4, 4+var_4[sp]
  FFF708A5  FEC4F5            movu.b  [r4, r15], r5
  FFF708A8  C305              mov.b   r5, 4+var_4[sp]
  FFF708AA  3C6200            mov.b   #0, 2[r6]
  FFF708AD  F87400            mov.b   #0, [r7]
  FFF708B0  06C401            cmp     [sp].uw, r1
  FFF708B3  2122              bne.b   loc_FFF708D5  ; XREF OUT: 0xFFF708D5:loc_FFF708D5
  FFF708B5  6601              mov.l   #0, r1
  FFF708B7  3F6703            rtsd    #0Ch, r6-r7
loc_FFF708BA:
  ; XREF IN: 0xFFF70878(Code_Near_Jump), 0xFFF708BD(Code_Near_Jump)
  FFF708BA  F56604            btst    #6, 4[r6].b
  FFF708BD  20FD              beq.b   loc_FFF708BA  ; XREF OUT: 0xFFF708BA:loc_FFF708BA
  FFF708BF  C16205            mov.b   5[r6], [r2]
  FFF708C2  3C63FF            mov.b   #-1, 3[r6]
  FFF708C5  5825              movu.b  [r2], r5
  FFF708C7  6011              sub     #1, r1
  FFF708C9  FEC5F4            movu.b  [r5, r15], r4
  FFF708CC  FD2024            mov.b   r4, [r2+]
  FFF708CF  CB348182          mov.b   r4, 8281h[r3]
  FFF708D3  2EA1              bra.b   loc_FFF70874  ; XREF OUT: 0xFFF70874:loc_FFF70874
loc_FFF708D5:
  ; XREF IN: 0xFFF708B3(Code_Near_Jump)
  FFF708D5  FB12004E64C0      mov.l   #-3F9BB200h, r1
  FFF708DB  056AF9FF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF708DF  FB16FD            mov.l   #-3, r1
  FFF708E2  3F6703            rtsd    #0Ch, r6-r7
