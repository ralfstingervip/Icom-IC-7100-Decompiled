; ============================================================================
; Function: sub_FFF71F09
; Address:  0xFFF71F09 - 0xFFF71F55 (size=76 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF73512 (sub_FFF73486) [Code_Near_Call]
; ============================================================================

sub_FFF71F09:
  ; XREF IN: 0xFFF73512(Code_Near_Call)
  FFF71F09  6E68              pushm   r6-r8
  FFF71F0B  EF38              mov.l   r3, r8
  FFF71F0D  EF26              mov.l   r2, r6
  FFF71F0F  EF17              mov.l   r1, r7
  FFF71F11  2E3B              bra.b   loc_FFF71F4C  ; XREF OUT: 0xFFF71F4C:loc_FFF71F4C
loc_FFF71F13:
  ; XREF IN: 0xFFF71F50(Code_Near_Jump)
  FFF71F13  B165              movu.b  4[r6], r5
  FFF71F15  B16A              movu.b  5[r6], r2
  FFF71F17  64F5              and     #0Fh, r5
  FFF71F19  4B82              add     r8, r2
  FFF71F1B  4B71              add     r7, r1
  FFF71F1D  6115              cmp     #1, r5
  FFF71F1F  2010              beq.b   loc_FFF71F2F  ; XREF OUT: 0xFFF71F2F:loc_FFF71F2F
  FFF71F21  6125              cmp     #2, r5
  FFF71F23  200C              beq.b   loc_FFF71F2F  ; XREF OUT: 0xFFF71F2F:loc_FFF71F2F
  FFF71F25  6135              cmp     #3, r5
  FFF71F27  200E              beq.b   loc_FFF71F35  ; XREF OUT: 0xFFF71F35:loc_FFF71F35
  FFF71F29  6145              cmp     #4, r5
  FFF71F2B  200D              beq.b   loc_FFF71F38  ; XREF OUT: 0xFFF71F38:loc_FFF71F38
  FFF71F2D  2E1D              bra.b   loc_FFF71F4A  ; XREF OUT: 0xFFF71F4A:loc_FFF71F4A
loc_FFF71F2F:
  ; XREF IN: 0xFFF71F1F(Code_Near_Jump), 0xFFF71F23(Code_Near_Jump)
  FFF71F2F  986B              mov.w   2[r6], r3
  FFF71F31  7F8F              smovf
  FFF71F33  2E17              bra.b   loc_FFF71F4A  ; XREF OUT: 0xFFF71F4A:loc_FFF71F4A
loc_FFF71F35:
  ; XREF IN: 0xFFF71F27(Code_Near_Jump)
  FFF71F35  5C25              movu.w  [r2], r5
  FFF71F37  0B                bra.s   loc_FFF71F3A  ; XREF OUT: 0xFFF71F3A:loc_FFF71F3A
loc_FFF71F38:
  ; XREF IN: 0xFFF71F2B(Code_Near_Jump)
  FFF71F38  EC25              mov.l   [r2], r5
loc_FFF71F3A:
  ; XREF IN: 0xFFF71F37(Code_Near_Jump)
  FFF71F3A  6604              mov.l   #0, r4
  FFF71F3C  08                bra.s   loc_FFF71F44  ; XREF OUT: 0xFFF71F44:loc_FFF71F44
loc_FFF71F3D:
  ; XREF IN: 0xFFF71F48(Code_Near_Jump)
  FFF71F3D  FD2015            mov.b   r5, [r1+]
  FFF71F40  6885              shlr    #8, r5
  FFF71F42  6214              add     #1, r4
loc_FFF71F44:
  ; XREF IN: 0xFFF71F3C(Code_Near_Jump)
  FFF71F44  06456401          cmp     2[r6].w, r4
  FFF71F48  29F5              blt.b   loc_FFF71F3D  ; XREF OUT: 0xFFF71F3D:loc_FFF71F3D
loc_FFF71F4A:
  ; XREF IN: 0xFFF71F2D(Code_Near_Jump), 0xFFF71F33(Code_Near_Jump)
  FFF71F4A  6266              add     #6, r6
loc_FFF71F4C:
  ; XREF IN: 0xFFF71F11(Code_Near_Jump)
  FFF71F4C  DC61              mov.w   [r6], r1
  FFF71F4E  6101              cmp     #0, r1
  FFF71F50  28C3              bge.b   loc_FFF71F13  ; XREF OUT: 0xFFF71F13:loc_FFF71F13
  FFF71F52  3F6803            rtsd    #0Ch, r6-r8
