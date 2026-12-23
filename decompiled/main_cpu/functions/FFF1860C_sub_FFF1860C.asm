; ============================================================================
; Function: sub_FFF1860C
; Address:  0xFFF1860C - 0xFFF18649 (size=61 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF22E07 (sub_FFF22E6C) [Code_Near_Call]
;   <- 0xFFF413BD (sub_FFF41339) [Code_Near_Call]
;   <- 0xFFF414B6 (sub_FFF41339) [Code_Near_Call]
;   <- 0xFFF689D2 (sub_FFF68976) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0E4BE (sub_FFF0E4BE) [Code_Near_Call]
; ============================================================================

sub_FFF1860C:
  ; XREF IN: 0xFFF22E07(Code_Near_Call), 0xFFF413BD(Code_Near_Call), 0xFFF414B6(Code_Near_Call), 0xFFF689D2(Code_Near_Call)
  FFF1860C  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF18612  B3D9              movu.b  0Fh[r5], r1
  FFF18614  64F1              and     #0Fh, r1
  FFF18616  05A85EFF          bsr.a   sub_FFF0E4BE  ; XREF OUT: 0xFFF0E4BE:sub_FFF0E4BE
  FFF1861A  6603              mov.l   #0, r3
  FFF1861C  6101              cmp     #0, r1
  FFF1861E  2010              beq.b   loc_FFF1862E  ; XREF OUT: 0xFFF1862E:loc_FFF1862E
  FFF18620  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF18626  F55710            btst    #7, 10h[r5].b
  FFF18629  FCDB52            scgeu.l r5
  FFF1862C  EF53              mov.l   r5, r3
loc_FFF1862E:
  ; XREF IN: 0xFFF1861E(Code_Near_Jump)
  FFF1862E  FB221AC30000      mov.l   #byte_C31A, r2  ; XREF OUT: 0x0000C31A:byte_C31A
  FFF18634  5B33              movu.b  r3, r3
  FFF18636  FEC325            movu.b  [r3, r2], r5
  FFF18639  FB4282AEF9FF      mov.l   #unk_FFF9AE82, r4  ; XREF OUT: 0xFFF9AE82:unk_FFF9AE82
  FFF1863F  4B54              add     r5, r4
  FFF18641  F447              btst    #7, [r4].b
  FFF18643  FCDB52            scgeu.l r5
  FFF18646  EF51              mov.l   r5, r1
  FFF18648  02                rts
