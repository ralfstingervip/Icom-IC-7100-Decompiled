; ============================================================================
; Function: sub_FFF6F638
; Address:  0xFFF6F638 - 0xFFF6F6F8 (size=192 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF6F744 (sub_FFF6F6F8) [Code_Near_Call]
;   <- 0xFFF6F74B (sub_FFF6F6F8) [Code_Near_Call]
; ============================================================================

sub_FFF6F638:
  ; XREF IN: 0xFFF6F744(Code_Near_Call), 0xFFF6F74B(Code_Near_Call)
  FFF6F638  7EA6              push.l  r6
  FFF6F63A  5B15              movu.b  r1, r5
  FFF6F63C  FBF2907DF8FF      mov.l   #unk_FFF87D90, r15  ; XREF OUT: 0xFFF87D90:unk_FFF87D90
  FFF6F642  75151C            mul     #1Ch, r5
  FFF6F645  4B5F              add     r5, r15
  FFF6F647  ECF5              mov.l   [r15], r5
  FFF6F649  EF26              mov.l   r2, r6
  FFF6F64B  A85B              mov.l   4[r5], r3
  FFF6F64D  7503FF            cmp     #-1, r3
  FFF6F650  210C              bne.b   loc_FFF6F65C  ; XREF OUT: 0xFFF6F65C:loc_FFF6F65C
  FFF6F652  EDF401            mov.l   4[r15], r4
  FFF6F655  A84D              mov.l   4[r4], r5
  FFF6F657  7505FF            cmp     #-1, r5
  FFF6F65A  2074              beq.b   loc_FFF6F6CE  ; XREF OUT: 0xFFF6F6CE:loc_FFF6F6CE
loc_FFF6F65C:
  ; XREF IN: 0xFFF6F650(Code_Near_Jump)
  FFF6F65C  EDF402            mov.l   8[r15], r4
  FFF6F65F  5845              movu.b  [r4], r5
  FFF6F661  6105              cmp     #0, r5
  FFF6F663  216B              bne.b   loc_FFF6F6CE  ; XREF OUT: 0xFFF6F6CE:loc_FFF6F6CE
  FFF6F665  7503FF            cmp     #-1, r3
  FFF6F668  200E              beq.b   loc_FFF6F676  ; XREF OUT: 0xFFF6F676:loc_FFF6F676
  FFF6F66A  4763              cmp     r6, r3
  FFF6F66C  250A              bleu.b  loc_FFF6F676  ; XREF OUT: 0xFFF6F676:loc_FFF6F676
  FFF6F66E  EDF504            mov.l   10h[r15], r5
  FFF6F671  F85600            mov.l   #0, [r5]
  FFF6F674  2E54              bra.b   loc_FFF6F6C8  ; XREF OUT: 0xFFF6F6C8:loc_FFF6F6C8
loc_FFF6F676:
  ; XREF IN: 0xFFF6F668(Code_Near_Jump), 0xFFF6F66C(Code_Near_Jump)
  FFF6F676  6603              mov.l   #0, r3
  FFF6F678  EDF201            mov.l   4[r15], r2
  FFF6F67B  2E25              bra.b   loc_FFF6F6A0  ; XREF OUT: 0xFFF6F6A0:loc_FFF6F6A0
loc_FFF6F67D:
  ; XREF IN: 0xFFF6F6AC(Code_Near_Jump)
  FFF6F67D  6183              cmp     #8, r3
  FFF6F67F  282F              bge.b   loc_FFF6F6AE  ; XREF OUT: 0xFFF6F6AE:loc_FFF6F6AE
  FFF6F681  06854601          cmp     4[r4].l, r6
  FFF6F685  2519              bleu.b  loc_FFF6F69E  ; XREF OUT: 0xFFF6F69E:loc_FFF6F69E
  FFF6F687  EDF404            mov.l   10h[r15], r4
  FFF6F68A  6103              cmp     #0, r3
  FFF6F68C  200D              beq.b   loc_FFF6F699  ; XREF OUT: 0xFFF6F699:loc_FFF6F699
  FFF6F68E  7135FF            add     #-1, r3, r5
  FFF6F691  6C35              shll    #3, r5
  FFF6F693  4B52              add     r5, r2
  FFF6F695  E12401            mov.l   4[r2], [r4]
  FFF6F698  0B                bra.s   loc_FFF6F69B  ; XREF OUT: 0xFFF6F69B:loc_FFF6F69B
loc_FFF6F699:
  ; XREF IN: 0xFFF6F68C(Code_Near_Jump)
  FFF6F699  E346              mov.l   r6, [r4]
loc_FFF6F69B:
  ; XREF IN: 0xFFF6F698(Code_Near_Jump)
  FFF6F69B  EDF201            mov.l   4[r15], r2
loc_FFF6F69E:
  ; XREF IN: 0xFFF6F685(Code_Near_Jump)
  FFF6F69E  6213              add     #1, r3
loc_FFF6F6A0:
  ; XREF IN: 0xFFF6F67B(Code_Near_Jump)
  FFF6F6A0  5B33              movu.b  r3, r3
  FFF6F6A2  FDC334            shll    #3, r3, r4
  FFF6F6A5  4B24              add     r2, r4
  FFF6F6A7  A84D              mov.l   4[r4], r5
  FFF6F6A9  7505FF            cmp     #-1, r5
  FFF6F6AC  21D1              bne.b   loc_FFF6F67D  ; XREF OUT: 0xFFF6F67D:loc_FFF6F67D
loc_FFF6F6AE:
  ; XREF IN: 0xFFF6F67F(Code_Near_Jump)
  FFF6F6AE  6183              cmp     #8, r3
  FFF6F6B0  211E              bne.b   loc_FFF6F6CE  ; XREF OUT: 0xFFF6F6CE:loc_FFF6F6CE
  FFF6F6B2  06852601          cmp     4[r2].l, r6
  FFF6F6B6  2518              bleu.b  loc_FFF6F6CE  ; XREF OUT: 0xFFF6F6CE:loc_FFF6F6CE
  FFF6F6B8  0685260F          cmp     3Ch[r2].l, r6
  FFF6F6BC  240C              bgtu.b  loc_FFF6F6C8  ; XREF OUT: 0xFFF6F6C8:loc_FFF6F6C8
  FFF6F6BE  ABAD              mov.l   3Ch[r2], r5
  FFF6F6C0  4365              sub     r6, r5
  FFF6F6C2  7605100E          cmp     #0E10h, r5
  FFF6F6C6  2208              bgeu.b  loc_FFF6F6CE  ; XREF OUT: 0xFFF6F6CE:loc_FFF6F6CE
loc_FFF6F6C8:
  ; XREF IN: 0xFFF6F674(Code_Near_Jump), 0xFFF6F6BC(Code_Near_Jump)
  FFF6F6C8  EDF502            mov.l   8[r15], r5
  FFF6F6CB  F85401            mov.b   #1, [r5]
loc_FFF6F6CE:
  ; XREF IN: 0xFFF6F65A(Code_Near_Jump), 0xFFF6F663(Code_Near_Jump), 0xFFF6F6B0(Code_Near_Jump), 0xFFF6F6B6(Code_Near_Jump), 0xFFF6F6C6(Code_Near_Jump)
  FFF6F6CE  EDF402            mov.l   8[r15], r4
  FFF6F6D1  5845              movu.b  [r4], r5
  FFF6F6D3  6115              cmp     #1, r5
  FFF6F6D5  2120              bne.b   loc_FFF6F6F5  ; XREF OUT: 0xFFF6F6F5:loc_FFF6F6F5
  FFF6F6D7  EDF404            mov.l   10h[r15], r4
  FFF6F6DA  068446            cmp     [r4].l, r6
  FFF6F6DD  2218              bgeu.b  loc_FFF6F6F5  ; XREF OUT: 0xFFF6F6F5:loc_FFF6F6F5
  FFF6F6DF  FB4298270100      mov.l   #byte_12798, r4  ; XREF OUT: 0x00012798:byte_12798
  FFF6F6E5  5845              movu.b  [r4], r5
  FFF6F6E7  6125              cmp     #2, r5
  FFF6F6E9  290C              blt.b   loc_FFF6F6F5  ; XREF OUT: 0xFFF6F6F5:loc_FFF6F6F5
  FFF6F6EB  EDF505            mov.l   14h[r15], r5
  FFF6F6EE  EDF103            mov.l   0Ch[r15], r1
  FFF6F6F1  6622              mov.l   #2, r2
  FFF6F6F3  7F15              jsr     r5
loc_FFF6F6F5:
  ; XREF IN: 0xFFF6F6D5(Code_Near_Jump), 0xFFF6F6DD(Code_Near_Jump), 0xFFF6F6E9(Code_Near_Jump)
  FFF6F6F5  3F6601            rtsd    #4, r6-r6
