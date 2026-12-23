; ============================================================================
; Function: sub_FFF71E16
; Address:  0xFFF71E16 - 0xFFF71E5A (size=68 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF71E73 (sub_FFF71E5A) [Code_Near_Call]
;   <- 0xFFF730D4 (sub_FFF730B0) [Code_Near_Call]
; ============================================================================

sub_FFF71E16:
  ; XREF IN: 0xFFF71E73(Code_Near_Call), 0xFFF730D4(Code_Near_Call)
  FFF71E16  FB42F87EF8FF      mov.l   #unk_FFF87EF8, r4  ; XREF OUT: 0xFFF87EF8:unk_FFF87EF8
  FFF71E1C  FB22572C0100      mov.l   #byte_12C57, r2  ; XREF OUT: 0x00012C57:byte_12C57
  FFF71E22  A949              mov.l   14h[r4], r1
  FFF71E24  71240C            add     #0Ch, r2, r4
  FFF71E27  E324              mov.l   r4, [r2]
  FFF71E29  A02C              mov.l   r4, 4[r2]
  FFF71E2B  3E2200            mov.l   #0, 8[r2]
  FFF71E2E  6211              add     #1, r1
  FFF71E30  6603              mov.l   #0, r3
  FFF71E32  2E14              bra.b   loc_FFF71E46  ; XREF OUT: 0xFFF71E46:loc_FFF71E46
loc_FFF71E34:
  ; XREF IN: 0xFFF71E48(Code_Near_Jump)
  FFF71E34  EF35              mov.l   r3, r5
  FFF71E36  79F5              bset    #1Fh, r5
  FFF71E38  A04D              mov.l   r5, 4[r4]
  FFF71E3A  714530            add     #30h, r4, r5 ; '0'
  FFF71E3D  F846FF            mov.l   #-1, [r4]
  FFF71E40  A2C5              mov.l   r5, 28h[r4]
  FFF71E42  EF54              mov.l   r5, r4
  FFF71E44  6213              add     #1, r3
loc_FFF71E46:
  ; XREF IN: 0xFFF71E32(Code_Near_Jump)
  FFF71E46  4713              cmp     r1, r3
  FFF71E48  23EC              bltu.b  loc_FFF71E34  ; XREF OUT: 0xFFF71E34:loc_FFF71E34
  FFF71E4A  6084              sub     #8, r4
  FFF71E4C  FB52D82B0000      mov.l   #byte_2BD8, r5  ; XREF OUT: 0x00002BD8:byte_2BD8
  FFF71E52  F84600            mov.l   #0, [r4]
  FFF71E55  E352              mov.l   r2, [r5]
  FFF71E57  6601              mov.l   #0, r1
  FFF71E59  02                rts
