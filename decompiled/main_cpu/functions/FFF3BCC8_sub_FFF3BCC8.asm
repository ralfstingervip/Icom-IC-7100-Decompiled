; ============================================================================
; Function: sub_FFF3BCC8
; Address:  0xFFF3BCC8 - 0xFFF3BD16 (size=78 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF2B87B (sub_FFF2B87B) [Code_Near_Call]
;   -> 0xFFF34ABE (sub_FFF34ABE) [Code_Near_Call]
;   -> 0xFFF2B8AD (sub_FFF2B8AD) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Jump]
; ============================================================================

sub_FFF3BCC8:
  ; XREF IN: 0xFFF86EE0(Data_Offset)
  FFF3BCC8  FB4222D90000      mov.l   #byte_D922, r4  ; XREF OUT: 0x0000D922:byte_D922
  FFF3BCCE  5845              movu.b  [r4], r5
  FFF3BCD0  6105              cmp     #0, r5
  FFF3BCD2  2118              bne.b   loc_FFF3BCEA  ; XREF OUT: 0xFFF3BCEA:loc_FFF3BCEA
  FFF3BCD4  FB227BD10000      mov.l   #byte_D17B, r2  ; XREF OUT: 0x0000D17B:byte_D17B
  FFF3BCDA  FB127CAF0000      mov.l   #byte_AF7C, r1  ; XREF OUT: 0x0000AF7C:byte_AF7C
  FFF3BCE0  66C3              mov.l   #0Ch, r3
  FFF3BCE2  7F8F              smovf
  FFF3BCE4  6601              mov.l   #0, r1
  FFF3BCE6  0595FBFE          bsr.a   sub_FFF2B87B  ; XREF OUT: 0xFFF2B87B:sub_FFF2B87B
loc_FFF3BCEA:
  ; XREF IN: 0xFFF3BCD2(Code_Near_Jump)
  FFF3BCEA  FB52B8C40000      mov.l   #byte_C4B8, r5  ; XREF OUT: 0x0000C4B8:byte_C4B8
  FFF3BCF0  5D54B6            movu.w  16Ch[r5], r4
  FFF3BCF3  FB5228340000      mov.l   #byte_3428, r5  ; XREF OUT: 0x00003428:byte_3428
  FFF3BCF9  D354              mov.w   r4, [r5]
  FFF3BCFB  75415B            mov.l   #5Bh, r1 ; '['
  FFF3BCFE  05C08DFF          bsr.a   sub_FFF34ABE  ; XREF OUT: 0xFFF34ABE:sub_FFF34ABE
  FFF3BD02  6011              sub     #1, r1
  FFF3BD04  FB422A340000      mov.l   #byte_342A, r4  ; XREF OUT: 0x0000342A:byte_342A
  FFF3BD0A  D341              mov.w   r1, [r4]
  FFF3BD0C  6611              mov.l   #1, r1
  FFF3BD0E  059FFBFE          bsr.a   sub_FFF2B8AD  ; XREF OUT: 0xFFF2B8AD:sub_FFF2B8AD
  FFF3BD12  04D336FD          bra.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
