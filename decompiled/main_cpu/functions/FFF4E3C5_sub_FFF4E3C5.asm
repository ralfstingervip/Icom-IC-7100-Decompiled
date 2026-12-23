; ============================================================================
; Function: sub_FFF4E3C5
; Address:  0xFFF4E3C5 - 0xFFF4E488 (size=195 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF06F71 (sub_FFF06F67) [Code_Near_Call]
;   <- 0xFFF0A4FA (sub_FFF0A4CF) [Code_Near_Call]
;   <- 0xFFF0B945 (sub_FFF0B941) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF24D3D (sub_FFF24D3D) [Code_Near_Call]
; ============================================================================

sub_FFF4E3C5:
  ; XREF IN: 0xFFF06F71(Code_Near_Call), 0xFFF0A4FA(Code_Near_Call), 0xFFF0B945(Code_Near_Call)
  FFF4E3C5  6040              sub     #4, sp
  FFF4E3C7  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF4E3CD  F80400            mov.b   #0, 4+var_4[sp]
  FFF4E3D0  F457              btst    #7, [r5].b
  FFF4E3D2  3B9100            bne.w   loc_FFF4E463  ; XREF OUT: 0xFFF4E463:loc_FFF4E463
  FFF4E3D5  FB52ADD50000      mov.l   #byte_D5AD, r5  ; XREF OUT: 0x0000D5AD:byte_D5AD
  FFF4E3DB  5855              movu.b  [r5], r5
  FFF4E3DD  FB42BFD30000      mov.l   #byte_D3BF, r4  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF4E3E3  751524            mul     #24h, r5 ; '$'
  FFF4E3E6  4B54              add     r5, r4
  FFF4E3E8  B145              movu.b  4[r4], r5
  FFF4E3EA  64F5              and     #0Fh, r5
  FFF4E3EC  6185              cmp     #8, r5
  FFF4E3EE  2175              bne.b   loc_FFF4E463  ; XREF OUT: 0xFFF4E463:loc_FFF4E463
  FFF4E3F0  F00F              bclr    #7, [sp].b
  FFF4E3F2  FB52E1E90000      mov.l   #byte_E9E1, r5  ; XREF OUT: 0x0000E9E1:byte_E9E1
  FFF4E3F8  F454              btst    #4, [r5].b
  FFF4E3FA  FCDB32            scgeu.l r3
  FFF4E3FD  FB22E2E90000      mov.l   #byte_E9E2, r2  ; XREF OUT: 0x0000E9E2:byte_E9E2
  FFF4E403  FB5218D60000      mov.l   #byte_D618, r5  ; XREF OUT: 0x0000D618:byte_D618
  FFF4E409  7C03              btst    #0, r3
  FFF4E40B  FCF802            bmgeu   #6, [sp].b
  FFF4E40E  F427              btst    #7, [r2].b
  FFF4E410  FCDB42            scgeu.l r4
  FFF4E413  F456              btst    #6, [r5].b
  FFF4E415  FCDB12            scgeu.l r1
  FFF4E418  5714              or      r1, r4
  FFF4E41A  5343              and     r4, r3
  FFF4E41C  7C03              btst    #0, r3
  FFF4E41E  FCF002            bmgeu   #4, [sp].b
  FFF4E421  F424              btst    #4, [r2].b
  FFF4E423  FCEC02            bmgeu   #3, [sp].b
  FFF4E426  F425              btst    #5, [r2].b
  FFF4E428  FCE802            bmgeu   #2, [sp].b
  FFF4E42B  FB32E3E90000      mov.l   #byte_E9E3, r3  ; XREF OUT: 0x0000E9E3:byte_E9E3
  FFF4E431  F431              btst    #1, [r3].b
  FFF4E433  FCE402            bmgeu   #1, [sp].b
  FFF4E436  050769FD          bsr.a   sub_FFF24D3D  ; XREF OUT: 0xFFF24D3D:sub_FFF24D3D
  FFF4E43A  6101              cmp     #0, r1
  FFF4E43C  13                beq.s   loc_FFF4E43F  ; XREF OUT: 0xFFF4E43F:loc_FFF4E43F
  FFF4E43D  F000              bset    #0, [sp].b
loc_FFF4E43F:
  ; XREF IN: 0xFFF4E43C(Code_Near_Jump)
  FFF4E43F  FB5218D60000      mov.l   #byte_D618, r5  ; XREF OUT: 0x0000D618:byte_D618
  FFF4E445  F450              btst    #0, [r5].b
  FFF4E447  2115              bne.b   loc_FFF4E45C  ; XREF OUT: 0xFFF4E45C:loc_FFF4E45C
  FFF4E449  F451              btst    #1, [r5].b
  FFF4E44B  FCDB42            scgeu.l r4
  FFF4E44E  7C04              btst    #0, r4
  FFF4E450  FCFC52            bmgeu   #7, [r5].b
  FFF4E453  7C04              btst    #0, r4
  FFF4E455  FCF402            bmgeu   #5, [sp].b
  FFF4E458  F050              bset    #0, [r5].b
  FFF4E45A  2E2A              bra.b   loc_FFF4E484  ; XREF OUT: 0xFFF4E484:loc_FFF4E484
loc_FFF4E45C:
  ; XREF IN: 0xFFF4E447(Code_Near_Jump)
  FFF4E45C  F457              btst    #7, [r5].b
  FFF4E45E  FCF402            bmgeu   #5, [sp].b
  FFF4E461  2E23              bra.b   loc_FFF4E484  ; XREF OUT: 0xFFF4E484:loc_FFF4E484
loc_FFF4E463:
  ; XREF IN: 0xFFF4E3D2(Code_Near_Jump), 0xFFF4E3EE(Code_Near_Jump)
  FFF4E463  FB4218D60000      mov.l   #byte_D618, r4  ; XREF OUT: 0x0000D618:byte_D618
  FFF4E469  F440              btst    #0, [r4].b
  FFF4E46B  2014              beq.b   loc_FFF4E47F  ; XREF OUT: 0xFFF4E47F:loc_FFF4E47F
  FFF4E46D  F447              btst    #7, [r4].b
  FFF4E46F  FCDB52            scgeu.l r5
  FFF4E472  7C05              btst    #0, r5
  FFF4E474  FCE442            bmgeu   #1, [r4].b
  FFF4E477  7C05              btst    #0, r5
  FFF4E479  FCF402            bmgeu   #5, [sp].b
  FFF4E47C  F048              bclr    #0, [r4].b
  FFF4E47E  0E                bra.s   loc_FFF4E484  ; XREF OUT: 0xFFF4E484:loc_FFF4E484
loc_FFF4E47F:
  ; XREF IN: 0xFFF4E46B(Code_Near_Jump)
  FFF4E47F  F441              btst    #1, [r4].b
  FFF4E481  FCF402            bmgeu   #5, [sp].b
loc_FFF4E484:
  ; XREF IN: 0xFFF4E45A(Code_Near_Jump), 0xFFF4E461(Code_Near_Jump), 0xFFF4E47E(Code_Near_Jump)
  FFF4E484  5801              movu.b  4+var_4[sp], r1
  FFF4E486  6701              rtsd    #1
