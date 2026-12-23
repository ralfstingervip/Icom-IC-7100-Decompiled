; ============================================================================
; Function: sub_FFF05600
; Address:  0xFFF05600 - 0xFFF05691 (size=145 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0D581 (sub_FFF0D4F9) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF29C74 (sub_FFF29C74) [Code_Near_Call]
;   -> 0xFFF29B93 (sub_FFF29B93) [Code_Near_Call]
;   -> 0xFFF0546D (sub_FFF0546D) [Code_Near_Call]
;   -> 0xFFF054E1 (sub_FFF054E1) [Code_Near_Call]
;   -> 0xFFF05483 (sub_FFF05483) [Code_Near_Call]
;   -> 0xFFF05499 (sub_FFF05499) [Code_Near_Call]
; ============================================================================

sub_FFF05600:
  ; XREF IN: 0xFFF0D581(Code_Near_Call)
  FFF05600  6E6D              pushm   r6-r13
  FFF05602  6040              sub     #4, sp
  FFF05604  FB521AAF0000      mov.l   #byte_AF1A, r5  ; XREF OUT: 0x0000AF1A:byte_AF1A
  FFF0560A  C301              mov.b   r1, 4+var_4[sp]
  FFF0560C  5B21              movu.b  r2, r1
  FFF0560E  F55002            btst    #0, 2[r5].b
  FFF05611  2075              beq.b   loc_FFF05686  ; XREF OUT: 0xFFF05686:loc_FFF05686
  FFF05613  7551FF            cmp     #-1, r1
  FFF05616  2011              beq.b   loc_FFF05627  ; XREF OUT: 0xFFF05627:loc_FFF05627
  FFF05618  055C4602          bsr.a   sub_FFF29C74  ; XREF OUT: 0xFFF29C74:sub_FFF29C74
  FFF0561C  6101              cmp     #0, r1
  FFF0561E  19                bne.s   loc_FFF05627  ; XREF OUT: 0xFFF05627:loc_FFF05627
  FFF0561F  05744502          bsr.a   sub_FFF29B93  ; XREF OUT: 0xFFF29B93:sub_FFF29B93
  FFF05623  6101              cmp     #0, r1
  FFF05625  2161              bne.b   loc_FFF05686  ; XREF OUT: 0xFFF05686:loc_FFF05686
loc_FFF05627:
  ; XREF IN: 0xFFF05616(Code_Near_Jump), 0xFFF0561E(Code_Near_Jump)
  FFF05627  6609              mov.l   #0, r9
  FFF05629  EF9C              mov.l   r9, r12
  FFF0562B  EF9B              mov.l   r9, r11
  FFF0562D  3940FE            bsr.w   sub_FFF0546D  ; XREF OUT: 0xFFF0546D:sub_FFF0546D
  FFF05630  664D              mov.l   #4, r13
  FFF05632  FBA252890000      mov.l   #byte_8952, r10  ; XREF OUT: 0x00008952:byte_8952
loc_FFF05638:
  ; XREF IN: 0xFFF05679(Code_Near_Jump)
  FFF05638  6638              mov.l   #3, r8
  FFF0563A  71A601            add     #1, r10, r6
  FFF0563D  EFB7              mov.l   r11, r7
loc_FFF0563F:
  ; XREF IN: 0xFFF0566D(Code_Near_Jump)
  FFF0563F  EC62              mov.l   [r6], r2
  FFF05641  A86B              mov.l   4[r6], r3
  FFF05643  6102              cmp     #0, r2
  FFF05645  1D                bne.s   loc_FFF0564A  ; XREF OUT: 0xFFF0564A:loc_FFF0564A
  FFF05646  6103              cmp     #0, r3
  FFF05648  201F              beq.b   loc_FFF05667  ; XREF OUT: 0xFFF05667:loc_FFF05667
loc_FFF0564A:
  ; XREF IN: 0xFFF05645(Code_Near_Jump)
  FFF0564A  EFC1              mov.l   r12, r1
  FFF0564C  3995FE            bsr.w   sub_FFF054E1  ; XREF OUT: 0xFFF054E1:sub_FFF054E1
  FFF0564F  6101              cmp     #0, r1
  FFF05651  2016              beq.b   loc_FFF05667  ; XREF OUT: 0xFFF05667:loc_FFF05667
  FFF05653  FB1252890000      mov.l   #byte_8952, r1  ; XREF OUT: 0x00008952:byte_8952
  FFF05659  4B71              add     r7, r1
  FFF0565B  FB227B75F9FF      mov.l   #unk_FFF9757B, r2  ; XREF OUT: 0xFFF9757B:unk_FFF9757B
  FFF05661  6693              mov.l   #9, r3
  FFF05663  7F8F              smovf
  FFF05665  6619              mov.l   #1, r9
loc_FFF05667:
  ; XREF IN: 0xFFF05648(Code_Near_Jump), 0xFFF05651(Code_Near_Jump)
  FFF05667  6297              add     #9, r7
  FFF05669  6296              add     #9, r6
  FFF0566B  6018              sub     #1, r8
  FFF0566D  21D2              bne.b   loc_FFF0563F  ; XREF OUT: 0xFFF0563F:loc_FFF0563F
  FFF0566F  621C              add     #1, r12
  FFF05671  71BB1B            add     #1Bh, r11, r11
  FFF05674  71AA1B            add     #1Bh, r10, r10
  FFF05677  601D              sub     #1, r13
  FFF05679  21BF              bne.b   loc_FFF05638  ; XREF OUT: 0xFFF05638:loc_FFF05638
  FFF0567B  6109              cmp     #0, r9
  FFF0567D  200F              beq.b   loc_FFF0568C  ; XREF OUT: 0xFFF0568C:loc_FFF0568C
  FFF0567F  3904FE            bsr.w   sub_FFF05483  ; XREF OUT: 0xFFF05483:sub_FFF05483
  FFF05682  F80401            mov.b   #1, 4+var_4[sp]
  FFF05685  0F                bra.s   loc_FFF0568C  ; XREF OUT: 0xFFF0568C:loc_FFF0568C
loc_FFF05686:
  ; XREF IN: 0xFFF05611(Code_Near_Jump), 0xFFF05625(Code_Near_Jump)
  FFF05686  3913FE            bsr.w   sub_FFF05499  ; XREF OUT: 0xFFF05499:sub_FFF05499
  FFF05689  39FAFD            bsr.w   sub_FFF05483  ; XREF OUT: 0xFFF05483:sub_FFF05483
loc_FFF0568C:
  ; XREF IN: 0xFFF0567D(Code_Near_Jump), 0xFFF05685(Code_Near_Jump)
  FFF0568C  5801              movu.b  4+var_4[sp], r1
  FFF0568E  3F6D09            rtsd    #24h, r6-r13
