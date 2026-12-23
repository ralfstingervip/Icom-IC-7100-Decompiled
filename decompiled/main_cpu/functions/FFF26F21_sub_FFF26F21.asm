; ============================================================================
; Function: sub_FFF26F21
; Address:  0xFFF26F21 - 0xFFF26F4D (size=44 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF26F18 (sub_FFF26E53) [Code_Near_Call]
;   <- 0xFFF2E98F (sub_FFF2E6C3) [Code_Near_Call]
;   <- 0xFFF329D8 (sub_FFF32966) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1A9E2 (sub_FFF1A9E2) [Code_Near_Call]
;   -> 0xFFF25044 (sub_FFF25044) [Code_Near_Call]
; ============================================================================

sub_FFF26F21:
  ; XREF IN: 0xFFF26F18(Code_Near_Call), 0xFFF2E98F(Code_Near_Call), 0xFFF329D8(Code_Near_Call)
  FFF26F21  7EA6              push.l  r6
  FFF26F23  6040              sub     #4, sp
  FFF26F25  FB52CE2C0000      mov.l   #byte_2CCE, r5  ; XREF OUT: 0x00002CCE:byte_2CCE
  FFF26F2B  5C52              movu.w  [r5], r2
  FFF26F2D  EF16              mov.l   r1, r6
  FFF26F2F  EF01              mov.l   sp, r1
  FFF26F31  05B13AFF          bsr.a   sub_FFF1A9E2  ; XREF OUT: 0xFFF1A9E2:sub_FFF1A9E2
  FFF26F35  6040              sub     #4, sp
  FFF26F37  3C0202            mov.b   #2, 8+var_6[sp]
  FFF26F3A  F8090002          mov.w   #200h, 8+var_8[sp]
  FFF26F3E  710104            add     #8+var_4, sp, r1
  FFF26F41  6624              mov.l   #2, r4
  FFF26F43  6613              mov.l   #1, r3
  FFF26F45  EF62              mov.l   r6, r2
  FFF26F47  39FDE0            bsr.w   sub_FFF25044  ; XREF OUT: 0xFFF25044:sub_FFF25044
  FFF26F4A  3F6603            rtsd    #0Ch, r6-r6
