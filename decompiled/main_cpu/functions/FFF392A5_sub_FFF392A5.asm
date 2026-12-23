; ============================================================================
; Function: sub_FFF392A5
; Address:  0xFFF392A5 - 0xFFF39314 (size=111 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1B7C0 (sub_FFF1B771) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF39293 (sub_FFF39293) [Code_Near_Call]
; ============================================================================

sub_FFF392A5:
  ; XREF IN: 0xFFF1B7C0(Code_Near_Call)
  FFF392A5  39EEFF            bsr.w   sub_FFF39293  ; XREF OUT: 0xFFF39293:sub_FFF39293
  FFF392A8  FB420FD90000      mov.l   #byte_D90F, r4  ; XREF OUT: 0x0000D90F:byte_D90F
  FFF392AE  F84401            mov.b   #1, [r4]
  FFF392B1  6605              mov.l   #0, r5
  FFF392B3  FB420ED90000      mov.l   #byte_D90E, r4  ; XREF OUT: 0x0000D90E:byte_D90E
  FFF392B9  C345              mov.b   r5, [r4]
  FFF392BB  FB4210D90000      mov.l   #byte_D910, r4  ; XREF OUT: 0x0000D910:byte_D910
  FFF392C1  C345              mov.b   r5, [r4]
  FFF392C3  FB4211D90000      mov.l   #byte_D911, r4  ; XREF OUT: 0x0000D911:byte_D911
  FFF392C9  C345              mov.b   r5, [r4]
  FFF392CB  FB3E007008        mov.l   #ICU_IR_BASE, r3  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF392D0  F23F0902          bclr    #7, 209h[r3].b
  FFF392D4  F2380F53          bclr    #0, 530Fh[r3].b
  FFF392D8  5A352F03          movu.b  32Fh[r3], r5
  FFF392DC  7625F800          and     #0F8h, r5
  FFF392E0  CB352F03          mov.b   r5, 32Fh[r3]
  FFF392E4  5A352F53          movu.b  532Fh[r3], r5
  FFF392E8  7625F300          and     #0F3h, r5
  FFF392EC  7825              bset    #2, r5
  FFF392EE  CB352F53          mov.b   r5, 532Fh[r3]
  FFF392F2  FB5E06C008        mov.l   #byte_8C006, r5  ; XREF OUT: 0x0008C006:byte_8C006
  FFF392F7  F15560            bset    #5, 60h[r5].b
loc_FFF392FA:
  ; XREF IN: 0xFFF392FD(Code_Near_Jump)
  FFF392FA  F55560            btst    #5, 60h[r5].b
  FFF392FD  20FD              beq.b   loc_FFF392FA  ; XREF OUT: 0xFFF392FA:loc_FFF392FA
  FFF392FF  03                nop
  FFF39300  03                nop
  FFF39301  03                nop
  FFF39302  03                nop
  FFF39303  FB4241DA0000      mov.l   #byte_DA41, r4  ; XREF OUT: 0x0000DA41:byte_DA41
  FFF39309  F1384F            bclr    #0, 4Fh[r3].b
  FFF3930C  F2300F53          bset    #0, 530Fh[r3].b
  FFF39310  F8447D            mov.b   #7Dh, [r4] ; '}'
  FFF39313  02                rts
