; ============================================================================
; Function: sub_FFF25E09
; Address:  0xFFF25E09 - 0xFFF25E7C (size=115 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF26631 (sub_FFF2652E) [Code_Near_Call]
; ============================================================================

sub_FFF25E09:
  ; XREF IN: 0xFFF26631(Code_Near_Call)
  FFF25E09  6040              sub     #4, sp
  FFF25E0B  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF25E11  F456              btst    #6, [r5].b
  FFF25E13  200D              beq.b   loc_FFF25E20  ; XREF OUT: 0xFFF25E20:loc_FFF25E20
  FFF25E15  FB52F0B10000      mov.l   #byte_B1F0, r5  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF25E1B  F15051            bset    #0, 51h[r5].b
  FFF25E1E  6701              rtsd    #1
loc_FFF25E20:
  ; XREF IN: 0xFFF25E13(Code_Near_Jump)
  FFF25E20  FB22C0E9F9FF      mov.l   #unk_FFF9E9C0, r2  ; XREF OUT: 0xFFF9E9C0:unk_FFF9E9C0
  FFF25E26  EF01              mov.l   sp, r1
  FFF25E28  6633              mov.l   #3, r3
  FFF25E2A  7F8F              smovf
  FFF25E2C  FB42BFD30000      mov.l   #byte_D3BF, r4  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF25E32  B14D              movu.b  5[r4], r5
  FFF25E34  6DD5              shll    #1Dh, r5
  FFF25E36  69E5              shlr    #1Eh, r5
  FFF25E38  5B54              movu.b  r5, r4
  FFF25E3A  6104              cmp     #0, r4
  FFF25E3C  203E              beq.b   loc_FFF25E7A  ; XREF OUT: 0xFFF25E7A:loc_FFF25E7A
  FFF25E3E  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF25E44  F457              btst    #7, [r5].b
  FFF25E46  1D                bne.s   loc_FFF25E4B  ; XREF OUT: 0xFFF25E4B:loc_FFF25E4B
  FFF25E47  F456              btst    #6, [r5].b
  FFF25E49  2018              beq.b   loc_FFF25E61  ; XREF OUT: 0xFFF25E61:loc_FFF25E61
loc_FFF25E4B:
  ; XREF IN: 0xFFF25E46(Code_Near_Jump)
  FFF25E4B  FB32AFD50000      mov.l   #byte_D5AF, r3  ; XREF OUT: 0x0000D5AF:byte_D5AF
  FFF25E51  5835              movu.b  [r3], r5
  FFF25E53  6105              cmp     #0, r5
  FFF25E55  200C              beq.b   loc_FFF25E61  ; XREF OUT: 0xFFF25E61:loc_FFF25E61
  FFF25E57  FB52F9AE0000      mov.l   #byte_AEF9, r5  ; XREF OUT: 0x0000AEF9:byte_AEF9
  FFF25E5D  F457              btst    #7, [r5].b
  FFF25E5F  201B              beq.b   loc_FFF25E7A  ; XREF OUT: 0xFFF25E7A:loc_FFF25E7A
loc_FFF25E61:
  ; XREF IN: 0xFFF25E49(Code_Near_Jump), 0xFFF25E55(Code_Near_Jump)
  FFF25E61  FEC405            movu.b  [r4, sp], r5
  FFF25E64  FB32F0B10000      mov.l   #byte_B1F0, r3  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF25E6A  59343B            movu.b  3Bh[r3], r4
  FFF25E6D  6435              and     #3, r5
  FFF25E6F  7624E700          and     #0E7h, r4
  FFF25E73  6C35              shll    #3, r5
  FFF25E75  5754              or      r5, r4
  FFF25E77  C7343B            mov.b   r4, 3Bh[r3]
loc_FFF25E7A:
  ; XREF IN: 0xFFF25E3C(Code_Near_Jump), 0xFFF25E5F(Code_Near_Jump)
  FFF25E7A  6701              rtsd    #1
