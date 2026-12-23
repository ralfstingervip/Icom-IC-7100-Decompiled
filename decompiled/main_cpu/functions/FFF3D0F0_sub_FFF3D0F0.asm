; ============================================================================
; Function: sub_FFF3D0F0
; Address:  0xFFF3D0F0 - 0xFFF3D192 (size=162 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF083C6 (sub_FFF08385) [Code_Near_Call]
;   <- 0xFFF083F6 (sub_FFF083D1) [Code_Near_Call]
;   <- 0xFFF208A6 (sub_FFF2076D) [Code_Near_Call]
;   <- 0xFFF209EF (sub_FFF20979) [Code_Near_Call]
;   <- 0xFFF3D3A0 (sub_FFF3D39D) [Code_Near_Jump]
;   <- 0xFFF3D748 (sub_FFF3D6F5) [Code_Near_Call]
;   <- 0xFFF3DB06 (sub_FFF3DAA5) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF3D192 (sub_FFF3D192) [Code_Near_Call]
; ============================================================================

sub_FFF3D0F0:
  ; XREF IN: 0xFFF083C6(Code_Near_Call), 0xFFF083F6(Code_Near_Call), 0xFFF208A6(Code_Near_Call), 0xFFF209EF(Code_Near_Call), 0xFFF3D3A0(Code_Near_Jump), 0xFFF3D748(Code_Near_Call), 0xFFF3DB06(Code_Near_Call)
  FFF3D0F0  7EA6              push.l  r6
  FFF3D0F2  05B86400          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF3D0F6  FB62B2360000      mov.l   #byte_36B2, r6  ; XREF OUT: 0x000036B2:byte_36B2
  FFF3D0FC  6101              cmp     #0, r1
  FFF3D0FE  3B9100            bne.w   loc_FFF3D18F  ; XREF OUT: 0xFFF3D18F:loc_FFF3D18F
  FFF3D101  5865              movu.b  [r6], r5
  FFF3D103  6105              cmp     #0, r5
  FFF3D105  2156              bne.b   loc_FFF3D15B  ; XREF OUT: 0xFFF3D15B:loc_FFF3D15B
  FFF3D107  B06D              movu.b  1[r6], r5
  FFF3D109  6105              cmp     #0, r5
  FFF3D10B  2150              bne.b   loc_FFF3D15B  ; XREF OUT: 0xFFF3D15B:loc_FFF3D15B
  FFF3D10D  B0E5              movu.b  2[r6], r5
  FFF3D10F  6105              cmp     #0, r5
  FFF3D111  214A              bne.b   loc_FFF3D15B  ; XREF OUT: 0xFFF3D15B:loc_FFF3D15B
  FFF3D113  FB522C040000      mov.l   #byte_42C, r5  ; XREF OUT: 0x0000042C:byte_42C
  FFF3D119  F55002            btst    #0, 2[r5].b
  FFF3D11C  213F              bne.b   loc_FFF3D15B  ; XREF OUT: 0xFFF3D15B:loc_FFF3D15B
  FFF3D11E  596531            movu.b  31h[r6], r5
  FFF3D121  FB42E9C30000      mov.l   #byte_C3E9, r4  ; XREF OUT: 0x0000C3E9:byte_C3E9
  FFF3D127  C4462E            mov.b   [r4], 2Eh[r6]
  FFF3D12A  C5460230          mov.b   2[r4], 30h[r6]
  FFF3D12E  C546012F          mov.b   1[r4], 2Fh[r6]
  FFF3D132  C546032D          mov.b   3[r4], 2Dh[r6]
  FFF3D136  6105              cmp     #0, r5
  FFF3D138  12                beq.s   loc_FFF3D142  ; XREF OUT: 0xFFF3D142:loc_FFF3D142
  FFF3D139  596528            movu.b  28h[r6], r5
  FFF3D13C  6105              cmp     #0, r5
  FFF3D13E  210D              bne.b   loc_FFF3D14B  ; XREF OUT: 0xFFF3D14B:loc_FFF3D14B
  FFF3D140  2E0F              bra.b   loc_FFF3D14F  ; XREF OUT: 0xFFF3D14F:loc_FFF3D14F
loc_FFF3D142:
  ; XREF IN: 0xFFF3D138(Code_Near_Jump)
  FFF3D142  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3D148  F457              btst    #7, [r5].b
  FFF3D14A  15                beq.s   loc_FFF3D14F  ; XREF OUT: 0xFFF3D14F:loc_FFF3D14F
loc_FFF3D14B:
  ; XREF IN: 0xFFF3D13E(Code_Near_Jump)
  FFF3D14B  3C6101            mov.b   #1, 1[r6]
  FFF3D14E  0F                bra.s   loc_FFF3D155  ; XREF OUT: 0xFFF3D155:loc_FFF3D155
loc_FFF3D14F:
  ; XREF IN: 0xFFF3D140(Code_Near_Jump), 0xFFF3D14A(Code_Near_Jump)
  FFF3D14F  3C6102            mov.b   #2, 1[r6]
  FFF3D152  394000            bsr.w   sub_FFF3D192  ; XREF OUT: 0xFFF3D192:sub_FFF3D192
loc_FFF3D155:
  ; XREF IN: 0xFFF3D14E(Code_Near_Jump)
  FFF3D155  F9643100          mov.b   #0, 31h[r6]
  FFF3D159  2E36              bra.b   loc_FFF3D18F  ; XREF OUT: 0xFFF3D18F:loc_FFF3D18F
loc_FFF3D15B:
  ; XREF IN: 0xFFF3D105(Code_Near_Jump), 0xFFF3D10B(Code_Near_Jump), 0xFFF3D111(Code_Near_Jump), 0xFFF3D11C(Code_Near_Jump)
  FFF3D15B  FB42ADD50000      mov.l   #byte_D5AD, r4  ; XREF OUT: 0x0000D5AD:byte_D5AD
  FFF3D161  5844              movu.b  [r4], r4
  FFF3D163  FB52BFD30000      mov.l   #byte_D3BF, r5  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF3D169  751424            mul     #24h, r4 ; '$'
  FFF3D16C  4B45              add     r4, r5
  FFF3D16E  B154              movu.b  4[r5], r4
  FFF3D170  F55705            btst    #7, 5[r5].b
  FFF3D173  FCD16227          scgeu.b 27h[r6]
  FFF3D177  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3D17D  64F4              and     #0Fh, r4
  FFF3D17F  F457              btst    #7, [r5].b
  FFF3D181  FCD16228          scgeu.b 28h[r6]
  FFF3D185  C76426            mov.b   r4, 26h[r6]
  FFF3D188  F9643101          mov.b   #1, 31h[r6]
  FFF3D18C  3F6601            rtsd    #4, r6-r6
loc_FFF3D18F:
  ; XREF IN: 0xFFF3D0FE(Code_Near_Jump), 0xFFF3D159(Code_Near_Jump)
  FFF3D18F  3F6601            rtsd    #4, r6-r6
