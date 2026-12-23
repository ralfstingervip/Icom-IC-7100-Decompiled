; ============================================================================
; Function: sub_FFF5F9E5
; Address:  0xFFF5F9E5 - 0xFFF5FA59 (size=116 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5FAE4 (sub_FFF5FAC8) [Code_Near_Call]
; ============================================================================

sub_FFF5F9E5:
  ; XREF IN: 0xFFF5FAE4(Code_Near_Call)
  FFF5F9E5  6E67              pushm   r6-r7
  FFF5F9E7  FB7248170000      mov.l   #byte_1748, r7  ; XREF OUT: 0x00001748:byte_1748
  FFF5F9ED  EC75              mov.l   [r7], r5
  FFF5F9EF  EF16              mov.l   r1, r6
  FFF5F9F1  6105              cmp     #0, r5
  FFF5F9F3  204A              beq.b   loc_FFF5FA3D  ; XREF OUT: 0xFFF5FA3D:loc_FFF5FA3D
  FFF5F9F5  6604              mov.l   #0, r4
  FFF5F9F7  EF42              mov.l   r4, r2
  FFF5F9F9  EC61              mov.l   [r6], r1
  FFF5F9FB  2E3D              bra.b   loc_FFF5FA38  ; XREF OUT: 0xFFF5FA38:loc_FFF5FA38
loc_FFF5F9FD:
  ; XREF IN: 0xFFF5FA3B(Code_Near_Jump)
  FFF5F9FD  FBF24C170000      mov.l   #byte_174C, r15  ; XREF OUT: 0x0000174C:byte_174C
  FFF5FA03  FF25F2            add     r15, r2, r5
  FFF5FA06  068451            cmp     [r5].l, r1
  FFF5FA09  212B              bne.b   loc_FFF5FA34  ; XREF OUT: 0xFFF5FA34:loc_FFF5FA34
  FFF5FA0B  FDC342            shll    #3, r4, r2
  FFF5FA0E  71F104            add     #4, r15, r1
  FFF5FA11  FF2512            add     r1, r2, r5
  FFF5FA14  E45601            mov.l   [r5], 4[r6]
  FFF5FA17  EC75              mov.l   [r7], r5
  FFF5FA19  EF43              mov.l   r4, r3
  FFF5FA1B  6015              sub     #1, r5
  FFF5FA1D  E375              mov.l   r5, [r7]
loc_FFF5FA1F:
  ; XREF IN: 0xFFF5FA32(Code_Near_Jump)
  FFF5FA1F  068473            cmp     [r7].l, r3
  FFF5FA22  2220              bgeu.b  loc_FFF5FA42  ; XREF OUT: 0xFFF5FA42:loc_FFF5FA42
  FFF5FA24  FF24F2            add     r15, r2, r4
  FFF5FA27  E14402            mov.l   8[r4], [r4]
  FFF5FA2A  E5440301          mov.l   0Ch[r4], 4[r4]
  FFF5FA2E  6282              add     #8, r2
  FFF5FA30  6213              add     #1, r3
  FFF5FA32  2EED              bra.b   loc_FFF5FA1F  ; XREF OUT: 0xFFF5FA1F:loc_FFF5FA1F
loc_FFF5FA34:
  ; XREF IN: 0xFFF5FA09(Code_Near_Jump)
  FFF5FA34  6214              add     #1, r4
  FFF5FA36  6282              add     #8, r2
loc_FFF5FA38:
  ; XREF IN: 0xFFF5F9FB(Code_Near_Jump)
  FFF5FA38  068474            cmp     [r7].l, r4
  FFF5FA3B  23C2              bltu.b  loc_FFF5F9FD  ; XREF OUT: 0xFFF5F9FD:loc_FFF5F9FD
loc_FFF5FA3D:
  ; XREF IN: 0xFFF5F9F3(Code_Near_Jump)
  FFF5FA3D  6601              mov.l   #0, r1
  FFF5FA3F  3F6702            rtsd    #8, r6-r7
loc_FFF5FA42:
  ; XREF IN: 0xFFF5FA22(Code_Near_Jump)
  FFF5FA42  EC74              mov.l   [r7], r4
  FFF5FA44  6C34              shll    #3, r4
  FFF5FA46  4B4F              add     r4, r15
  FFF5FA48  F8F600            mov.l   #0, [r15]
  FFF5FA4B  EC74              mov.l   [r7], r4
  FFF5FA4D  6C34              shll    #3, r4
  FFF5FA4F  4B41              add     r4, r1
  FFF5FA51  F81600            mov.l   #0, [r1]
  FFF5FA54  6611              mov.l   #1, r1
  FFF5FA56  3F6702            rtsd    #8, r6-r7
