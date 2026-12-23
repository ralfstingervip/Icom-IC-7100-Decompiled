; ============================================================================
; Function: sub_FFF47422
; Address:  0xFFF47422 - 0xFFF47478 (size=86 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF470C4 (sub_FFF470BC) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF473DE (sub_FFF473DE) [Code_Near_Call]
;   -> 0xFFF464C3 (sub_FFF464C3) [Code_Near_Call]
;   -> 0xFFF4A252 (sub_FFF4A252) [Code_Near_Jump]
; ============================================================================

sub_FFF47422:
  ; XREF IN: 0xFFF470C4(Code_Near_Call)
  FFF47422  39BCFF            bsr.w   sub_FFF473DE  ; XREF OUT: 0xFFF473DE:sub_FFF473DE
  FFF47425  6101              cmp     #0, r1
  FFF47427  2050              beq.b   loc_FFF47477  ; XREF OUT: 0xFFF47477:loc_FFF47477
  FFF47429  FB42D2380000      mov.l   #byte_38D2, r4  ; XREF OUT: 0x000038D2:byte_38D2
  FFF4742F  B04D              movu.b  1[r4], r5
  FFF47431  FD74C53C          tst     #3Ch, r5 ; '<'
  FFF47435  2117              bne.b   loc_FFF4744C  ; XREF OUT: 0xFFF4744C:loc_FFF4744C
  FFF47437  FB320BE20000      mov.l   #byte_E20B, r3  ; XREF OUT: 0x0000E20B:byte_E20B
  FFF4743D  5835              movu.b  [r3], r5
  FFF4743F  6105              cmp     #0, r5
  FFF47441  2036              beq.b   loc_FFF47477  ; XREF OUT: 0xFFF47477:loc_FFF47477
  FFF47443  F54601            btst    #6, 1[r4].b
  FFF47446  1E                bne.s   loc_FFF4744C  ; XREF OUT: 0xFFF4744C:loc_FFF4744C
  FFF47447  F54701            btst    #7, 1[r4].b
  FFF4744A  202D              beq.b   loc_FFF47477  ; XREF OUT: 0xFFF47477:loc_FFF47477
loc_FFF4744C:
  ; XREF IN: 0xFFF47435(Code_Near_Jump), 0xFFF47446(Code_Near_Jump)
  FFF4744C  FB52D03F0000      mov.l   #byte_3FD0, r5  ; XREF OUT: 0x00003FD0:byte_3FD0
  FFF47452  5C55              movu.w  [r5], r5
  FFF47454  6105              cmp     #0, r5
  FFF47456  2121              bne.b   loc_FFF47477  ; XREF OUT: 0xFFF47477:loc_FFF47477
  FFF47458  FB52CC3F0000      mov.l   #byte_3FCC, r5  ; XREF OUT: 0x00003FCC:byte_3FCC
  FFF4745E  5C55              movu.w  [r5], r5
  FFF47460  6105              cmp     #0, r5
  FFF47462  2115              bne.b   loc_FFF47477  ; XREF OUT: 0xFFF47477:loc_FFF47477
  FFF47464  FB42CE3F0000      mov.l   #byte_3FCE, r4  ; XREF OUT: 0x00003FCE:byte_3FCE
  FFF4746A  6611              mov.l   #1, r1
  FFF4746C  F849D007          mov.w   #7D0h, [r4]
  FFF47470  0553F0FF          bsr.a   sub_FFF464C3  ; XREF OUT: 0xFFF464C3:sub_FFF464C3
  FFF47474  38DE2D            bra.w   sub_FFF4A252  ; XREF OUT: 0xFFF4A252:sub_FFF4A252
loc_FFF47477:
  ; XREF IN: 0xFFF47427(Code_Near_Jump), 0xFFF47441(Code_Near_Jump), 0xFFF4744A(Code_Near_Jump), 0xFFF47456(Code_Near_Jump), 0xFFF47462(Code_Near_Jump)
  FFF47477  02                rts
