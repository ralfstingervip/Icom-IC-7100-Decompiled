; ============================================================================
; Function: sub_FFF36740
; Address:  0xFFF36740 - 0xFFF367D2 (size=146 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF18339 (sub_FFF1832D) [Code_Near_Call]
;   <- 0xFFF41A92 (sub_FFF4184B) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF4382A (sub_FFF4382A) [Code_Near_Call]
;   -> 0xFFF04C68 (sub_FFF04C68) [Code_Near_Call]
;   -> 0xFFF36708 (sub_FFF36708) [Code_Near_Call]
; ============================================================================

sub_FFF36740:
  ; XREF IN: 0xFFF18339(Code_Near_Call), 0xFFF41A92(Code_Near_Call)
  FFF36740  7EA6              push.l  r6
  FFF36742  60C0              sub     #0Ch, sp
  FFF36744  6601              mov.l   #0, r1
  FFF36746  05E4D000          bsr.a   sub_FFF4382A  ; XREF OUT: 0xFFF4382A:sub_FFF4382A
  FFF3674A  6101              cmp     #0, r1
  FFF3674C  201D              beq.b   loc_FFF36769  ; XREF OUT: 0xFFF36769:loc_FFF36769
  FFF3674E  75411B            mov.l   #1Bh, r1
  FFF36751  FB62A0C10000      mov.l   #byte_C1A0, r6  ; XREF OUT: 0x0000C1A0:byte_C1A0
  FFF36757  0511E5FC          bsr.a   sub_FFF04C68  ; XREF OUT: 0xFFF04C68:sub_FFF04C68
  FFF3675B  4B16              add     r1, r6
  FFF3675D  C060              mov.b   [r6], 0Ch+var_C[sp]
  FFF3675F  6040              sub     #4, sp
  FFF36761  C10004            mov.b   10h+var_C[sp], 10h+var_10[sp]
  FFF36764  75411B            mov.l   #1Bh, r1
  FFF36767  2E14              bra.b   loc_FFF3677B  ; XREF OUT: 0xFFF3677B:loc_FFF3677B
loc_FFF36769:
  ; XREF IN: 0xFFF3674C(Code_Near_Jump)
  FFF36769  6040              sub     #4, sp
  FFF3676B  FB5200D60000      mov.l   #byte_D600, r5  ; XREF OUT: 0x0000D600:byte_D600
  FFF36771  C050              mov.b   [r5], 10h+var_10[sp]
  FFF36773  FB52E9D50000      mov.l   #byte_D5E9, r5  ; XREF OUT: 0x0000D5E9:byte_D5E9
  FFF36779  5851              movu.b  [r5], r1
loc_FFF3677B:
  ; XREF IN: 0xFFF36767(Code_Near_Jump)
  FFF3677B  398DFF            bsr.w   sub_FFF36708  ; XREF OUT: 0xFFF36708:sub_FFF36708
  FFF3677E  6240              add     #4, sp
  FFF36780  FB42AFC9F9FF      mov.l   #unk_FFF9C9AF, r4  ; XREF OUT: 0xFFF9C9AF:unk_FFF9C9AF
  FFF36786  6C11              shll    #1, r1
  FFF36788  4B14              add     r1, r4
  FFF3678A  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF36790  D44002            mov.w   [r4], 0Ch+var_8[sp]
  FFF36793  F456              btst    #6, [r5].b
  FFF36795  2118              bne.b   loc_FFF367AD  ; XREF OUT: 0xFFF367AD:loc_FFF367AD
  FFF36797  FB42E8D50000      mov.l   #byte_D5E8, r4  ; XREF OUT: 0x0000D5E8:byte_D5E8
  FFF3679D  5845              movu.b  [r4], r5
  FFF3679F  755516            cmp     #16h, r5
  FFF367A2  2A08              bgt.b   loc_FFF367AA  ; XREF OUT: 0xFFF367AA:loc_FFF367AA
  FFF367A4  F909020360        mov.w   #6003h, 0Ch+var_8[sp]
  FFF367A9  0C                bra.s   loc_FFF367AD  ; XREF OUT: 0xFFF367AD:loc_FFF367AD
loc_FFF367AA:
  ; XREF IN: 0xFFF367A2(Code_Near_Jump)
  FFF367AA  3D0207            mov.w   #7, 0Ch+var_8[sp]
loc_FFF367AD:
  ; XREF IN: 0xFFF36795(Code_Near_Jump), 0xFFF367A9(Code_Near_Jump)
  FFF367AD  FB3284070000      mov.l   #byte_784, r3  ; XREF OUT: 0x00000784:byte_784
  FFF367B3  E5300102          mov.l   4[r3], 0Ch+var_4[sp]
  FFF367B7  B285              movu.b  0Ch+var_2[sp], r5
  FFF367B9  6475              and     #7, r5
  FFF367BB  550504            or      0Ch+var_8[sp], r5
  FFF367BE  8285              mov.b   r5, 0Ch+var_2[sp]
  FFF367C0  B20D              movu.b  0Ch+var_3[sp], r5
  FFF367C2  7625F800          and     #0F8h, r5
  FFF367C6  550505            or      0Ch+var_7[sp], r5
  FFF367C9  820D              mov.b   r5, 0Ch+var_3[sp]
  FFF367CB  E5030201          mov.l   0Ch+var_4[sp], 4[r3]
  FFF367CF  3F6604            rtsd    #10h, r6-r6
