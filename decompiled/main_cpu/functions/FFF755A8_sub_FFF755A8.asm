; ============================================================================
; Function: sub_FFF755A8
; Address:  0xFFF755A8 - 0xFFF755FA (size=82 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF727D7 (sub_FFF727D7) [Code_Near_Call]
; ============================================================================

sub_FFF755A8:
  ; XREF IN: 0xFFF87DF8(Data_Offset)
  FFF755A8  6E67              pushm   r6-r7
  FFF755AA  E11203            mov.l   0Ch[r1], [r2]
  FFF755AD  A915              mov.l   10h[r1], r5
  FFF755AF  EF26              mov.l   r2, r6
  FFF755B1  EF17              mov.l   r1, r7
  FFF755B3  6604              mov.l   #0, r4
  FFF755B5  7DF5              btst    #1Fh, r5
  FFF755B7  13                beq.s   loc_FFF755BA  ; XREF OUT: 0xFFF755BA:loc_FFF755BA
  FFF755B8  6605              mov.l   #0, r5
loc_FFF755BA:
  ; XREF IN: 0xFFF755B7(Code_Near_Jump)
  FFF755BA  A06D              mov.l   r5, 4[r6]
  FFF755BC  C4760E            mov.b   [r7], 0Eh[r6]
  FFF755BF  E5760104          mov.l   4[r7], 10h[r6]
  FFF755C3  5875              movu.b  [r7], r5
  FFF755C5  6125              cmp     #2, r5
  FFF755C7  210D              bne.b   loc_FFF755D4  ; XREF OUT: 0xFFF755D4:loc_FFF755D4
  FFF755C9  716214            add     #14h, r6, r2
  FFF755CC  EF71              mov.l   r7, r1
  FFF755CE  3909D2            bsr.w   sub_FFF727D7  ; XREF OUT: 0xFFF727D7:sub_FFF727D7
  FFF755D1  EF14              mov.l   r1, r4
  FFF755D3  0D                bra.s   loc_FFF755D8  ; XREF OUT: 0xFFF755D8:loc_FFF755D8
loc_FFF755D4:
  ; XREF IN: 0xFFF755C7(Code_Near_Jump)
  FFF755D4  E5760505          mov.l   14h[r7], 14h[r6]
loc_FFF755D8:
  ; XREF IN: 0xFFF755D3(Code_Near_Jump)
  FFF755D8  E5760606          mov.l   18h[r7], 18h[r6]
  FFF755DC  E5760707          mov.l   1Ch[r7], 1Ch[r6]
  FFF755E0  E5760808          mov.l   20h[r7], 20h[r6]
  FFF755E4  E5760909          mov.l   24h[r7], 24h[r6]
  FFF755E8  3E6A00            mov.l   #0, 28h[r6]
  FFF755EB  ABF5              mov.l   38h[r7], r5
  FFF755ED  EF41              mov.l   r4, r1
  FFF755EF  E556040B          mov.l   10h[r5], 2Ch[r6]
  FFF755F3  E556050C          mov.l   14h[r5], 30h[r6]
  FFF755F7  3F6702            rtsd    #8, r6-r7
