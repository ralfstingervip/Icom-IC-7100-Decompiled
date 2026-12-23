; ============================================================================
; Function: sub_FFF536AF
; Address:  0xFFF536AF - 0xFFF53710 (size=97 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF53DED (sub_FFF53DB9) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Call]
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Call]
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Jump]
; ============================================================================

sub_FFF536AF:
  ; XREF IN: 0xFFF53DED(Code_Near_Call)
  FFF536AF  FBF2618D0000      mov.l   #byte_8D61, r15  ; XREF OUT: 0x00008D61:byte_8D61
  FFF536B5  58F4              movu.b  [r15], r4
  FFF536B7  5815              movu.b  [r1], r5
  FFF536B9  75545E            cmp     #5Eh, r4 ; '^'
  FFF536BC  2132              bne.b   loc_FFF536EE  ; XREF OUT: 0xFFF536EE:loc_FFF536EE
  FFF536BE  6603              mov.l   #0, r3
  FFF536C0  6135              cmp     #3, r5
  FFF536C2  201C              beq.b   loc_FFF536DE  ; XREF OUT: 0xFFF536DE:loc_FFF536DE
  FFF536C4  6115              cmp     #1, r5
  FFF536C6  210E              bne.b   loc_FFF536D4  ; XREF OUT: 0xFFF536D4:loc_FFF536D4
  FFF536C8  B81C              movu.w  2[r1], r4
  FFF536CA  FB227FF10000      mov.l   #byte_F17F, r2  ; XREF OUT: 0x0000F17F:byte_F17F
  FFF536D0  4424              cmp     [r2], r4
  FFF536D2  200C              beq.b   loc_FFF536DE  ; XREF OUT: 0xFFF536DE:loc_FFF536DE
loc_FFF536D4:
  ; XREF IN: 0xFFF536C6(Code_Near_Jump)
  FFF536D4  6612              mov.l   #1, r2
  FFF536D6  6621              mov.l   #2, r1
  FFF536D8  05D6D8FB          bsr.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
  FFF536DC  2E28              bra.b   loc_FFF53704  ; XREF OUT: 0xFFF53704:loc_FFF53704
loc_FFF536DE:
  ; XREF IN: 0xFFF536C2(Code_Near_Jump), 0xFFF536D2(Code_Near_Jump)
  FFF536DE  FB225836F5FF      mov.l   #sub_FFF53658, r2  ; XREF OUT: 0xFFF53658:sub_FFF53658
  FFF536E4  6604              mov.l   #0, r4
  FFF536E6  66A1              mov.l   #0Ah, r1
  FFF536E8  0585D8FB          bsr.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
  FFF536EC  2E1E              bra.b   loc_FFF5370A  ; XREF OUT: 0xFFF5370A:loc_FFF5370A
loc_FFF536EE:
  ; XREF IN: 0xFFF536BC(Code_Near_Jump)
  FFF536EE  6135              cmp     #3, r5
  FFF536F0  2017              beq.b   loc_FFF53707  ; XREF OUT: 0xFFF53707:loc_FFF53707
  FFF536F2  6115              cmp     #1, r5
  FFF536F4  210D              bne.b   loc_FFF53701  ; XREF OUT: 0xFFF53701:loc_FFF53701
  FFF536F6  B81C              movu.w  2[r1], r4
  FFF536F8  FB227FF10000      mov.l   #byte_F17F, r2  ; XREF OUT: 0x0000F17F:byte_F17F
  FFF536FE  4424              cmp     [r2], r4
  FFF53700  17                beq.s   loc_FFF53707  ; XREF OUT: 0xFFF53707:loc_FFF53707
loc_FFF53701:
  ; XREF IN: 0xFFF536F4(Code_Near_Jump)
  FFF53701  F8F402            mov.b   #2, [r15]
loc_FFF53704:
  ; XREF IN: 0xFFF536DC(Code_Near_Jump)
  FFF53704  6621              mov.l   #2, r1
  FFF53706  0E                bra.s   loc_FFF5370C  ; XREF OUT: 0xFFF5370C:loc_FFF5370C
loc_FFF53707:
  ; XREF IN: 0xFFF536F0(Code_Near_Jump), 0xFFF53700(Code_Near_Jump)
  FFF53707  F8F40A            mov.b   #0Ah, [r15]
loc_FFF5370A:
  ; XREF IN: 0xFFF536EC(Code_Near_Jump)
  FFF5370A  6611              mov.l   #1, r1
loc_FFF5370C:
  ; XREF IN: 0xFFF53706(Code_Near_Jump)
  FFF5370C  04C424FB          bra.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
