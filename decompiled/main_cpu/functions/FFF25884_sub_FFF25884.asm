; ============================================================================
; Function: sub_FFF25884
; Address:  0xFFF25884 - 0xFFF258BD (size=57 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF258D5 (sub_FFF258BD) [Code_Near_Call]
; ============================================================================

sub_FFF25884:
  ; XREF IN: 0xFFF258D5(Code_Near_Call)
  FFF25884  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF2588A  B254              movu.b  8[r5], r4
  FFF2588C  EF45              mov.l   r4, r5
  FFF2588E  64F5              and     #0Fh, r5
  FFF25890  6195              cmp     #9, r5
  FFF25892  1D                bne.s   loc_FFF25897  ; XREF OUT: 0xFFF25897:loc_FFF25897
  FFF25893  66A4              mov.l   #0Ah, r4
  FFF25895  2E0F              bra.b   loc_FFF258A4  ; XREF OUT: 0xFFF258A4:loc_FFF258A4
loc_FFF25897:
  ; XREF IN: 0xFFF25892(Code_Near_Jump)
  FFF25897  6844              shlr    #4, r4
  FFF25899  FB32CFB6F9FF      mov.l   #unk_FFF9B6CF, r3  ; XREF OUT: 0xFFF9B6CF:unk_FFF9B6CF
  FFF2589F  5B44              movu.b  r4, r4
  FFF258A1  FEC434            movu.b  [r4, r3], r4
loc_FFF258A4:
  ; XREF IN: 0xFFF25895(Code_Near_Jump)
  FFF258A4  FB52F0B10000      mov.l   #byte_B1F0, r5  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF258AA  CF44              mov.b   r4, r4
  FFF258AC  F15951            bclr    #1, 51h[r5].b
  FFF258AF  FB3242B20000      mov.l   #byte_B242, r3  ; XREF OUT: 0x0000B242:byte_B242
  FFF258B5  FC0745            neg     r4, r5
  FFF258B8  C335              mov.b   r5, [r3]
  FFF258BA  803C              mov.b   r4, 1[r3]
  FFF258BC  02                rts
