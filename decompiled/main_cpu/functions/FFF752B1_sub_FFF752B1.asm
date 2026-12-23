; ============================================================================
; Function: sub_FFF752B1
; Address:  0xFFF752B1 - 0xFFF7531A (size=105 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF75433 (sub_FFF7537F) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF73FA3 (sub_FFF73FA3) [Code_Near_Call]
;   -> 0xFFF72066 (sub_FFF72066) [Code_Near_Call]
; ============================================================================

sub_FFF752B1:
  ; XREF IN: 0xFFF75433(Code_Near_Call)
  FFF752B1  6E67              pushm   r6-r7
  FFF752B3  7100A8            add     #-58h, sp, sp
  FFF752B6  6604              mov.l   #0, r4
  FFF752B8  A504              mov.l   r4, 58h+var_8[sp]
  FFF752BA  A50C              mov.l   r4, 58h+var_4[sp]
  FFF752BC  A10C              mov.l   r4, 58h+var_44[sp]
  FFF752BE  A18C              mov.l   r4, 58h+var_3C[sp]
  FFF752C0  EF17              mov.l   r1, r7
  FFF752C2  A288              mov.l   sp, 58h+var_2C[sp]
  FFF752C4  3D8814            mov.w   #14h, 58h+var_28[sp]
  FFF752C7  2E33              bra.b   loc_FFF752FA  ; XREF OUT: 0xFFF752FA:loc_FFF752FA
loc_FFF752C9:
  ; XREF IN: 0xFFF75308(Code_Near_Jump)
  FFF752C9  590332            movu.b  58h+var_26[sp], r3
  FFF752CC  6133              cmp     #3, r3
  FFF752CE  2025              beq.b   loc_FFF752F3  ; XREF OUT: 0xFFF752F3:loc_FFF752F3
  FFF752D0  AA89              mov.l   58h+var_2C[sp], r1
  FFF752D2  FB22DBF7F9FF      mov.l   #asc_FFF9F7DB, r2; "."  ; XREF OUT: 0xFFF9F7DB:asc_FFF9F7DB
  FFF752D8  FB36FF            mov.l   #-1, r3
  FFF752DB  7F83              scmpu
  FFF752DD  2016              beq.b   loc_FFF752F3  ; XREF OUT: 0xFFF752F3:loc_FFF752F3
  FFF752DF  AA89              mov.l   58h+var_2C[sp], r1
  FFF752E1  FB22D8F7F9FF      mov.l   #asc_FFF9F7D8, r2; ".."  ; XREF OUT: 0xFFF9F7D8:asc_FFF9F7D8
  FFF752E7  FB36FF            mov.l   #-1, r3
  FFF752EA  7F83              scmpu
  FFF752EC  17                beq.s   loc_FFF752F3  ; XREF OUT: 0xFFF752F3:loc_FFF752F3
  FFF752ED  FB6AF5B9          mov.l   #-460Bh, r6
  FFF752F1  2E19              bra.b   loc_FFF7530A  ; XREF OUT: 0xFFF7530A:loc_FFF7530A
loc_FFF752F3:
  ; XREF IN: 0xFFF752CE(Code_Near_Jump), 0xFFF752DD(Code_Near_Jump), 0xFFF752EC(Code_Near_Jump)
  FFF752F3  3D8814            mov.w   #14h, 58h+var_28[sp]
  FFF752F6  E5001514          mov.l   58h+var_4[sp], 58h+var_8[sp]
loc_FFF752FA:
  ; XREF IN: 0xFFF752C7(Code_Near_Jump)
  FFF752FA  EF71              mov.l   r7, r1
  FFF752FC  710214            add     #58h+var_44, sp, r2
  FFF752FF  710324            add     #58h+var_34, sp, r3
  FFF75302  39A1EC            bsr.w   sub_FFF73FA3  ; XREF OUT: 0xFFF73FA3:sub_FFF73FA3
  FFF75305  711600            add     #0, r1, r6
  FFF75308  2AC1              bgt.b   loc_FFF752C9  ; XREF OUT: 0xFFF752C9:loc_FFF752C9
loc_FFF7530A:
  ; XREF IN: 0xFFF752F1(Code_Near_Jump)
  FFF7530A  710114            add     #58h+var_44, sp, r1
  FFF7530D  3959CD            bsr.w   sub_FFF72066  ; XREF OUT: 0xFFF72066:sub_FFF72066
  FFF75310  EF61              mov.l   r6, r1
  FFF75312  6106              cmp     #0, r6
  FFF75314  1B                bne.s   loc_FFF75317  ; XREF OUT: 0xFFF75317:loc_FFF75317
  FFF75315  6601              mov.l   #0, r1
loc_FFF75317:
  ; XREF IN: 0xFFF75314(Code_Near_Jump)
  FFF75317  3F6718            rtsd    #60h, r6-r7
