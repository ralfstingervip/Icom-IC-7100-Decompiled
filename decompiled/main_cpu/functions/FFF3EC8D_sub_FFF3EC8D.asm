; ============================================================================
; Function: sub_FFF3EC8D
; Address:  0xFFF3EC8D - 0xFFF3ED23 (size=150 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3EED3 (sub_FFF3EED3) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF0E49F (sub_FFF0E49F) [Code_Near_Call]
;   -> 0xFFF0E4D1 (sub_FFF0E4D1) [Code_Near_Call]
;   -> 0xFFF0E55D (sub_FFF0E55D) [Code_Near_Call]
; ============================================================================

sub_FFF3EC8D:
  ; XREF IN: 0xFFF3EED3(Code_Near_Call)
  FFF3EC8D  6E67              pushm   r6-r7
  FFF3EC8F  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF3EC95  B7CD              movu.b  1Fh[r4], r5
  FFF3EC97  6607              mov.l   #0, r7
  FFF3EC99  6105              cmp     #0, r5
  FFF3EC9B  3A8300            beq.w   loc_FFF3ED1E  ; XREF OUT: 0xFFF3ED1E:loc_FFF3ED1E
  FFF3EC9E  FB42AED50000      mov.l   #byte_D5AE, r4  ; XREF OUT: 0x0000D5AE:byte_D5AE
  FFF3ECA4  5845              movu.b  [r4], r5
  FFF3ECA6  FB42BFD30000      mov.l   #byte_D3BF, r4  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF3ECAC  6105              cmp     #0, r5
  FFF3ECAE  17                beq.s   loc_FFF3ECB5  ; XREF OUT: 0xFFF3ECB5:loc_FFF3ECB5
  FFF3ECAF  FB42E3D30000      mov.l   #byte_D3E3, r4  ; XREF OUT: 0x0000D3E3:byte_D3E3
loc_FFF3ECB5:
  ; XREF IN: 0xFFF3ECAE(Code_Near_Jump)
  FFF3ECB5  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3ECBB  F457              btst    #7, [r5].b
  FFF3ECBD  2161              bne.b   loc_FFF3ED1E  ; XREF OUT: 0xFFF3ED1E:loc_FFF3ED1E
  FFF3ECBF  B141              movu.b  4[r4], r1
  FFF3ECC1  64F1              and     #0Fh, r1
  FFF3ECC3  05DCF7FC          bsr.a   sub_FFF0E49F  ; XREF OUT: 0xFFF0E49F:sub_FFF0E49F
  FFF3ECC7  FB52C1D50000      mov.l   #byte_D5C1, r5  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF3ECCD  EF16              mov.l   r1, r6
  FFF3ECCF  B151              movu.b  4[r5], r1
  FFF3ECD1  63A6              mul     #0Ah, r6
  FFF3ECD3  64F1              and     #0Fh, r1
  FFF3ECD5  05CAF7FC          bsr.a   sub_FFF0E49F  ; XREF OUT: 0xFFF0E49F:sub_FFF0E49F
  FFF3ECD9  4B16              add     r1, r6
  FFF3ECDB  FB3256CBF9FF      mov.l   #unk_FFF9CB56, r3  ; XREF OUT: 0xFFF9CB56:unk_FFF9CB56
  FFF3ECE1  FEC635            movu.b  [r6, r3], r5
  FFF3ECE4  6105              cmp     #0, r5
  FFF3ECE6  2038              beq.b   loc_FFF3ED1E  ; XREF OUT: 0xFFF3ED1E:loc_FFF3ED1E
  FFF3ECE8  FB32CFC00000      mov.l   #byte_C0CF, r3  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3ECEE  B8B4              movu.w  4[r3], r4
  FFF3ECF0  6115              cmp     #1, r5
  FFF3ECF2  15                beq.s   loc_FFF3ECF7  ; XREF OUT: 0xFFF3ECF7:loc_FFF3ECF7
  FFF3ECF3  FC0746            neg     r4, r6
  FFF3ECF6  0B                bra.s   loc_FFF3ECF9  ; XREF OUT: 0xFFF3ECF9:loc_FFF3ECF9
loc_FFF3ECF7:
  ; XREF IN: 0xFFF3ECF2(Code_Near_Jump)
  FFF3ECF7  EF46              mov.l   r4, r6
loc_FFF3ECF9:
  ; XREF IN: 0xFFF3ECF6(Code_Near_Jump)
  FFF3ECF9  DF66              mov.w   r6, r6
  FFF3ECFB  6106              cmp     #0, r6
  FFF3ECFD  2021              beq.b   loc_FFF3ED1E  ; XREF OUT: 0xFFF3ED1E:loc_FFF3ED1E
  FFF3ECFF  FB12C1D50000      mov.l   #byte_D5C1, r1  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF3ED05  EF17              mov.l   r1, r7
  FFF3ED07  EF62              mov.l   r6, r2
  FFF3ED09  6613              mov.l   #1, r3
  FFF3ED0B  05C6F7FC          bsr.a   sub_FFF0E4D1  ; XREF OUT: 0xFFF0E4D1:sub_FFF0E4D1
  FFF3ED0F  6106              cmp     #0, r6
  FFF3ED11  FCDB28            scge.l  r2
  FFF3ED14  6603              mov.l   #0, r3
  FFF3ED16  EF71              mov.l   r7, r1
  FFF3ED18  0545F8FC          bsr.a   sub_FFF0E55D  ; XREF OUT: 0xFFF0E55D:sub_FFF0E55D
  FFF3ED1C  6617              mov.l   #1, r7
loc_FFF3ED1E:
  ; XREF IN: 0xFFF3EC9B(Code_Near_Jump), 0xFFF3ECBD(Code_Near_Jump), 0xFFF3ECE6(Code_Near_Jump), 0xFFF3ECFD(Code_Near_Jump)
  FFF3ED1E  EF71              mov.l   r7, r1
  FFF3ED20  3F6702            rtsd    #8, r6-r7
