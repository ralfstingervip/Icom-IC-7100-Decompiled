; ============================================================================
; Function: sub_FFF48E07
; Address:  0xFFF48E07 - 0xFFF48E5B (size=84 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF49157 (sub_FFF46DA1) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF480C4 (sub_FFF480C4) [Code_Near_Call]
;   -> 0xFFF48AE3 (sub_FFF48AE3) [Code_Near_Call]
;   -> 0xFFF48C22 (sub_FFF48C22) [Code_Near_Call]
; ============================================================================

sub_FFF48E07:
  ; XREF IN: 0xFFF49157(Code_Near_Call)
  FFF48E07  6E67              pushm   r6-r7
  FFF48E09  6040              sub     #4, sp
  FFF48E0B  5B22              movu.b  r2, r2
  FFF48E0D  EF17              mov.l   r1, r7
  FFF48E0F  39B5F2            bsr.w   sub_FFF480C4  ; XREF OUT: 0xFFF480C4:sub_FFF480C4
  FFF48E12  6616              mov.l   #1, r6
  FFF48E14  6111              cmp     #1, r1
  FFF48E16  2040              beq.b   loc_FFF48E56  ; XREF OUT: 0xFFF48E56:loc_FFF48E56
  FFF48E18  FB120FE20000      mov.l   #byte_E20F, r1  ; XREF OUT: 0x0000E20F:byte_E20F
  FFF48E1E  66C3              mov.l   #0Ch, r3
  FFF48E20  6602              mov.l   #0, r2
  FFF48E22  7F88              sstr.b
  FFF48E24  6624              mov.l   #2, r4
  FFF48E26  EF01              mov.l   sp, r1
  FFF48E28  EF43              mov.l   r4, r3
  FFF48E2A  EF72              mov.l   r7, r2
  FFF48E2C  39B7FC            bsr.w   sub_FFF48AE3  ; XREF OUT: 0xFFF48AE3:sub_FFF48AE3
  FFF48E2F  6111              cmp     #1, r1
  FFF48E31  2116              bne.b   loc_FFF48E47  ; XREF OUT: 0xFFF48E47:loc_FFF48E47
  FFF48E33  5805              movu.b  4+var_4[sp], r5
  FFF48E35  755531            cmp     #31h, r5 ; '1'
  FFF48E38  291E              blt.b   loc_FFF48E56  ; XREF OUT: 0xFFF48E56:loc_FFF48E56
  FFF48E3A  755533            cmp     #33h, r5 ; '3'
  FFF48E3D  2A19              bgt.b   loc_FFF48E56  ; XREF OUT: 0xFFF48E56:loc_FFF48E56
  FFF48E3F  FB42100B0000      mov.l   #byte_B10, r4  ; XREF OUT: 0x00000B10:byte_B10
  FFF48E45  80CD              mov.b   r5, 3[r4]
loc_FFF48E47:
  ; XREF IN: 0xFFF48E31(Code_Near_Jump)
  FFF48E47  FB120FE20000      mov.l   #byte_E20F, r1  ; XREF OUT: 0x0000E20F:byte_E20F
  FFF48E4D  6633              mov.l   #3, r3
  FFF48E4F  EF72              mov.l   r7, r2
  FFF48E51  39D1FD            bsr.w   sub_FFF48C22  ; XREF OUT: 0xFFF48C22:sub_FFF48C22
  FFF48E54  6606              mov.l   #0, r6
loc_FFF48E56:
  ; XREF IN: 0xFFF48E16(Code_Near_Jump), 0xFFF48E38(Code_Near_Jump), 0xFFF48E3D(Code_Near_Jump)
  FFF48E56  EF61              mov.l   r6, r1
  FFF48E58  3F6703            rtsd    #0Ch, r6-r7
