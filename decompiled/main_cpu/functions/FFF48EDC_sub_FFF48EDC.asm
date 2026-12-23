; ============================================================================
; Function: sub_FFF48EDC
; Address:  0xFFF48EDC - 0xFFF48F53 (size=119 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4802E (sub_FFF4801B) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF48BC9 (sub_FFF48BC9) [Code_Near_Call]
;   -> 0xFFF4840B (sub_FFF4840B) [Code_Near_Call]
;   -> 0xFFF4A938 (sub_FFF4A938) [Code_Near_Call]
;   -> 0xFFF4A921 (sub_FFF4A921) [Code_Near_Call]
; ============================================================================

sub_FFF48EDC:
  ; XREF IN: 0xFFF4802E(Code_Near_Call)
  FFF48EDC  6E67              pushm   r6-r7
  FFF48EDE  60C0              sub     #0Ch, sp
  FFF48EE0  EF16              mov.l   r1, r6
  FFF48EE2  6040              sub     #4, sp
  FFF48EE4  F8042E            mov.b   #2Eh, 10h+var_10[sp] ; '.'
  FFF48EE7  710104            add     #10h+var_C, sp, r1
  FFF48EEA  6614              mov.l   #1, r4
  FFF48EEC  6662              mov.l   #6, r2
  FFF48EEE  EF63              mov.l   r6, r3
  FFF48EF0  39D9FC            bsr.w   sub_FFF48BC9  ; XREF OUT: 0xFFF48BC9:sub_FFF48BC9
  FFF48EF3  6240              add     #4, sp
  FFF48EF5  EF01              mov.l   sp, r1
  FFF48EF7  3914F5            bsr.w   sub_FFF4840B  ; XREF OUT: 0xFFF4840B:sub_FFF4840B
  FFF48EFA  711700            add     #0, r1, r7
  FFF48EFD  2151              bne.b   loc_FFF48F4E  ; XREF OUT: 0xFFF48F4E:loc_FFF48F4E
  FFF48EFF  FB42100B0000      mov.l   #byte_B10, r4  ; XREF OUT: 0x00000B10:byte_B10
  FFF48F05  F94206FFFFFF7F    mov.l   #7FFFFFFFh, 18h[r4]
  FFF48F0C  710108            add     #0Ch+var_4, sp, r1
  FFF48F0F  6693              mov.l   #9, r3
  FFF48F11  EF62              mov.l   r6, r2
  FFF48F13  39251A            bsr.w   sub_FFF4A938  ; XREF OUT: 0xFFF4A938:sub_FFF4A938
  FFF48F16  A881              mov.l   0Ch+var_4[sp], r1
  FFF48F18  7401FFFFFF7F      cmp     #7FFFFFFFh, r1
  FFF48F1E  201C              beq.b   loc_FFF48F3A  ; XREF OUT: 0xFFF48F3A:loc_FFF48F3A
  FFF48F20  39011A            bsr.w   sub_FFF4A921  ; XREF OUT: 0xFFF4A921:sub_FFF4A921
  FFF48F23  FB42100B0000      mov.l   #byte_B10, r4  ; XREF OUT: 0x00000B10:byte_B10
  FFF48F29  B0CD              movu.b  3[r4], r5
  FFF48F2B  A1C1              mov.l   r1, 18h[r4]
  FFF48F2D  755533            cmp     #33h, r5 ; '3'
  FFF48F30  1A                bne.s   loc_FFF48F3A  ; XREF OUT: 0xFFF48F3A:loc_FFF48F3A
  FFF48F31  FB42D23F0000      mov.l   #byte_3FD2, r4  ; XREF OUT: 0x00003FD2:byte_3FD2
  FFF48F37  F84578            mov.w   #78h, [r4] ; 'x'
loc_FFF48F3A:
  ; XREF IN: 0xFFF48F1E(Code_Near_Jump), 0xFFF48F30(Code_Near_Jump)
  FFF48F3A  FB12FC0B0000      mov.l   #byte_BFC, r1  ; XREF OUT: 0x00000BFC:byte_BFC
  FFF48F40  EF02              mov.l   sp, r2
  FFF48F42  6663              mov.l   #6, r3
  FFF48F44  7F8F              smovf
  FFF48F46  FB42040C0000      mov.l   #byte_C04, r4  ; XREF OUT: 0x00000C04:byte_C04
  FFF48F4C  E004              mov.l   0Ch+var_C[sp], [r4]
loc_FFF48F4E:
  ; XREF IN: 0xFFF48EFD(Code_Near_Jump)
  FFF48F4E  EF71              mov.l   r7, r1
  FFF48F50  3F6705            rtsd    #14h, r6-r7
