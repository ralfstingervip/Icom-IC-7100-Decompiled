; ============================================================================
; Function: sub_FFF52F1B
; Address:  0xFFF52F1B - 0xFFF52FAB (size=144 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF52FEA (isr_vec_240) [Code_Near_Call]
;   <- 0xFFF5302E (isr_vec_236) [Code_Near_Call]
; ============================================================================

sub_FFF52F1B:
  ; XREF IN: 0xFFF52FEA(Code_Near_Call), 0xFFF5302E(Code_Near_Call)
  FFF52F1B  6E67              pushm   r6-r7
  FFF52F1D  EF26              mov.l   r2, r6
  FFF52F1F  EF42              mov.l   r4, r2
  FFF52F21  A88C              mov.l   arg_0[sp], r4
  FFF52F23  EF3F              mov.l   r3, r15
  FFF52F25  5845              movu.b  [r4], r5
  FFF52F27  EF17              mov.l   r1, r7
  FFF52F29  6105              cmp     #0, r5
  FFF52F2B  12                beq.s   loc_FFF52F35  ; XREF OUT: 0xFFF52F35:loc_FFF52F35
  FFF52F2C  F84400            mov.b   #0, [r4]
  FFF52F2F  3C7311            mov.b   #11h, 3[r7]
  FFF52F32  3F6702            rtsd    #8, r6-r7
loc_FFF52F35:
  ; XREF IN: 0xFFF52F2B(Code_Near_Jump)
  FFF52F35  A904              mov.l   arg_4[sp], r4
  FFF52F37  5845              movu.b  [r4], r5
  FFF52F39  6105              cmp     #0, r5
  FFF52F3B  12                beq.s   loc_FFF52F45  ; XREF OUT: 0xFFF52F45:loc_FFF52F45
  FFF52F3C  F84400            mov.b   #0, [r4]
  FFF52F3F  3C7313            mov.b   #13h, 3[r7]
  FFF52F42  3F6702            rtsd    #8, r6-r7
loc_FFF52F45:
  ; XREF IN: 0xFFF52F3B(Code_Near_Jump)
  FFF52F45  ECF5              mov.l   [r15], r5
  FFF52F47  6601              mov.l   #0, r1
  FFF52F49  6105              cmp     #0, r5
  FFF52F4B  2037              beq.b   loc_FFF52F82  ; XREF OUT: 0xFFF52F82:loc_FFF52F82
  FFF52F4D  5B22              movu.b  r2, r2
  FFF52F4F  7552FD            cmp     #-3, r2
  FFF52F52  210F              bne.b   loc_FFF52F61  ; XREF OUT: 0xFFF52F61:loc_FFF52F61
  FFF52F54  ECF3              mov.l   [r15], r3
  FFF52F56  7164FF            add     #-1, r6, r4
  FFF52F59  FEC345            movu.b  [r3, r4], r5
  FFF52F5C  7555FD            cmp     #-3, r5
  FFF52F5F  200E              beq.b   loc_FFF52F6D  ; XREF OUT: 0xFFF52F6D:loc_FFF52F6D
loc_FFF52F61:
  ; XREF IN: 0xFFF52F52(Code_Near_Jump)
  FFF52F61  6102              cmp     #0, r2
  FFF52F63  2111              bne.b   loc_FFF52F74  ; XREF OUT: 0xFFF52F74:loc_FFF52F74
  FFF52F65  ECF5              mov.l   [r15], r5
  FFF52F67  FEC564            movu.b  [r5, r6], r4
  FFF52F6A  6104              cmp     #0, r4
  FFF52F6C  18                bne.s   loc_FFF52F74  ; XREF OUT: 0xFFF52F74:loc_FFF52F74
loc_FFF52F6D:
  ; XREF IN: 0xFFF52F5F(Code_Near_Jump)
  FFF52F6D  6611              mov.l   #1, r1
  FFF52F6F  F8F600            mov.l   #0, [r15]
  FFF52F72  2E12              bra.b   loc_FFF52F84  ; XREF OUT: 0xFFF52F84:loc_FFF52F84
loc_FFF52F74:
  ; XREF IN: 0xFFF52F63(Code_Near_Jump), 0xFFF52F6C(Code_Near_Jump)
  FFF52F74  ECF4              mov.l   [r15], r4
  FFF52F76  FEC465            movu.b  [r4, r6], r5
  FFF52F79  80FD              mov.b   r5, 3[r7]
  FFF52F7B  ECF5              mov.l   [r15], r5
  FFF52F7D  6215              add     #1, r5
  FFF52F7F  E3F5              mov.l   r5, [r15]
  FFF52F81  0B                bra.s   loc_FFF52F84  ; XREF OUT: 0xFFF52F84:loc_FFF52F84
loc_FFF52F82:
  ; XREF IN: 0xFFF52F4B(Code_Near_Jump)
  FFF52F82  6611              mov.l   #1, r1
loc_FFF52F84:
  ; XREF IN: 0xFFF52F72(Code_Near_Jump), 0xFFF52F81(Code_Near_Jump)
  FFF52F84  6101              cmp     #0, r1
  FFF52F86  2022              beq.b   loc_FFF52FA8  ; XREF OUT: 0xFFF52FA8:loc_FFF52FA8
  FFF52F88  F17F02            bclr    #7, 2[r7].b
  FFF52F8B  FB4E007008        mov.l   #ICU_IR_BASE, r4  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF52F90  7707688208        cmp     #88268h, r7
  FFF52F95  210C              bne.b   loc_FFF52FA1  ; XREF OUT: 0xFFF52FA1:loc_FFF52FA1
  FFF52F97  F148EC            bclr    #0, 0ECh[r4].b
  FFF52F9A  F24C1D02          bclr    #4, 21Dh[r4].b
  FFF52F9E  3F6702            rtsd    #8, r6-r7
loc_FFF52FA1:
  ; XREF IN: 0xFFF52F95(Code_Near_Jump)
  FFF52FA1  F148F0            bclr    #0, 0F0h[r4].b
  FFF52FA4  F2481E02          bclr    #0, 21Eh[r4].b
loc_FFF52FA8:
  ; XREF IN: 0xFFF52F86(Code_Near_Jump)
  FFF52FA8  3F6702            rtsd    #8, r6-r7
