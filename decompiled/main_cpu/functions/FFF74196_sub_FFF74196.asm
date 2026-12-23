; ============================================================================
; Function: sub_FFF74196
; Address:  0xFFF74196 - 0xFFF7420A (size=116 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF77733 (sub_FFF77733) [Code_Near_Call]
;   -> 0xFFF7248E (sub_FFF7248E) [Code_Near_Call]
;   -> 0xFFF77628 (sub_FFF77628) [Code_Near_Call]
; ============================================================================

sub_FFF74196:
  ; XREF IN: 0xFFF87DD0(Data_Offset)
  FFF74196  6E69              pushm   r6-r9
  FFF74198  ED181E            mov.l   78h[r1], r8
  FFF7419B  EF29              mov.l   r2, r9
  FFF7419D  ED820B            mov.l   2Ch[r8], r2
  FFF741A0  6613              mov.l   #1, r3
  FFF741A2  EF94              mov.l   r9, r4
  FFF741A4  EF17              mov.l   r1, r7
  FFF741A6  058D3500          bsr.a   sub_FFF77733  ; XREF OUT: 0xFFF77733:sub_FFF77733
  FFF741AA  6101              cmp     #0, r1
  FFF741AC  2052              beq.b   loc_FFF741FE  ; XREF OUT: 0xFFF741FE:loc_FFF741FE
  FFF741AE  EC96              mov.l   [r9], r6
  FFF741B0  6106              cmp     #0, r6
  FFF741B2  2051              beq.b   loc_FFF74203  ; XREF OUT: 0xFFF74203:loc_FFF74203
  FFF741B4  EC71              mov.l   [r7], r1
  FFF741B6  39D8E2            bsr.w   sub_FFF7248E  ; XREF OUT: 0xFFF7248E:sub_FFF7248E
  FFF741B9  B86C              movu.w  2[r6], r4
  FFF741BB  6101              cmp     #0, r1
  FFF741BD  2113              bne.b   loc_FFF741D0  ; XREF OUT: 0xFFF741D0:loc_FFF741D0
  FFF741BF  7884              bset    #8, r4
  FFF741C1  906C              mov.w   r4, 2[r6]
  FFF741C3  6632              mov.l   #3, r2
  FFF741C5  EF61              mov.l   r6, r1
  FFF741C7  05613400          bsr.a   sub_FFF77628  ; XREF OUT: 0xFFF77628:sub_FFF77628
  FFF741CB  F89600            mov.l   #0, [r9]
  FFF741CE  2E35              bra.b   loc_FFF74203  ; XREF OUT: 0xFFF74203:loc_FFF74203
loc_FFF741D0:
  ; XREF IN: 0xFFF741BD(Code_Near_Jump)
  FFF741D0  7844              bset    #4, r4
  FFF741D2  906C              mov.w   r4, 2[r6]
  FFF741D4  6604              mov.l   #0, r4
  FFF741D6  A16C              mov.l   r4, 14h[r6]
  FFF741D8  E5861906          mov.l   64h[r8], 18h[r6]
  FFF741DC  E5861A07          mov.l   68h[r8], 1Ch[r6]
  FFF741E0  711518            add     #18h, r1, r5
  FFF741E3  E5861B08          mov.l   6Ch[r8], 20h[r6]
  FFF741E7  3E6910            mov.l   #10h, 24h[r6]
  FFF741EA  F86402            mov.b   #2, [r6]
  FFF741ED  F96A01FF01        mov.l   #1FFh, 4[r6]
  FFF741F2  A365              mov.l   r5, 30h[r6]
  FFF741F4  A094              mov.l   r4, 8[r1]
  FFF741F6  A09C              mov.l   r4, 0Ch[r1]
  FFF741F8  A114              mov.l   r4, 10h[r1]
  FFF741FA  A11C              mov.l   r4, 14h[r1]
  FFF741FC  A3E1              mov.l   r1, 38h[r6]
loc_FFF741FE:
  ; XREF IN: 0xFFF741AC(Code_Near_Jump)
  FFF741FE  6601              mov.l   #0, r1
  FFF74200  3F6904            rtsd    #10h, r6-r9
loc_FFF74203:
  ; XREF IN: 0xFFF741B2(Code_Near_Jump), 0xFFF741CE(Code_Near_Jump)
  FFF74203  FB1AF7B9          mov.l   #-4609h, r1
  FFF74207  3F6904            rtsd    #10h, r6-r9
