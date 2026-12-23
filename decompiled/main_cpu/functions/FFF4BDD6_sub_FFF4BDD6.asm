; ============================================================================
; Function: sub_FFF4BDD6
; Address:  0xFFF4BDD6 - 0xFFF4BE1B (size=69 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4BD2D (sub_FFF4BC48) [Code_Near_Call]
;   <- 0xFFF4BD43 (sub_FFF4BD36) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF58C53 (sub_FFF58C53) [Code_Near_Call]
;   -> 0xFFF4BD5F (sub_FFF4BD5F) [Code_Near_Call]
; ============================================================================

sub_FFF4BDD6:
  ; XREF IN: 0xFFF4BD2D(Code_Near_Call), 0xFFF4BD43(Code_Near_Call)
  FFF4BDD6  6E6B              pushm   r6-r11
  FFF4BDD8  EF19              mov.l   r1, r9
  FFF4BDDA  EF26              mov.l   r2, r6
  FFF4BDDC  0577CE00          bsr.a   sub_FFF58C53  ; XREF OUT: 0xFFF58C53:sub_FFF58C53
  FFF4BDE0  711B02            add     #2, r1, r11
  FFF4BDE3  5F6A              movu.w  r6, r10
  FFF4BDE5  6607              mov.l   #0, r7
loc_FFF4BDE7:
  ; XREF IN: 0xFFF4BE16(Code_Near_Jump)
  FFF4BDE7  6606              mov.l   #0, r6
  FFF4BDE9  6608              mov.l   #0, r8
loc_FFF4BDEB:
  ; XREF IN: 0xFFF4BE10(Code_Near_Jump)
  FFF4BDEB  5F77              movu.w  r7, r7
  FFF4BDED  47B7              cmp     r11, r7
  FFF4BDEF  2B0C              ble.b   loc_FFF4BDFB  ; XREF OUT: 0xFFF4BDFB:loc_FFF4BDFB
  FFF4BDF1  FB5EFFFF00        mov.l   #byte_FFFF, r5  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF4BDF6  FE1695            mov.w   r5, [r6, r9]
  FFF4BDF9  2E0D              bra.b   loc_FFF4BE06  ; XREF OUT: 0xFFF4BE06:loc_FFF4BE06
loc_FFF4BDFB:
  ; XREF IN: 0xFFF4BDEF(Code_Near_Jump)
  FFF4BDFB  EF71              mov.l   r7, r1
  FFF4BDFD  3962FF            bsr.w   sub_FFF4BD5F  ; XREF OUT: 0xFFF4BD5F:sub_FFF4BD5F
  FFF4BE00  6101              cmp     #0, r1
  FFF4BE02  1A                bne.s   loc_FFF4BE0C  ; XREF OUT: 0xFFF4BE0C:loc_FFF4BE0C
  FFF4BE03  FE1697            mov.w   r7, [r6, r9]
loc_FFF4BE06:
  ; XREF IN: 0xFFF4BDF9(Code_Near_Jump)
  FFF4BE06  6216              add     #1, r6
  FFF4BE08  5F66              movu.w  r6, r6
  FFF4BE0A  EF68              mov.l   r6, r8
loc_FFF4BE0C:
  ; XREF IN: 0xFFF4BE02(Code_Near_Jump)
  FFF4BE0C  6217              add     #1, r7
  FFF4BE0E  6148              cmp     #4, r8
  FFF4BE10  29DB              blt.b   loc_FFF4BDEB  ; XREF OUT: 0xFFF4BDEB:loc_FFF4BDEB
  FFF4BE12  5F77              movu.w  r7, r7
  FFF4BE14  47A7              cmp     r10, r7
  FFF4BE16  2BD1              ble.b   loc_FFF4BDE7  ; XREF OUT: 0xFFF4BDE7:loc_FFF4BDE7
  FFF4BE18  3F6B06            rtsd    #18h, r6-r11
