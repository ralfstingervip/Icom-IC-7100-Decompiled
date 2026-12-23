; ============================================================================
; Function: sub_FFF444B6
; Address:  0xFFF444B6 - 0xFFF44540 (size=138 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF44396 (sub_FFF44368) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF11A7B (sub_FFF11A7B) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9EDF4: '        '
; ============================================================================

sub_FFF444B6:
  ; XREF IN: 0xFFF44396(Code_Near_Call)
  FFF444B6  6040              sub     #4, sp
  FFF444B8  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF444BE  594579            movu.b  79h[r4], r5
  FFF444C1  6105              cmp     #0, r5
  FFF444C3  207B              beq.b   loc_FFF4453E  ; XREF OUT: 0xFFF4453E:loc_FFF4453E
  FFF444C5  5805              movu.b  4+var_4[sp], r5
  FFF444C7  FB22F4EDF9FF      mov.l   #asc_FFF9EDF4, r2; "        "  ; XREF OUT: 0xFFF9EDF4:asc_FFF9EDF4
  FFF444CD  75253F            and     #3Fh, r5 ; '?'
  FFF444D0  C305              mov.b   r5, 4+var_4[sp]
  FFF444D2  F00D              bclr    #5, [sp].b
  FFF444D4  FB12F4E90000      mov.l   #byte_E9F4, r1  ; XREF OUT: 0x0000E9F4:byte_E9F4
  FFF444DA  6683              mov.l   #8, r3
  FFF444DC  051F7103          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF444E0  6101              cmp     #0, r1
  FFF444E2  2054              beq.b   loc_FFF44536  ; XREF OUT: 0xFFF44536:loc_FFF44536
  FFF444E4  FB2210EA0000      mov.l   #byte_EA10, r2  ; XREF OUT: 0x0000EA10:byte_EA10
  FFF444EA  FB1222EA0000      mov.l   #byte_EA22, r1  ; XREF OUT: 0x0000EA22:byte_EA22
  FFF444F0  6683              mov.l   #8, r3
  FFF444F2  05097103          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF444F6  6101              cmp     #0, r1
  FFF444F8  2119              bne.b   loc_FFF44511  ; XREF OUT: 0xFFF44511:loc_FFF44511
  FFF444FA  FB22F4EDF9FF      mov.l   #asc_FFF9EDF4, r2; "        "  ; XREF OUT: 0xFFF9EDF4:asc_FFF9EDF4
  FFF44500  FB1222EA0000      mov.l   #byte_EA22, r1  ; XREF OUT: 0x0000EA22:byte_EA22
  FFF44506  6683              mov.l   #8, r3
  FFF44508  05F37003          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4450C  6101              cmp     #0, r1
  FFF4450E  13                beq.s   loc_FFF44511  ; XREF OUT: 0xFFF44511:loc_FFF44511
  FFF4450F  F005              bset    #5, [sp].b
loc_FFF44511:
  ; XREF IN: 0xFFF444F8(Code_Near_Jump), 0xFFF4450E(Code_Near_Jump)
  FFF44511  FB42E4E90000      mov.l   #byte_E9E4, r4  ; XREF OUT: 0x0000E9E4:byte_E9E4
  FFF44517  5845              movu.b  [r4], r5
  FFF44519  6475              and     #7, r5
  FFF4451B  6115              cmp     #1, r5
  FFF4451D  210D              bne.b   loc_FFF4452A  ; XREF OUT: 0xFFF4452A:loc_FFF4452A
  FFF4451F  5804              movu.b  4+var_4[sp], r4
  FFF44521  75243F            and     #3Fh, r4 ; '?'
  FFF44524  7864              bset    #6, r4
  FFF44526  C304              mov.b   r4, 4+var_4[sp]
  FFF44528  2E0E              bra.b   loc_FFF44536  ; XREF OUT: 0xFFF44536:loc_FFF44536
loc_FFF4452A:
  ; XREF IN: 0xFFF4451D(Code_Near_Jump)
  FFF4452A  6125              cmp     #2, r5
  FFF4452C  1A                bne.s   loc_FFF44536  ; XREF OUT: 0xFFF44536:loc_FFF44536
  FFF4452D  5805              movu.b  4+var_4[sp], r5
  FFF4452F  75253F            and     #3Fh, r5 ; '?'
  FFF44532  7875              bset    #7, r5
  FFF44534  C305              mov.b   r5, 4+var_4[sp]
loc_FFF44536:
  ; XREF IN: 0xFFF444E2(Code_Near_Jump), 0xFFF44528(Code_Near_Jump), 0xFFF4452C(Code_Near_Jump)
  FFF44536  EF02              mov.l   sp, r2
  FFF44538  6651              mov.l   #5, r1
  FFF4453A  0541D5FC          bsr.a   sub_FFF11A7B  ; XREF OUT: 0xFFF11A7B:sub_FFF11A7B
loc_FFF4453E:
  ; XREF IN: 0xFFF444C3(Code_Near_Jump)
  FFF4453E  6701              rtsd    #1
