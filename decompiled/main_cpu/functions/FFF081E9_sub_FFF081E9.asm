; ============================================================================
; Function: sub_FFF081E9
; Address:  0xFFF081E9 - 0xFFF08244 (size=91 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF1D6DD (sub_FFF1D6DD) [Code_Near_Call]
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF3EC46 (sub_FFF3EC46) [Code_Near_Call]
; ============================================================================

sub_FFF081E9:
  ; XREF IN: 0xFFF7D714(Data_Offset), 0xFFF7D724(Data_Offset)
  FFF081E9  6E68              pushm   r6-r8
  FFF081EB  FB52C3890000      mov.l   #byte_89C3, r5  ; XREF OUT: 0x000089C3:byte_89C3
  FFF081F1  FB82BED30000      mov.l   #byte_D3BE, r8  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF081F7  6626              mov.l   #2, r6
  FFF081F9  B0D7              movu.b  2[r5], r7
  FFF081FB  F487              btst    #7, [r8].b
  FFF081FD  2142              bne.b   loc_FFF0823F  ; XREF OUT: 0xFFF0823F:loc_FFF0823F
  FFF081FF  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF08205  F457              btst    #7, [r5].b
  FFF08207  2012              beq.b   loc_FFF08219  ; XREF OUT: 0xFFF08219:loc_FFF08219
  FFF08209  05D45401          bsr.a   sub_FFF1D6DD  ; XREF OUT: 0xFFF1D6DD:sub_FFF1D6DD
  FFF0820D  6151              cmp     #5, r1
  FFF0820F  1A                bne.s   loc_FFF08219  ; XREF OUT: 0xFFF08219:loc_FFF08219
  FFF08210  F486              btst    #6, [r8].b
  FFF08212  FCDB52            scgeu.l r5
  FFF08215  4775              cmp     r7, r5
  FFF08217  2128              bne.b   loc_FFF0823F  ; XREF OUT: 0xFFF0823F:loc_FFF0823F
loc_FFF08219:
  ; XREF IN: 0xFFF08207(Code_Near_Jump), 0xFFF0820F(Code_Near_Jump)
  FFF08219  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF0821F  5A45B105          movu.b  5B1h[r4], r5
  FFF08223  6105              cmp     #0, r5
  FFF08225  211A              bne.b   loc_FFF0823F  ; XREF OUT: 0xFFF0823F:loc_FFF0823F
  FFF08227  0583B303          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF0822B  6101              cmp     #0, r1
  FFF0822D  2112              bne.b   loc_FFF0823F  ; XREF OUT: 0xFFF0823F:loc_FFF0823F
  FFF0822F  EF71              mov.l   r7, r1
  FFF08231  05156A03          bsr.a   sub_FFF3EC46  ; XREF OUT: 0xFFF3EC46:sub_FFF3EC46
  FFF08235  F486              btst    #6, [r8].b
  FFF08237  FCDB52            scgeu.l r5
  FFF0823A  4775              cmp     r7, r5
  FFF0823C  1B                bne.s   loc_FFF0823F  ; XREF OUT: 0xFFF0823F:loc_FFF0823F
  FFF0823D  6606              mov.l   #0, r6
loc_FFF0823F:
  ; XREF IN: 0xFFF081FD(Code_Near_Jump), 0xFFF08217(Code_Near_Jump), 0xFFF08225(Code_Near_Jump), 0xFFF0822D(Code_Near_Jump), 0xFFF0823C(Code_Near_Jump)
  FFF0823F  EF61              mov.l   r6, r1
  FFF08241  3F6803            rtsd    #0Ch, r6-r8
