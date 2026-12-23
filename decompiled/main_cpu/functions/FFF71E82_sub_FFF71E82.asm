; ============================================================================
; Function: sub_FFF71E82
; Address:  0xFFF71E82 - 0xFFF71EE5 (size=99 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF71EF5 (sub_FFF71EE5) [Code_Near_Call]
;   <- 0xFFF7316C (sub_FFF730B0) [Code_Near_Call]
; ============================================================================

sub_FFF71E82:
  ; XREF IN: 0xFFF71EF5(Code_Near_Call), 0xFFF7316C(Code_Near_Call)
  FFF71E82  7EA6              push.l  r6
  FFF71E84  B125              movu.b  4[r2], r5
  FFF71E86  592F05            movu.b  5[r2], r15
  FFF71E89  EF56              mov.l   r5, r6
  FFF71E8B  64F6              and     #0Fh, r6
  FFF71E8D  064821            add     [r2].w, r1
  FFF71E90  4B3F              add     r3, r15
  FFF71E92  982C              mov.w   2[r2], r4
  FFF71E94  6126              cmp     #2, r6
  FFF71E96  2A14              bgt.b   loc_FFF71EAA  ; XREF OUT: 0xFFF71EAA:loc_FFF71EAA
  FFF71E98  6106              cmp     #0, r6
  FFF71E9A  203F              beq.b   loc_FFF71ED9  ; XREF OUT: 0xFFF71ED9:loc_FFF71ED9
loc_FFF71E9C:
  ; XREF IN: 0xFFF71EA8(Code_Near_Jump)
  FFF71E9C  6104              cmp     #0, r4
  FFF71E9E  2B3B              ble.b   loc_FFF71ED9  ; XREF OUT: 0xFFF71ED9:loc_FFF71ED9
  FFF71EA0  FD3815            movu.b  [r1+], r5
  FFF71EA3  6014              sub     #1, r4
  FFF71EA5  FD20F5            mov.b   r5, [r15+]
  FFF71EA8  2EF4              bra.b   loc_FFF71E9C  ; XREF OUT: 0xFFF71E9C:loc_FFF71E9C
loc_FFF71EAA:
  ; XREF IN: 0xFFF71E96(Code_Near_Jump)
  FFF71EAA  6014              sub     #1, r4
  FFF71EAC  EF12              mov.l   r1, r2
  FFF71EAE  4B41              add     r4, r1
  FFF71EB0  6603              mov.l   #0, r3
  FFF71EB2  0F                bra.s   loc_FFF71EB9  ; XREF OUT: 0xFFF71EB9:loc_FFF71EB9
loc_FFF71EB3:
  ; XREF IN: 0xFFF71EBB(Code_Near_Jump)
  FFF71EB3  6C83              shll    #8, r3
  FFF71EB5  4813              add     [r1], r3
  FFF71EB7  6011              sub     #1, r1
loc_FFF71EB9:
  ; XREF IN: 0xFFF71EB2(Code_Near_Jump)
  FFF71EB9  4721              cmp     r2, r1
  FFF71EBB  22F8              bgeu.b  loc_FFF71EB3  ; XREF OUT: 0xFFF71EB3:loc_FFF71EB3
  FFF71EBD  7C45              btst    #4, r5
  FFF71EBF  2012              beq.b   loc_FFF71ED1  ; XREF OUT: 0xFFF71ED1:loc_FFF71ED1
  FFF71EC1  6146              cmp     #4, r6
  FFF71EC3  1C                bne.s   loc_FFF71EC7  ; XREF OUT: 0xFFF71EC7:loc_FFF71EC7
  FFF71EC4  ECF5              mov.l   [r15], r5
  FFF71EC6  0B                bra.s   loc_FFF71EC9  ; XREF OUT: 0xFFF71EC9:loc_FFF71EC9
loc_FFF71EC7:
  ; XREF IN: 0xFFF71EC3(Code_Near_Jump)
  FFF71EC7  5CF5              movu.w  [r15], r5
loc_FFF71EC9:
  ; XREF IN: 0xFFF71EC6(Code_Near_Jump)
  FFF71EC9  6105              cmp     #0, r5
  FFF71ECB  16                beq.s   loc_FFF71ED1  ; XREF OUT: 0xFFF71ED1:loc_FFF71ED1
  FFF71ECC  6103              cmp     #0, r3
  FFF71ECE  2110              bne.b   loc_FFF71EDE  ; XREF OUT: 0xFFF71EDE:loc_FFF71EDE
  FFF71ED0  09                bra.s   loc_FFF71ED9  ; XREF OUT: 0xFFF71ED9:loc_FFF71ED9
loc_FFF71ED1:
  ; XREF IN: 0xFFF71EBF(Code_Near_Jump), 0xFFF71ECB(Code_Near_Jump)
  FFF71ED1  6146              cmp     #4, r6
  FFF71ED3  1C                bne.s   loc_FFF71ED7  ; XREF OUT: 0xFFF71ED7:loc_FFF71ED7
  FFF71ED4  E3F3              mov.l   r3, [r15]
  FFF71ED6  0B                bra.s   loc_FFF71ED9  ; XREF OUT: 0xFFF71ED9:loc_FFF71ED9
loc_FFF71ED7:
  ; XREF IN: 0xFFF71ED3(Code_Near_Jump)
  FFF71ED7  D3F3              mov.w   r3, [r15]
loc_FFF71ED9:
  ; XREF IN: 0xFFF71E9A(Code_Near_Jump), 0xFFF71E9E(Code_Near_Jump), 0xFFF71ED0(Code_Near_Jump), 0xFFF71ED6(Code_Near_Jump)
  FFF71ED9  6601              mov.l   #0, r1
  FFF71EDB  3F6601            rtsd    #4, r6-r6
loc_FFF71EDE:
  ; XREF IN: 0xFFF71ECE(Code_Near_Jump)
  FFF71EDE  FB1AFDB9          mov.l   #-4603h, r1
  FFF71EE2  3F6601            rtsd    #4, r6-r6
