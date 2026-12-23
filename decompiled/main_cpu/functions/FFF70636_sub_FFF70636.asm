; ============================================================================
; Function: sub_FFF70636
; Address:  0xFFF70636 - 0xFFF706AD (size=119 bytes, chunks=1)
; Callers (10):
;   <- 0xFFF70441 (sub_FFF703EC) [Code_Near_Call]
;   <- 0xFFF7046E (sub_FFF703EC) [Code_Near_Call]
;   <- 0xFFF706BB (sub_FFF706AD) [Code_Near_Call]
;   <- 0xFFF70FED (sub_FFF70FBB) [Code_Near_Call]
;   <- 0xFFF7100E (sub_FFF70FBB) [Code_Near_Call]
;   <- 0xFFF7102E (sub_FFF70FBB) [Code_Near_Call]
;   <- 0xFFF71098 (sub_FFF71066) [Code_Near_Call]
;   <- 0xFFF710B9 (sub_FFF71066) [Code_Near_Call]
;   <- 0xFFF710D9 (sub_FFF71066) [Code_Near_Call]
;   <- 0xFFF71616 (sub_FFF71609) [Code_Near_Call]
; ============================================================================

sub_FFF70636:
  ; XREF IN: 0xFFF70441(Code_Near_Call), 0xFFF7046E(Code_Near_Call), 0xFFF706BB(Code_Near_Call), 0xFFF70FED(Code_Near_Call), 0xFFF7100E(Code_Near_Call), 0xFFF7102E(Code_Near_Call), 0xFFF71098(Code_Near_Call), 0xFFF710B9(Code_Near_Call), ... (+2)
  FFF70636  7EA6              push.l  r6
  FFF70638  FB62B02B0100      mov.l   #byte_12BB0, r6  ; XREF OUT: 0x00012BB0:byte_12BB0
  FFF7063E  5F11              movu.w  r1, r1
  FFF70640  F86401            mov.b   #1, [r6]
  FFF70643  FB3E408208        mov.l   #SCI0_BASE, r3  ; XREF OUT: 0x00088240:SCI0_BASE
  FFF70648  3C32F0            mov.b   #-10h, 2[r3]
  FFF7064B  F53504            btst    #5, 4[r3].b
  FFF7064E  11                beq.s   loc_FFF70657  ; XREF OUT: 0xFFF70657:loc_FFF70657
  FFF7064F  F13D04            bclr    #5, 4[r3].b
loc_FFF70652:
  ; XREF IN: 0xFFF70655(Code_Near_Jump)
  FFF70652  F53504            btst    #5, 4[r3].b
  FFF70655  21FD              bne.b   loc_FFF70652  ; XREF OUT: 0xFFF70652:loc_FFF70652
loc_FFF70657:
  ; XREF IN: 0xFFF7064E(Code_Near_Jump)
  FFF70657  F53404            btst    #4, 4[r3].b
  FFF7065A  11                beq.s   loc_FFF70663  ; XREF OUT: 0xFFF70663:loc_FFF70663
  FFF7065B  F13C04            bclr    #4, 4[r3].b
loc_FFF7065E:
  ; XREF IN: 0xFFF70661(Code_Near_Jump)
  FFF7065E  F53404            btst    #4, 4[r3].b
  FFF70661  21FD              bne.b   loc_FFF7065E  ; XREF OUT: 0xFFF7065E:loc_FFF7065E
loc_FFF70663:
  ; XREF IN: 0xFFF7065A(Code_Near_Jump)
  FFF70663  F53304            btst    #3, 4[r3].b
  FFF70666  11                beq.s   loc_FFF7066F  ; XREF OUT: 0xFFF7066F:loc_FFF7066F
  FFF70667  F13B04            bclr    #3, 4[r3].b
loc_FFF7066A:
  ; XREF IN: 0xFFF7066D(Code_Near_Jump)
  FFF7066A  F53304            btst    #3, 4[r3].b
  FFF7066D  21FD              bne.b   loc_FFF7066A  ; XREF OUT: 0xFFF7066A:loc_FFF7066A
loc_FFF7066F:
  ; XREF IN: 0xFFF70666(Code_Near_Jump)
  FFF7066F  FB4E007008        mov.l   #ICU_IR_BASE, r4  ; XREF OUT: 0x00087000:ICU_IR_BASE
loc_FFF70674:
  ; XREF IN: 0xFFF7067A(Code_Near_Jump)
  FFF70674  F540D8            btst    #0, 0D8h[r4].b
  FFF70677  FCDB52            scgeu.l r5
  FFF7067A  20FA              beq.b   loc_FFF70674  ; XREF OUT: 0xFFF70674:loc_FFF70674
  FFF7067C  3C33FF            mov.b   #-1, 3[r3]
loc_FFF7067F:
  ; XREF IN: 0xFFF70682(Code_Near_Jump), 0xFFF706A1(Code_Near_Jump)
  FFF7067F  F53604            btst    #6, 4[r3].b
  FFF70682  20FD              beq.b   loc_FFF7067F  ; XREF OUT: 0xFFF7067F:loc_FFF7067F
  FFF70684  C13205            mov.b   5[r3], [r2]
  FFF70687  6111              cmp     #1, r1
  FFF70689  14                beq.s   loc_FFF7068D  ; XREF OUT: 0xFFF7068D:loc_FFF7068D
  FFF7068A  3C33FF            mov.b   #-1, 3[r3]
loc_FFF7068D:
  ; XREF IN: 0xFFF70689(Code_Near_Jump)
  FFF7068D  5824              movu.b  [r2], r4
  FFF7068F  FBF28ED2F9FF      mov.l   #unk_FFF9D28E, r15  ; XREF OUT: 0xFFF9D28E:unk_FFF9D28E
  FFF70695  FEC4F5            movu.b  [r4, r15], r5
  FFF70698  6011              sub     #1, r1
  FFF7069A  5F11              movu.w  r1, r1
  FFF7069C  FD2025            mov.b   r5, [r2+]
  FFF7069F  6101              cmp     #0, r1
  FFF706A1  21DE              bne.b   loc_FFF7067F  ; XREF OUT: 0xFFF7067F:loc_FFF7067F
  FFF706A3  6601              mov.l   #0, r1
  FFF706A5  3C3200            mov.b   #0, 2[r3]
  FFF706A8  C361              mov.b   r1, [r6]
  FFF706AA  3F6601            rtsd    #4, r6-r6
