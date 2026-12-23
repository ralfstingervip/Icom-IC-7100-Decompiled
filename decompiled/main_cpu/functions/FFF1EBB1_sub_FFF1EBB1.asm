; ============================================================================
; Function: sub_FFF1EBB1
; Address:  0xFFF1EBB1 - 0xFFF1EC0A (size=89 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1DF24 (sub_FFF1DECF) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF1EC0A (sub_FFF1EC0A) [Code_Near_Call]
;   -> 0xFFF1D881 (sub_FFF1D881) [Code_Near_Call]
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Call]
; ============================================================================

sub_FFF1EBB1:
  ; XREF IN: 0xFFF1DF24(Code_Near_Call)
  FFF1EBB1  6E67              pushm   r6-r7
  FFF1EBB3  FB42FCAA0000      mov.l   #byte_AAFC, r4  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF1EBB9  F447              btst    #7, [r4].b
  FFF1EBBB  204C              beq.b   loc_FFF1EC07  ; XREF OUT: 0xFFF1EC07:loc_FFF1EC07
  FFF1EBBD  FB725C060000      mov.l   #byte_65C, r7  ; XREF OUT: 0x0000065C:byte_65C
  FFF1EBC3  5871              movu.b  [r7], r1
  FFF1EBC5  6606              mov.l   #0, r6
  FFF1EBC7  394300            bsr.w   sub_FFF1EC0A  ; XREF OUT: 0xFFF1EC0A:sub_FFF1EC0A
  FFF1EBCA  6101              cmp     #0, r1
  FFF1EBCC  201E              beq.b   loc_FFF1EBEA  ; XREF OUT: 0xFFF1EBEA:loc_FFF1EBEA
  FFF1EBCE  B37D              movu.b  0Dh[r7], r5
  FFF1EBD0  6105              cmp     #0, r5
  FFF1EBD2  2018              beq.b   loc_FFF1EBEA  ; XREF OUT: 0xFFF1EBEA:loc_FFF1EBEA
  FFF1EBD4  A8F2              mov.l   8[r7], r2
  FFF1EBD6  6102              cmp     #0, r2
  FFF1EBD8  2014              beq.b   loc_FFF1EBEC  ; XREF OUT: 0xFFF1EBEC:loc_FFF1EBEC
  FFF1EBDA  FB322BDA0000      mov.l   #byte_DA2B, r3  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF1EBE0  B0B3              movu.b  2[r3], r3
  FFF1EBE2  457301            cmp     1[r7], r3
  FFF1EBE5  2907              blt.b   loc_FFF1EBEC  ; XREF OUT: 0xFFF1EBEC:loc_FFF1EBEC
  FFF1EBE7  EF26              mov.l   r2, r6
  FFF1EBE9  0B                bra.s   loc_FFF1EBEC  ; XREF OUT: 0xFFF1EBEC:loc_FFF1EBEC
loc_FFF1EBEA:
  ; XREF IN: 0xFFF1EBCC(Code_Near_Jump), 0xFFF1EBD2(Code_Near_Jump)
  FFF1EBEA  A87E              mov.l   4[r7], r6
loc_FFF1EBEC:
  ; XREF IN: 0xFFF1EBD8(Code_Near_Jump), 0xFFF1EBE5(Code_Near_Jump), 0xFFF1EBE9(Code_Near_Jump)
  FFF1EBEC  6106              cmp     #0, r6
  FFF1EBEE  2019              beq.b   loc_FFF1EC07  ; XREF OUT: 0xFFF1EC07:loc_FFF1EC07
  FFF1EBF0  5875              movu.b  [r7], r5
  FFF1EBF2  FB42FCAA0000      mov.l   #byte_AAFC, r4  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF1EBF8  F04F              bclr    #7, [r4].b
  FFF1EBFA  7555FF            cmp     #-1, r5
  FFF1EBFD  1C                bne.s   loc_FFF1EC01  ; XREF OUT: 0xFFF1EC01:loc_FFF1EC01
  FFF1EBFE  3983EC            bsr.w   sub_FFF1D881  ; XREF OUT: 0xFFF1D881:sub_FFF1D881
loc_FFF1EC01:
  ; XREF IN: 0xFFF1EBFD(Code_Near_Jump)
  FFF1EC01  7F16              jsr     r6
  FFF1EC03  05CD6FFE          bsr.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
loc_FFF1EC07:
  ; XREF IN: 0xFFF1EBBB(Code_Near_Jump), 0xFFF1EBEE(Code_Near_Jump)
  FFF1EC07  3F6702            rtsd    #8, r6-r7
