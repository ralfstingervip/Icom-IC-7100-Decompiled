; ============================================================================
; Function: sub_FFF6515E
; Address:  0xFFF6515E - 0xFFF651DE (size=128 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF64E12 (sub_FFF64DFE) [Code_Near_Call]
; ============================================================================

sub_FFF6515E:
  ; XREF IN: 0xFFF64E12(Code_Near_Call)
  FFF6515E  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF65164  F454              btst    #4, [r5].b
  FFF65166  FCDB52            scgeu.l r5
  FFF65169  715300            add     #0, r5, r3
  FFF6516C  205C              beq.b   loc_FFF651C8  ; XREF OUT: 0xFFF651C8:loc_FFF651C8
  FFF6516E  FB527EDA0000      mov.l   #byte_DA7E, r5  ; XREF OUT: 0x0000DA7E:byte_DA7E
  FFF65174  F455              btst    #5, [r5].b
  FFF65176  205F              beq.b   loc_FFF651D5  ; XREF OUT: 0xFFF651D5:loc_FFF651D5
  FFF65178  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF6517E  B1C5              movu.b  6[r4], r5
  FFF65180  6115              cmp     #1, r5
  FFF65182  212B              bne.b   loc_FFF651AD  ; XREF OUT: 0xFFF651AD:loc_FFF651AD
  FFF65184  FB52CC2C0000      mov.l   #byte_2CCC, r5  ; XREF OUT: 0x00002CCC:byte_2CCC
  FFF6518A  5C54              movu.w  [r5], r4
  FFF6518C  76041801          cmp     #118h, r4
  FFF65190  2812              bge.b   loc_FFF651A2  ; XREF OUT: 0xFFF651A2:loc_FFF651A2
  FFF65192  FB2A1801          mov.l   #118h, r2
  FFF65196  4342              sub     r4, r2
  FFF65198  FB42EA360000      mov.l   #byte_36EA, r4  ; XREF OUT: 0x000036EA:byte_36EA
  FFF6519E  90CA              mov.w   r2, 6[r4]
  FFF651A0  2E35              bra.b   loc_FFF651D5  ; XREF OUT: 0xFFF651D5:loc_FFF651D5
loc_FFF651A2:
  ; XREF IN: 0xFFF65190(Code_Near_Jump)
  FFF651A2  FB52EA360000      mov.l   #byte_36EA, r5  ; XREF OUT: 0x000036EA:byte_36EA
  FFF651A8  3D5300            mov.w   #0, 6[r5]
  FFF651AB  2E2A              bra.b   loc_FFF651D5  ; XREF OUT: 0xFFF651D5:loc_FFF651D5
loc_FFF651AD:
  ; XREF IN: 0xFFF65182(Code_Near_Jump)
  FFF651AD  6125              cmp     #2, r5
  FFF651AF  2126              bne.b   loc_FFF651D5  ; XREF OUT: 0xFFF651D5:loc_FFF651D5
  FFF651B1  FB52CC2C0000      mov.l   #byte_2CCC, r5  ; XREF OUT: 0x00002CCC:byte_2CCC
  FFF651B7  5C55              movu.w  [r5], r5
  FFF651B9  FB42EA360000      mov.l   #byte_36EA, r4  ; XREF OUT: 0x000036EA:byte_36EA
  FFF651BF  FD78451801        max     #118h, r5
  FFF651C4  90CD              mov.w   r5, 6[r4]
  FFF651C6  2E0F              bra.b   loc_FFF651D5  ; XREF OUT: 0xFFF651D5:loc_FFF651D5
loc_FFF651C8:
  ; XREF IN: 0xFFF6516C(Code_Near_Jump)
  FFF651C8  FB42EA360000      mov.l   #byte_36EA, r4  ; XREF OUT: 0x000036EA:byte_36EA
  FFF651CE  B8CD              movu.w  6[r4], r5
  FFF651D0  6105              cmp     #0, r5
  FFF651D2  13                beq.s   loc_FFF651D5  ; XREF OUT: 0xFFF651D5:loc_FFF651D5
  FFF651D3  6613              mov.l   #1, r3
loc_FFF651D5:
  ; XREF IN: 0xFFF65176(Code_Near_Jump), 0xFFF651A0(Code_Near_Jump), 0xFFF651AB(Code_Near_Jump), 0xFFF651AF(Code_Near_Jump), 0xFFF651C6(Code_Near_Jump), 0xFFF651D2(Code_Near_Jump)
  FFF651D5  FB52CF1A0100      mov.l   #byte_11ACF, r5  ; XREF OUT: 0x00011ACF:byte_11ACF
  FFF651DB  C353              mov.b   r3, [r5]
  FFF651DD  02                rts
