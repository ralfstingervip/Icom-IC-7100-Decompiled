; ============================================================================
; Function: sub_FFF13F93
; Address:  0xFFF13F93 - 0xFFF14059 (size=198 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF14304 (sub_FFF14302) [Code_Near_Jump]
;   <- 0xFFF14347 (sub_FFF14307) [Code_Near_Call]
;   <- 0xFFF2D4C0 (sub_FFF2D46A) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF3F6B0 (sub_FFF3F6B0) [Code_Near_Call]
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Call]
;   -> 0xFFF0E697 (sub_FFF0E697) [Code_Near_Call]
;   -> 0xFFF14059 (sub_FFF14059) [Code_Near_Call]
;   -> 0xFFF3F752 (sub_FFF3F752) [Code_Near_Call]
; ============================================================================

sub_FFF13F93:
  ; XREF IN: 0xFFF14304(Code_Near_Jump), 0xFFF14347(Code_Near_Call), 0xFFF2D4C0(Code_Near_Call)
  FFF13F93  6E67              pushm   r6-r7
  FFF13F95  6040              sub     #4, sp
  FFF13F97  5B17              movu.b  r1, r7
  FFF13F99  0517B702          bsr.a   sub_FFF3F6B0  ; XREF OUT: 0xFFF3F6B0:sub_FFF3F6B0
  FFF13F9D  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF13FA3  B3C9              movu.b  0Fh[r4], r1
  FFF13FA5  64F1              and     #0Fh, r1
  FFF13FA7  05D2A4FF          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF13FAB  6141              cmp     #4, r1
  FFF13FAD  14                beq.s   loc_FFF13FB1  ; XREF OUT: 0xFFF13FB1:loc_FFF13FB1
  FFF13FAE  6151              cmp     #5, r1
  FFF13FB0  18                bne.s   loc_FFF13FB8  ; XREF OUT: 0xFFF13FB8:loc_FFF13FB8
loc_FFF13FB1:
  ; XREF IN: 0xFFF13FAD(Code_Near_Jump)
  FFF13FB1  05E6A6FF          bsr.a   sub_FFF0E697  ; XREF OUT: 0xFFF0E697:sub_FFF0E697
  FFF13FB5  6111              cmp     #1, r1
  FFF13FB7  1E                bne.s   loc_FFF13FBD  ; XREF OUT: 0xFFF13FBD:loc_FFF13FBD
loc_FFF13FB8:
  ; XREF IN: 0xFFF13FB0(Code_Near_Jump)
  FFF13FB8  6606              mov.l   #0, r6
  FFF13FBA  389A00            bra.w   loc_FFF14054  ; XREF OUT: 0xFFF14054:loc_FFF14054
loc_FFF13FBD:
  ; XREF IN: 0xFFF13FB7(Code_Near_Jump)
  FFF13FBD  EF71              mov.l   r7, r1
  FFF13FBF  399A00            bsr.w   sub_FFF14059  ; XREF OUT: 0xFFF14059:sub_FFF14059
  FFF13FC2  711600            add     #0, r1, r6
  FFF13FC5  3A8F00            beq.w   loc_FFF14054  ; XREF OUT: 0xFFF14054:loc_FFF14054
  FFF13FC8  6107              cmp     #0, r7
  FFF13FCA  3B8A00            bne.w   loc_FFF14054  ; XREF OUT: 0xFFF14054:loc_FFF14054
  FFF13FCD  FB52998D0000      mov.l   #byte_8D99, r5  ; XREF OUT: 0x00008D99:byte_8D99
  FFF13FD3  FB422C050000      mov.l   #byte_52C, r4  ; XREF OUT: 0x0000052C:byte_52C
  FFF13FD9  E345              mov.l   r5, [r4]
  FFF13FDB  FB42958D0000      mov.l   #byte_8D95, r4  ; XREF OUT: 0x00008D95:byte_8D95
  FFF13FE1  F84400            mov.b   #0, [r4]
  FFF13FE4  5853              movu.b  [r5], r3
  FFF13FE6  FB52978D0000      mov.l   #byte_8D97, r5  ; XREF OUT: 0x00008D97:byte_8D97
  FFF13FEC  C353              mov.b   r3, [r5]
  FFF13FEE  FB22F8D50000      mov.l   #byte_D5F8, r2  ; XREF OUT: 0x0000D5F8:byte_D5F8
  FFF13FF4  FB12B18D0000      mov.l   #byte_8DB1, r1  ; XREF OUT: 0x00008DB1:byte_8DB1
  FFF13FFA  6673              mov.l   #7, r3
  FFF13FFC  7F8F              smovf
  FFF13FFE  FB52988D0000      mov.l   #byte_8D98, r5  ; XREF OUT: 0x00008D98:byte_8D98
  FFF14004  C050              mov.b   [r5], 4+var_4[sp]
  FFF14006  F007              bset    #7, [sp].b
  FFF14008  F006              bset    #6, [sp].b
  FFF1400A  F00D              bclr    #5, [sp].b
  FFF1400C  C005              mov.b   4+var_4[sp], [r5]
  FFF1400E  FB52E8D50000      mov.l   #byte_D5E8, r5  ; XREF OUT: 0x0000D5E8:byte_D5E8
  FFF14014  FB22C82C0000      mov.l   #byte_2CC8, r2  ; XREF OUT: 0x00002CC8:byte_2CC8
  FFF1401A  5851              movu.b  [r5], r1
  FFF1401C  F82564            mov.w   #64h, [r2] ; 'd'
  FFF1401F  0533B702          bsr.a   sub_FFF3F752  ; XREF OUT: 0xFFF3F752:sub_FFF3F752
  FFF14023  FB52BAC20000      mov.l   #byte_C2BA, r5  ; XREF OUT: 0x0000C2BA:byte_C2BA
  FFF14029  FEC154            movu.b  [r1, r5], r4
  FFF1402C  FB325486F9FF      mov.l   #unk_FFF98654, r3  ; XREF OUT: 0xFFF98654:unk_FFF98654
  FFF14032  FB22C82C0000      mov.l   #byte_2CC8, r2  ; XREF OUT: 0x00002CC8:byte_2CC8
  FFF14038  FEC435            movu.b  [r4, r3], r5
  FFF1403B  5C24              movu.w  [r2], r4
  FFF1403D  4B54              add     r5, r4
  FFF1403F  FB522BDA0000      mov.l   #byte_DA2B, r5  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF14045  3CD200            mov.b   #0, 12h[r5]
  FFF14048  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF1404E  D324              mov.w   r4, [r2]
  FFF14050  F054              bset    #4, [r5].b
  FFF14052  F056              bset    #6, [r5].b
loc_FFF14054:
  ; XREF IN: 0xFFF13FBA(Code_Near_Jump), 0xFFF13FC5(Code_Near_Jump), 0xFFF13FCA(Code_Near_Jump)
  FFF14054  EF61              mov.l   r6, r1
  FFF14056  3F6703            rtsd    #0Ch, r6-r7
